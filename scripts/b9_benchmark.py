"""Phase B9 benchmark: latency, resources and stability of template generate+validate jobs on a low-power host.

Usage: python scripts/b9_benchmark.py [--jobs 100] [--workers 1] [--out reports/data] [--slice] [--min-avail-mib 1500]

Observes the host passively (/proc, /sys). Never signals or stops other processes. Pauses (and records why) if MemAvailable drops
below --min-avail-mib. A job runs in a fresh temp dir that is removed afterwards; residue is counted.
"""
from __future__ import annotations

import argparse
import csv
import gc
import json
import os
import statistics
import sys
import tempfile
import threading
import time
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
CASES = [("enclosure", "configs/templates/electronic_enclosure.yaml"), ("mounting_plate", "configs/mounting_plate.yaml"),
         ("l_bracket", "configs/l_bracket.yaml"), ("pcb_holder", "configs/pcb_holder.yaml"), ("adjustable_support", "configs/adjustable_support.yaml"),
         ("u_bracket", "configs/u_bracket.yaml"), ("spacer", "configs/spacer.yaml"), ("cable_clip", "configs/cable_clip.yaml"),
         ("ventilation_panel", "configs/ventilation_panel.yaml")]


def meminfo() -> dict:
    d = {}
    for line in open("/proc/meminfo"):
        k, v = line.split(":", 1)
        d[k] = int(v.split()[0])
    return d


def vmstat() -> dict:
    return {k: int(v) for k, v in (l.split() for l in open("/proc/vmstat")) if k in ("pswpin", "pswpout")}


def cpu_temp() -> float | None:
    best = None
    try:
        for z in Path("/sys/class/thermal").glob("thermal_zone*"):
            if (z / "type").read_text().strip() == "x86_pkg_temp":
                best = int((z / "temp").read_text()) / 1000
    except Exception:
        pass
    return best


def rss_mib(pid: int | None = None) -> float:
    try:
        for l in open(f"/proc/{pid or 'self'}/status"):
            if l.startswith("VmRSS"):
                return int(l.split()[1]) / 1024
    except Exception:
        pass
    return 0.0


def hwm_mib() -> float:
    for l in open("/proc/self/status"):
        if l.startswith("VmHWM"):
            return int(l.split()[1]) / 1024
    return 0.0


def cpu_times() -> tuple[float, float]:
    f = open("/proc/stat").readline().split()[1:]
    v = [int(x) for x in f]
    return sum(v), v[3] + v[4]


def nthreads() -> int:
    return len(os.listdir("/proc/self/task"))


def nfds() -> int:
    return len(os.listdir("/proc/self/fd"))


def pct(xs, p):
    xs = sorted(xs)
    if not xs:
        return None
    k = (len(xs) - 1) * p / 100
    lo, hi = int(k), min(int(k) + 1, len(xs) - 1)
    return round(xs[lo] + (xs[hi] - xs[lo]) * (k - lo), 3)


def summ(xs):
    return {"n": len(xs), "p50": pct(xs, 50), "p95": pct(xs, 95), "max": round(max(xs), 3) if xs else None, "mean": round(statistics.mean(xs), 3) if xs else None}


def tmp_residue(prefix: str) -> int:
    return len([p for p in Path(tempfile.gettempdir()).glob(prefix + "*")])


def one_job(idx: int, name: str, cfg: str, inject_fail: bool = False, trim: bool = False) -> dict:
    """Runs in the worker process. Returns timings and resource readings; exceptions are captured, not raised."""
    from ai_cad.errors import AiCadError
    from ai_cad.templates import generate_design

    td = tempfile.mkdtemp(prefix="b9job_")
    rec = {"job": idx, "case": name, "pid": os.getpid(), "injected_failure": inject_fail}
    t0 = time.perf_counter()
    try:
        ov = {"thickness": -5} if inject_fail else None
        res = generate_design(ROOT / cfg, td, overrides=ov, build_volume=(256, 256, 250))
        rec.update(ok=bool(res.ok), overall=res.validation.overall if res.validation else None, **res.timings)
        rec["export_stl_files"] = len(list(Path(td).glob("*.stl")))
    except AiCadError as e:
        rec.update(ok=False, error=f"{type(e).__name__}: {e}"[:200])
    except Exception as e:  # unexpected: still recorded
        rec.update(ok=False, error=f"UNEXPECTED {type(e).__name__}: {e}"[:200])
    rec["wall_s"] = round(time.perf_counter() - t0, 3)
    import shutil
    shutil.rmtree(td, ignore_errors=True)
    if trim:
        from ai_cad.utils.memory import release_memory
        release_memory()
    rec.update(rss_mib=round(rss_mib(), 1), hwm_mib=round(hwm_mib(), 1), threads=nthreads(), fds=nfds())
    return rec


