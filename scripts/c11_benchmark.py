"""Phase C11 benchmarks.

  python scripts/c11_benchmark.py templates [--repeats 5] [--slice]      per-template quick/full/orientation/slice timings
  python scripts/c11_benchmark.py stability --valid 100 --minutes 30 --max-jobs 500   mixed valid + injected-failure jobs

Passive host observation only (/proc, /sys). Stops (and records why) if CPU temperature or MemAvailable cross the limits.
Raw data goes to reports/data/c11_*.{csv,json}.
"""
from __future__ import annotations

import argparse
import csv
import json
import os
import statistics
import sys
import tempfile
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))
os.chdir(ROOT)

from ai_cad.worker import resources as R  # noqa: E402


def snap() -> dict:
    return R.snapshot().to_dict()


CASES = [("enclosure", "configs/templates/electronic_enclosure.yaml", "base"), ("mounting_plate", "configs/mounting_plate.yaml", None),
         ("l_bracket", "configs/l_bracket.yaml", None), ("pcb_holder", "configs/pcb_holder.yaml", None), ("adjustable_support", "configs/adjustable_support.yaml", None),
         ("u_bracket", "configs/u_bracket.yaml", None), ("spacer", "configs/spacer.yaml", None), ("cable_clip", "configs/cable_clip.yaml", None),
         ("ventilation_panel", "configs/ventilation_panel.yaml", None)]
OUT = ROOT / "reports" / "data"


def pct(v: list[float], p: float) -> float:
    s = sorted(v)
    return s[min(len(s) - 1, int(round(p / 100 * (len(s) - 1))))] if s else 0.0


def stats(v: list[float]) -> dict:
    return {"n": len(v), "p50": round(pct(v, 50), 3), "p95": round(pct(v, 95), 3), "max": round(max(v), 3) if v else 0, "mean": round(statistics.mean(v), 3) if v else 0}


def hwm() -> float:
    for l in open("/proc/self/status"):
        if l.startswith("VmHWM"):
            return int(l.split()[1]) / 1024
    return 0.0


def templates(repeats: int, do_slice: bool) -> None:
    import trimesh
    from ai_cad.slicer import BambuSlicer, ProfileSet
    from ai_cad.templates import generate_design
    from ai_cad.validation.context import ValidationContext
    from ai_cad.validation.engine import ValidationEngine
    from ai_cad.validation.orientation import optimize_orientation
    ctx = ValidationContext.from_printerbot()
    ps = ProfileSet.from_printerbot()
    slicer = BambuSlicer() if do_slice else None
    rows, snap0 = [], snap()
    for name, cfg, part in CASES:
        t = {"gen": [], "quick": [], "full": [], "orient": [], "slice": []}
        counts = {}
        with tempfile.TemporaryDirectory(prefix="c11_") as td:
            for i in range(repeats):
                out = Path(td) / f"g{i}"
                t0 = time.perf_counter(); res = generate_design(cfg, out, validate=False); t["gen"].append(time.perf_counter() - t0)
                for mode in ("quick", "full"):
                    t0 = time.perf_counter(); rep = ValidationEngine(ctx, mode=mode).validate_directory(out); t[mode].append(time.perf_counter() - t0)
                    counts[mode] = {"overall": rep.overall, **rep.counts()}
                stl = out / f"{part}.stl" if part else sorted(out.glob("*.stl"))[0]
                m = trimesh.load(stl)
                t0 = time.perf_counter(); o = optimize_orientation(m, ps, max_candidates=6); t["orient"].append(time.perf_counter() - t0)
                best = o.recommended.name if o.recommended else None
                if slicer and i == 0:
                    t0 = time.perf_counter()
                    r = slicer.slice(stl, ps.printer, ps.process, ps.filament, Path(td) / "slice", raise_on_error=False)
                    t["slice"].append(time.perf_counter() - t0)
                    counts["slice"] = {"ok": bool(r.ok), "time_s": r.time_s, "filament_g": r.filament_g}
        row = {"template": name, "recommended_orientation": best, "peak_rss_mib_so_far": round(hwm(), 1), "validation": counts,
               **{k: stats(v) for k, v in t.items() if v}}
        rows.append(row)
        print(f"{name:20s} gen p50={row['gen']['p50']:.2f} quick p95={row['quick']['p95']:.2f} full p95={row['full']['p95']:.2f} orient p50={row['orient']['p50']:.2f} "
              f"slice={row.get('slice', {}).get('p50', '-')} rss={row['peak_rss_mib_so_far']}", flush=True)
    full = [r["full"]["p95"] for r in rows]; quick = [r["quick"]["p95"] for r in rows]
    summ = {"repeats": repeats, "slice": do_slice, "snapshot_before": snap0, "snapshot_after": snap(), "peak_rss_mib": round(hwm(), 1), "rows": rows,
            "quick_p95_over_templates": stats(quick), "full_p95_over_templates": stats(full)}
    OUT.mkdir(parents=True, exist_ok=True)
    (OUT / "c11_templates.json").write_text(json.dumps(summ, indent=2, default=str))


