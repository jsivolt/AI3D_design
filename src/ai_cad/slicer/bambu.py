"""Bambu Studio CLI wrapper. Offline slicing only: never contacts a printer, never uploads, never starts a print.

All external commands use argument lists (shell=False). Every job gets its own work directory and its own --datadir."""
from __future__ import annotations

import json
import os
import re
import shutil
import signal
import subprocess
import tempfile
import time
import zipfile
from dataclasses import dataclass, field
from pathlib import Path
from typing import Any, Optional, Sequence

from ..core.types import SliceResult
from ..errors import SlicerError
from .profiles import BuildVolume, FilamentProfile, PrinterProfile, ProcessProfile, ProfileSet

SUPPORTED_INPUT = (".stl", ".3mf")
_VERSION_RE = re.compile(r"BambuStudio-([\d.]+)")


@dataclass
class SlicerConfig:
    executable: Optional[str] = None  # None -> auto-discover
    timeout_s: float = 300.0
    debug_level: int = 2
    extra_env: dict[str, str] = field(default_factory=dict)
    keep_datadir: bool = False  # datadir is per job; kept inside the job dir when True


def discover_cli(explicit: Optional[str] = None) -> Optional[str]:
    """Find the Bambu Studio CLI: explicit path > $BAMBU_STUDIO_CLI > ~/.local/bin/bambu-studio > PATH."""
    cands = [explicit, os.environ.get("BAMBU_STUDIO_CLI"), str(Path.home() / ".local/bin/bambu-studio"), shutil.which("bambu-studio"),
             shutil.which("bambu-studio.AppImage")]
    for c in cands:
        if c and Path(c).is_file() and os.access(c, os.X_OK):
            return str(c)
    return None


def _run(cmd: Sequence[str], cwd: Path, timeout: float, env: dict[str, str], log: Path) -> tuple[Optional[int], bool]:
    """Run in its own process group so a timeout kills the slicer's children as well. Returns (returncode, timed_out)."""
    with open(log, "wb") as lf:
        p = subprocess.Popen(list(cmd), cwd=str(cwd), stdout=lf, stderr=subprocess.STDOUT, env=env, start_new_session=True)
        try:
            return p.wait(timeout=timeout), False
        except subprocess.TimeoutExpired:
            try:
                os.killpg(p.pid, signal.SIGKILL)
            except ProcessLookupError:
                pass
            p.wait()
            return None, True


def parse_gcode_header(text: str) -> dict[str, Any]:
    head = "\n".join(text.splitlines()[:600])
    out: dict[str, Any] = {}
    if m := re.search(r"total filament length \[mm\] : ([\d.]+)", head):
        out["filament_mm"] = float(m.group(1))
    if m := re.search(r"total filament weight \[g\] : ([\d.]+)", head):
        out["filament_g"] = float(m.group(1))
    if m := re.search(r"model printing time: ([^;]+); total estimated time: ([^\n]+)", head):
        out["time_text"] = m.group(2).strip()
    return out


def support_features(gcode: str) -> dict[str, int]:
    """Count `; FEATURE:` markers per type; Support / Support interface present => the slicer generated support."""
    feats: dict[str, int] = {}
    for line in gcode.splitlines():
        if line.startswith("; FEATURE:"):
            k = line[10:].strip()
            feats[k] = feats.get(k, 0) + 1
    return feats