def run_mode(jobs: int, workers: int, min_avail: int, label: str, out: Path, trim: bool = False) -> dict:
    mi0, vm0, ct0 = meminfo(), vmstat(), cpu_times()
    samples: list[dict] = []
    stop = threading.Event()
    paused = {"count": 0, "reasons": []}

    def sampler():
        while not stop.wait(1.0):
            m = meminfo()
            t, idle = cpu_times()
            samples.append({"t": round(time.time(), 1), "avail_mib": m["MemAvailable"] // 1024, "swap_used_mib": (m["SwapTotal"] - m["SwapFree"]) // 1024,
                            "load1": os.getloadavg()[0], "temp_c": cpu_temp(), "cpu_tot": t, "cpu_idle": idle, **vmstat()})

    th = threading.Thread(target=sampler, daemon=True)
    th.start()
    tmp0 = tmp_residue("b9job_")
    plan = []
    for i in range(jobs):
        c = CASES[i % len(CASES)]
        plan.append((i, c[0], c[1], i == jobs // 2, trim))  # one injected invalid-parameter job mid-run
    results: list[dict] = []
    t_start = time.perf_counter()
    with ProcessPoolExecutor(max_workers=workers) as ex:
        pending = []
        for item in plan:
            while True:  # passive resource guard: wait, never kill anything
                if meminfo()["MemAvailable"] // 1024 >= min_avail:
                    break
                paused["count"] += 1
                paused["reasons"].append(f"job {item[0]}: MemAvailable {meminfo()['MemAvailable'] // 1024} MiB < {min_avail}")
                if paused["count"] > 120:
                    break
                time.sleep(5)
            if paused["count"] > 120:
                paused["reasons"].append("aborted: memory stayed below threshold")
                break
            pending.append(ex.submit(one_job, *item))
            if workers == 1:
                results.append(pending[-1].result())
        if workers != 1:
            results = [f.result() for f in pending]
    wall = time.perf_counter() - t_start
    stop.set()
    th.join()
    mi1, vm1, ct1 = meminfo(), vmstat(), cpu_times()
    ok_jobs = [r for r in results if not r["injected_failure"]]
    inj = [r for r in results if r["injected_failure"]]
    post_inj = [r for r in results if r["job"] > (jobs // 2)]
    n = max(len(results), 1)
    d_tot, d_idle = ct1[0] - ct0[0], ct1[1] - ct0[1]
    half = len(ok_jobs) // 2
    summary = {
        "label": label, "workers": workers, "release_memory_after_job": trim, "jobs_planned": jobs, "jobs_run": len(results), "wall_s": round(wall, 2), "throughput_jobs_per_min": round(len(results) / wall * 60, 2),
        "valid_jobs": len(ok_jobs), "valid_success": sum(1 for r in ok_jobs if r["ok"]), "valid_success_rate": round(sum(1 for r in ok_jobs if r["ok"]) / max(len(ok_jobs), 1), 4),
        "overall_warning_or_pass": sum(1 for r in ok_jobs if r.get("overall") in ("PASS", "WARNING", "REVIEW")),
        "injected_failures": len(inj), "injected_failed_as_expected": sum(1 for r in inj if not r["ok"] and "error" in r and not r["error"].startswith("UNEXPECTED")),
        "jobs_after_injection": len(post_inj), "jobs_after_injection_ok": sum(1 for r in post_inj if r["ok"] or r["injected_failure"]),
        "latency_total_s": summ([r["total_s"] for r in ok_jobs if "total_s" in r]), "latency_wall_s": summ([r["wall_s"] for r in ok_jobs]),
        "build_s": summ([r["build_s"] for r in ok_jobs if "build_s" in r]), "export_s": summ([r["export_s"] for r in ok_jobs if "export_s" in r]),
        "validate_s": summ([r["validate_s"] for r in ok_jobs if "validate_s" in r]),
        "latency_first_half_mean_s": round(statistics.mean([r["wall_s"] for r in ok_jobs[:half]]), 3) if half else None,
        "latency_second_half_mean_s": round(statistics.mean([r["wall_s"] for r in ok_jobs[half:]]), 3) if half else None,
        "per_case_wall_s": {c[0]: summ([r["wall_s"] for r in ok_jobs if r["case"] == c[0]]) for c in CASES},
        "worker_pids": sorted({r["pid"] for r in results}),
        "worker_rss_mib_max": max((r["rss_mib"] for r in results), default=0), "worker_hwm_mib_max": max((r["hwm_mib"] for r in results), default=0),
        "worker_threads_max": max((r["threads"] for r in results), default=0), "worker_fds_max": max((r["fds"] for r in results), default=0),
        "cpu_util_pct": round(100 * (1 - d_idle / d_tot), 1) if d_tot else None,
        "mem_available_mib_start": mi0["MemAvailable"] // 1024, "mem_available_mib_min": min((s["avail_mib"] for s in samples), default=None),
        "mem_available_mib_end": mi1["MemAvailable"] // 1024,
        "swap_used_mib_start": (mi0["SwapTotal"] - mi0["SwapFree"]) // 1024, "swap_used_mib_end": (mi1["SwapTotal"] - mi1["SwapFree"]) // 1024,
        "swap_in_pages": vm1["pswpin"] - vm0["pswpin"], "swap_out_pages": vm1["pswpout"] - vm0["pswpout"],
        "temp_c_min": min((s["temp_c"] for s in samples if s["temp_c"] is not None), default=None),
        "temp_c_max": max((s["temp_c"] for s in samples if s["temp_c"] is not None), default=None),
        "load1_max": max((s["load1"] for s in samples), default=None),
        "tmp_residue_before": tmp0, "tmp_residue_after": tmp_residue("b9job_"),
        "paused_events": paused["count"], "pause_reasons": paused["reasons"][:5],
    }
    # RSS trend of the worker(s) over jobs: slope in MiB/job by least squares on the single worker run
    if workers == 1 and len(results) > 5:
        xs = list(range(len(results)))
        ys = [r["rss_mib"] for r in results]
        mx, my = statistics.mean(xs), statistics.mean(ys)
        summary["rss_slope_mib_per_job"] = round(sum((x - mx) * (y - my) for x, y in zip(xs, ys)) / sum((x - mx) ** 2 for x in xs), 4)
        summary["rss_first10_mean_mib"] = round(statistics.mean(ys[:10]), 1)
        summary["rss_last10_mean_mib"] = round(statistics.mean(ys[-10:]), 1)
    out.mkdir(parents=True, exist_ok=True)
    with open(out / f"b9_{label}_jobs.csv", "w", newline="") as f:
        keys = sorted({k for r in results for k in r})
        w = csv.DictWriter(f, fieldnames=keys)
        w.writeheader()
        w.writerows(results)
    with open(out / f"b9_{label}_samples.csv", "w", newline="") as f:
        if samples:
            w = csv.DictWriter(f, fieldnames=list(samples[0]))
            w.writeheader()
            w.writerows(samples)
    (out / f"b9_{label}_summary.json").write_text(json.dumps(summary, indent=2))
    return summary


def slice_bench(out: Path, repeats: int = 5) -> dict:
    from ai_cad.slicer import BambuSlicer, ProfileSet
    from ai_cad.templates import generate_design

    ps = ProfileSet.from_printerbot()
    s = BambuSlicer()
    res = {"cli": s.executable, "version": None, "runs": []}
    with tempfile.TemporaryDirectory(prefix="b9slice_") as td:
        for name, cfg in (("mounting_plate", "configs/mounting_plate.yaml"), ("enclosure_base", "configs/templates/electronic_enclosure.yaml")):
            d = Path(td) / name
            generate_design(ROOT / cfg, d, validate=False)
            stl = d / ("base.stl" if name == "enclosure_base" else "mounting_plate.stl")
            for i in range(repeats):
                m0 = meminfo()["MemAvailable"] // 1024
                r = s.slice(stl, ps.printer, ps.process, ps.filament, Path(td) / f"s_{name}_{i}", raise_on_error=False)
                res["version"] = r.slicer_version
                res["runs"].append({"model": name, "run": i, "ok": r.ok, "wall_s": r.wall_seconds, "filament_g": r.filament_g, "print_time_s": r.time_s,
                                    "support": r.support_detected, "avail_mib_before": m0, "errors": r.errors})
    res["wall_s"] = summ([r["wall_s"] for r in res["runs"] if r["ok"]])
    res["wall_s_by_model"] = {m: summ([r["wall_s"] for r in res["runs"] if r["ok"] and r["model"] == m]) for m in ("mounting_plate", "enclosure_base")}
    (out / "b9_slice_summary.json").write_text(json.dumps(res, indent=2))
    return res


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--jobs", type=int, default=100)
    ap.add_argument("--workers", type=int, default=1)
    ap.add_argument("--label", default=None)
    ap.add_argument("--out", default=str(ROOT / "reports" / "data"))
    ap.add_argument("--trim", action="store_true")
    ap.add_argument("--slice", action="store_true")
    ap.add_argument("--min-avail-mib", type=int, default=1500)
    a = ap.parse_args()
    out = Path(a.out)
    if a.slice:
        print(json.dumps(slice_bench(out)["wall_s"]))
        return 0
    s = run_mode(a.jobs, a.workers, a.min_avail_mib, a.label or f"w{a.workers}", out, a.trim)
    print(json.dumps({k: v for k, v in s.items() if k != "per_case_wall_s"}, indent=1))
    return 0 if s["valid_success_rate"] == 1.0 else 1


if __name__ == "__main__":
    sys.exit(main())