def stability(valid: int, minutes: float, max_jobs: int, temp_stop: float, min_avail: float) -> None:
    import shutil
    from ai_cad.errors import AiCadError
    from ai_cad.templates import generate_design
    from ai_cad.validation.context import ValidationContext
    from ai_cad.validation.engine import ValidationEngine
    from ai_cad.worker.config import WorkerConfig
    from ai_cad.worker.queue import JobQueue, Worker
    ctx = ValidationContext.from_printerbot()
    tmp_root = Path(tempfile.mkdtemp(prefix="c11stab_"))
    q = JobQueue(tmp_root / "queue")
    w = Worker(q, WorkerConfig(task_timeout_seconds=20, poll_seconds=0.2, resource_wait_seconds=5))
    base_tmp = set(os.listdir(tempfile.gettempdir()))
    rows, stop_reason = [], None
    s0 = snap(); t_start = time.time()
    f = open(OUT / "c11_stability.csv", "w", newline=""); wr = csv.writer(f)
    wr.writerow(["i", "kind", "expected", "outcome", "ok_as_expected", "seconds", "rss_mib", "threads", "fds", "mem_avail_mib", "swap_used_mib", "pswpin", "pswpout", "temp_c"])
    i = 0
    while True:
        i += 1
        if i > max_jobs or (time.time() - t_start) / 60 > minutes and i > valid:
            break
        cur = snap()
        temp = cur.get("cpu_temp_c")
        if temp is not None and temp >= temp_stop:
            stop_reason = f"cpu temperature {temp} C >= {temp_stop} C after {i - 1} jobs"; break
        if (cur["mem_available_mib"] or 1e9) < min_avail:
            stop_reason = f"MemAvailable {cur['mem_available_mib']} MiB < {min_avail} after {i - 1} jobs"; break
        name, cfg, _ = CASES[i % len(CASES)]
        # every 6th job is an injected failure; the first `valid` jobs still contain them, valid ones are counted separately
        inject = i % 6 == 0
        kind = "valid"; expected = "ok"; t0 = time.perf_counter(); outcome = "ok"
        try:
            if inject:
                variant = (i // 6) % 4
                if variant == 0:
                    kind, expected = "invalid_params", "ConfigError"
                    generate_design(cfg, tmp_root / "bad", overrides={"__nope__": 1}, validate=False)
                elif variant == 1:
                    kind, expected = "corrupt_input", "error"
                    bad = tmp_root / "corrupt"; shutil.rmtree(bad, ignore_errors=True); bad.mkdir(); (bad / "x.stl").write_text("not a mesh"); (bad / "x.step").write_text("garbage")
                    rep = ValidationEngine(ctx, mode="quick").validate_directory(bad)
                    if rep.overall == "PASS":
                        outcome = "WRONGLY_PASSED"
                    else:
                        outcome = "error"
                elif variant == 2:
                    kind, expected = "timeout", "timeout"
                    jid = q.submit("selftest.sleep", {"seconds": 30}, timeout_s=2).id
                    w.run_once(); st = q.get(jid).state; outcome = "timeout" if st in ("timeout", "failed") else st
                else:
                    kind, expected = "crash", "failed"
                    jid = q.submit("selftest.crash", {}).id
                    w.run_once(); st = q.get(jid).state; outcome = st
            else:
                out = tmp_root / "out"; shutil.rmtree(out, ignore_errors=True)
                generate_design(cfg, out, validate=False)
                rep = ValidationEngine(ctx, mode="quick").validate_directory(out)
                if rep.counts().get("FAIL", 0):
                    outcome = "geometry_FAIL"
        except AiCadError as e:
            outcome = type(e).__name__
        except Exception as e:  # noqa: BLE001
            outcome = "error:" + type(e).__name__
        dt = time.perf_counter() - t0
        good = (outcome == expected) or (expected == "error" and outcome not in ("ok", "WRONGLY_PASSED")) or (expected == "failed" and outcome in ("failed", "crashed"))
        s = snap()
        wr.writerow([i, kind, expected, outcome, int(good), round(dt, 3), round(s['rss_mib'] or 0, 1), s['threads'], s['fds'], s["mem_available_mib"],
                     s["swap_used_mib"], s.get("pswpin"), s.get("pswpout"), s.get("cpu_temp_c")]); f.flush()
        rows.append((kind, outcome, good, dt, s['rss_mib'] or 0, s['threads'] or 0, s['fds'] or 0, s.get("cpu_temp_c")))
    f.close()
    s1 = snap()
    resid = sorted(set(os.listdir(tempfile.gettempdir())) - base_tmp - {tmp_root.name})
    shutil.rmtree(tmp_root, ignore_errors=True)
    valid_rows = [r for r in rows if r[0] == "valid"]
    inj = [r for r in rows if r[0] != "valid"]
    k = max(1, len(valid_rows) // 5)
    summ = {"jobs": len(rows), "minutes": round((time.time() - t_start) / 60, 2), "stop_reason": stop_reason,
            "valid_jobs": len(valid_rows), "valid_ok": sum(1 for r in valid_rows if r[1] == "ok"), "valid_outcomes": {o: sum(1 for r in valid_rows if r[1] == o) for o in {r[1] for r in valid_rows}},
            "injected_jobs": len(inj), "injected_handled_as_expected": sum(1 for r in inj if r[2]),
            "injected_by_kind": {kd: [sum(1 for r in inj if r[0] == kd and r[2]), sum(1 for r in inj if r[0] == kd)] for kd in {r[0] for r in inj}},
            "valid_latency_s": stats([r[3] for r in valid_rows]),
            "latency_first_fifth_p50": round(pct([r[3] for r in valid_rows[:k]], 50), 3), "latency_last_fifth_p50": round(pct([r[3] for r in valid_rows[-k:]], 50), 3),
            "rss_first_mib": round(rows[0][4], 1) if rows else None, "rss_last_mib": round(rows[-1][4], 1) if rows else None, "rss_max_mib": round(max(r[4] for r in rows), 1) if rows else None,
            "threads_first_last": [rows[0][5], rows[-1][5]] if rows else None, "fds_first_last": [rows[0][6], rows[-1][6]] if rows else None,
            "temp_max_c": max((r[7] for r in rows if r[7] is not None), default=None), "temp_max_threshold_c": temp_stop,
            "temp_residue_entries": resid, "host_before": s0, "host_after": s1,
            "swap_io_during": {"pswpin": (s1.get("pswpin") or 0) - (s0.get("pswpin") or 0), "pswpout": (s1.get("pswpout") or 0) - (s0.get("pswpout") or 0)}}
    (OUT / "c11_stability_summary.json").write_text(json.dumps(summ, indent=2, default=str))
    print(json.dumps({k: v for k, v in summ.items() if k not in ("host_before", "host_after")}, indent=2, default=str))


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    sp = ap.add_subparsers(dest="cmd", required=True)
    a = sp.add_parser("templates"); a.add_argument("--repeats", type=int, default=5); a.add_argument("--slice", action="store_true")
    b = sp.add_parser("stability"); b.add_argument("--valid", type=int, default=100); b.add_argument("--minutes", type=float, default=30); b.add_argument("--max-jobs", type=int, default=500)
    b.add_argument("--temp-stop", type=float, default=90.0); b.add_argument("--min-avail-mib", type=float, default=2048)
    ns = ap.parse_args()
    templates(ns.repeats, ns.slice) if ns.cmd == "templates" else stability(ns.valid, ns.minutes, ns.max_jobs, ns.temp_stop, ns.min_avail_mib)