class BambuSlicer:
    def __init__(self, config: Optional[SlicerConfig] = None):
        self.config = config or SlicerConfig()
        self.executable = discover_cli(self.config.executable)

    # ---- discovery ----------------------------------------------------------------------------
    @property
    def available(self) -> bool:
        return self.executable is not None

    def _env(self) -> dict[str, str]:
        env = dict(os.environ)
        env.update(self.config.extra_env)
        return env

    def version(self) -> str:
        """CLI version string, e.g. '02.08.02.61' (parsed from --help output)."""
        if not self.executable:
            raise SlicerError("Bambu Studio CLI not found (set BAMBU_STUDIO_CLI)", kind="cli_not_found")
        with tempfile.TemporaryDirectory(prefix="aicad_ver_") as td:
            log = Path(td) / "v.log"
            rc, to = _run([self.executable, "--help"], Path(td), 60, self._env(), log)
            m = _VERSION_RE.search(log.read_text(errors="ignore"))
        if to or not m:
            raise SlicerError("could not determine Bambu Studio version", kind="version_unknown")
        return m.group(1)

    # ---- single job ---------------------------------------------------------------------------
    def slice(self, model_path: str | Path, printer_profile: PrinterProfile, process_profile: ProcessProfile, filament_profile: FilamentProfile,
              output_dir: str | Path, support: Optional[bool] = None, timeout_s: Optional[float] = None,
              model_size_mm: Optional[Sequence[float]] = None, raise_on_error: bool = False) -> SliceResult:
        """Slice one STL/3MF offline. Never raises for job-level problems unless `raise_on_error`; inspect `result.ok`/`errors`/`extra['error_kind']`.

        `support`: None keeps the process profile as is; True/False writes a modified copy of the process profile inside the job dir
        (the original profile file is not touched)."""
        t0 = time.perf_counter()
        model = Path(model_path)
        out = Path(output_dir).resolve()  # the slicer runs with cwd=out, so every path handed to it must be absolute
        res = SliceResult(ok=False, model=str(model))

        def fail(kind: str, msg: str) -> SliceResult:
            res.errors.append(msg)
            res.extra["error_kind"] = kind
            res.wall_seconds = round(time.perf_counter() - t0, 3)
            self._write_result(res, out)
            if raise_on_error:
                raise SlicerError(msg, kind=kind)
            return res

        try:
            if not self.executable:
                return fail("cli_not_found", "Bambu Studio CLI not found")
            if model.suffix.lower() not in SUPPORTED_INPUT:
                return fail("unsupported_format", f"{model.suffix or model.name!r} is not supported; the CLI accepts {SUPPORTED_INPUT} (STEP must be exported to STL first)")
            if not model.is_file() or model.stat().st_size == 0:
                return fail("invalid_model", f"model missing or empty: {model}")
            for label, prof in (("printer", printer_profile), ("process", process_profile), ("filament", filament_profile)):
                if not prof.path.is_file():
                    return fail("missing_profile", f"{label} profile not found: {prof.path}")
            try:
                bv = printer_profile.build_volume()
            except SlicerError as e:
                return fail(e.kind, str(e))
            res.extra["build_volume"] = bv.to_dict()
            res.profiles = {"printer": str(printer_profile.path), "process": str(process_profile.path), "filament": str(filament_profile.path)}

            size = tuple(model_size_mm) if model_size_mm else None
            if model.suffix.lower() == ".stl":
                try:
                    import trimesh
                    mesh = trimesh.load(str(model), force="mesh")
                    if len(mesh.faces) == 0:
                        return fail("invalid_model", "STL contains no faces")
                    size = tuple(float(v) for v in mesh.extents)
                except Exception as e:  # unreadable/corrupt STL
                    return fail("invalid_model", f"STL cannot be read: {e}")
            if size:
                res.extra["model_size_mm"] = [round(v, 3) for v in size]
                ok, notes = bv.fits(size)  # type: ignore[arg-type]
                if not ok:
                    return fail("exceeds_build_volume", "; ".join(notes))

            out.mkdir(parents=True, exist_ok=True)
            work = out
            datadir = work / "_datadir"
            datadir.mkdir(exist_ok=True)
            for stale in ("result.json", "plate_1.gcode", "slice.log"):
                (work / stale).unlink(missing_ok=True)
            process_path = process_profile.path
            if support is not None:
                d = process_profile.data
                d["enable_support"] = "1" if support else "0"
                process_path = work / "process_override.json"
                process_path.write_text(json.dumps(d, indent=2))
                res.extra["support_override"] = support
            threemf = f"{model.stem}.3mf"
            cmd = [self.executable, "--debug", str(self.config.debug_level), "--datadir", str(datadir), "--slice", "0", "--outputdir", str(work),
                   "--export-3mf", threemf, "--load-settings", f"{printer_profile.path.resolve()};{process_path.resolve()}", "--load-filaments", str(filament_profile.path.resolve()),
                   str(model.resolve())]
            res.extra["command"] = cmd
            try:
                res.slicer_version = self.version()
            except SlicerError:
                res.warnings.append("version unknown")
            log = work / "slice.log"
            rc, timed_out = _run(cmd, work, timeout_s or self.config.timeout_s, self._env(), log)
            res.log = log
            res.return_code = rc
            if not self.config.keep_datadir:
                shutil.rmtree(datadir, ignore_errors=True)
            if timed_out:
                return fail("timeout", f"slicer exceeded {timeout_s or self.config.timeout_s}s and was killed")
            if rc != 0:
                tail = log.read_text(errors="ignore").strip().splitlines()[-3:]
                return fail("slicer_exit", f"slicer exited with code {rc}: {' | '.join(tail)[:300]}")
            self._collect(res, work, threemf)
            if res.errors:
                return fail(res.extra.get("error_kind", "incomplete_result"), res.errors[-1])
            res.ok = True
        except OSError as e:
            return fail("os_error", str(e))
        res.wall_seconds = round(time.perf_counter() - t0, 3)
        self._write_result(res, out)
        return res

    def _collect(self, res: SliceResult, work: Path, threemf: str) -> None:
        rj, gc, tm = work / "result.json", work / "plate_1.gcode", work / threemf
        missing = [p.name for p in (rj, gc, tm) if not p.is_file() or p.stat().st_size == 0]
        if missing:
            res.errors.append(f"incomplete result: missing/empty {missing}")
            res.extra["error_kind"] = "incomplete_result"
            return
        try:
            data = json.loads(rj.read_text())
            plate = data["sliced_plates"][0]
            res.time_s = float(plate["total_predication"])
            res.filament_g = float(plate["filaments"][0]["total_used_g"])
            res.extra["slicer_return_code"] = data.get("return_code")
            res.extra["slicer_error_string"] = data.get("error_string")
            res.extra["layer_height"] = data.get("layer_height")
            res.extra["triangle_count_in_result"] = plate.get("objects", [{}])[0].get("triangle_count") if plate.get("objects") else None
            if data.get("return_code", 0) != 0:
                res.errors.append(f"slicer reported return_code {data.get('return_code')}: {data.get('error_string')}")
                res.extra["error_kind"] = "slicer_reported_error"
                return
        except (json.JSONDecodeError, KeyError, IndexError, TypeError, ValueError) as e:
            res.errors.append(f"result.json unparsable: {e!r}")
            res.extra["error_kind"] = "unparsable_result"
            return
        text = gc.read_text(errors="ignore")
        hdr = parse_gcode_header(text)
        res.filament_mm = hdr.get("filament_mm")
        res.extra["time_text"] = hdr.get("time_text")
        feats = support_features(text)
        res.extra["gcode_features"] = feats
        res.support_detected = any(k.lower().startswith("support") for k in feats)
        res.gcode, res.threemf, res.result_json = gc, tm, rj
        try:
            with zipfile.ZipFile(tm) as z:
                cfg = next((n for n in z.namelist() if n.endswith("project_settings.config")), None)
                if cfg:
                    c = json.loads(z.read(cfg))
                    res.extra["effective_settings"] = {k: c.get(k) for k in ("enable_support", "layer_height", "printable_area", "printable_height",
                                                                               "bed_exclude_area", "nozzle_diameter", "printer_settings_id",
                                                                               "print_settings_id", "filament_settings_id", "sparse_infill_density",
                                                                               "wall_loops")}
        except (zipfile.BadZipFile, json.JSONDecodeError) as e:
            res.warnings.append(f"3mf settings unreadable: {e!r}")

    def _write_result(self, res: SliceResult, out: Path) -> None:
        try:
            out.mkdir(parents=True, exist_ok=True)
            (out / "slice_result.json").write_text(json.dumps(res.to_dict(), indent=2, default=str))
        except OSError:
            pass

    # ---- multi part ----------------------------------------------------------------------------
    def slice_many(self, models: Sequence[str | Path], profiles: ProfileSet, output_root: str | Path, **kw: Any) -> dict[str, SliceResult]:
        """Slice parts one after another (never in parallel), one job directory per part. A failing part does not stop the others."""
        root = Path(output_root)
        results: dict[str, SliceResult] = {}
        for m in models:
            name = Path(m).stem
            results[name] = self.slice(m, profiles.printer, profiles.process, profiles.filament, root / name, **kw)
        root.mkdir(parents=True, exist_ok=True)
        (root / "slice_summary.json").write_text(json.dumps({k: v.to_dict() for k, v in results.items()}, indent=2, default=str))
        return results
