"""Directory-level validation runner + JSON/Markdown report writers."""
from __future__ import annotations

import json
import platform
import time
from datetime import datetime, timezone
from pathlib import Path

import numpy as np
import trimesh

from .. import __version__
from ..errors import GeometryError
from ..exporters.enclosure_export import PARAMS_FILE
from ..exporters.io import step_shape
from ..params import config_from_dict
from ..utils.log import get_logger
from . import brep, mesh as meshmod, printability
from .result import EXACT, FAIL, MEASURED, PASS, REVIEW, SKIPPED, WARNING, Report, worst

log = get_logger("validate")

EXPECTED_SOLIDS = {"base": 1, "lid": 1, "lid_assembly_pose": 1, "pcb_mock": 1, "assembly": 3}
NOT_PRINTED = {"pcb_mock"}


def _first_hits(mesh: trimesh.Trimesh, origin, direction, n=2):
    locs, _, _ = mesh.ray.intersects_location([origin], [direction], multiple_hits=True)
    if len(locs) == 0:
        return []
    d = np.asarray(direction, float)
    t = sorted(float(np.dot(l - np.asarray(origin, float), d)) for l in locs)
    return t[:n]


def _thickness(mesh, origin, direction):
    t = _first_hits(mesh, origin, direction, 2)
    return (t[1] - t[0]) if len(t) == 2 else None


def check_wall_thicknesses(rep: Report, cfg, base_mesh: trimesh.Trimesh, lid_mesh: trimesh.Trimesh | None):
    """Ray-measured wall thickness at fixed key locations (tessellation limited, planar walls are exact)."""
    e = cfg.enclosure
    zc = cfg.base_height * 0.8
    probes = {
        "wall_left(-X)": (base_mesh, (0, 0, zc), (-1, 0, 0), e.wall_thickness_mm),
        "wall_right(+X)": (base_mesh, (0, 0, zc), (1, 0, 0), e.wall_thickness_mm),
        "wall_front(-Y)": (base_mesh, (cfg.features.usb_x_offset_mm + cfg.features.usb_width_mm / 2 + 4 if cfg.features.usb_opening else 0, 0, zc), (0, -1, 0), e.wall_thickness_mm),
        "wall_back(+Y)": (base_mesh, (0, 0, zc), (0, 1, 0), e.wall_thickness_mm),
        "floor": (base_mesh, (cfg.pcb_holes()[0][0] / 2.0 + 3.0, 0.0, cfg.base_height * 0.5), (0, 0, -1), e.bottom_thickness_mm),
    }
    if lid_mesh is not None:
        probes["lid_plate"] = (lid_mesh, (cfg.features.vent_pitch_mm / 2 if cfg.features.ventilation else 0, 20, e.lid_thickness_mm + 1.5), (0, 0, -1), e.lid_thickness_mm)
    for name, (m, o, d, want) in probes.items():
        t = _thickness(m, o, d)
        if t is None:
            rep.add(f"thickness_{name}", "walls", MEASURED, REVIEW, "probe ray did not find two surface hits", None)
            continue
        ok = abs(t - want) <= 0.05
        rep.add(f"thickness_{name}", "walls", MEASURED, PASS if ok else FAIL, f"ray-measured {t:.3f} mm vs configured {want:.3f} mm", t, f"{want} mm +-0.05")


def validate_directory(input_dir: str | Path, out_dir: str | Path | None = None, profile: printability.PrinterProfile | None = None,
                       expected_solids: dict[str, int] | None = None, not_printed: set[str] | None = None) -> dict:
    t0 = time.perf_counter()
    inp = Path(input_dir)
    if not inp.is_dir():
        raise GeometryError(f"input directory not found: {inp}")
    out = Path(out_dir) if out_dir else inp
    out.mkdir(parents=True, exist_ok=True)
    nominal_profile = profile is None
    profile = profile or printability.PrinterProfile()
    steps = sorted(inp.glob("*.step"))
    stls = sorted(inp.glob("*.stl"))
    if not steps and not stls:
        raise GeometryError(f"no .step or .stl files in {inp}")
    reports: dict[str, Report] = {}
    shapes: dict[str, object] = {}
    meshes: dict[str, trimesh.Trimesh] = {}

    for f in steps:
        rep = Report(f.name)
        reports[f.name] = rep
        try:
            sh = step_shape(f)
        except Exception as exc:
            rep.add("step_import", "brep", EXACT, FAIL, f"cannot import: {exc}")
            continue
        shapes[f.stem] = sh
        rep.add("step_import", "brep", EXACT, PASS, "STEP imported")
        brep.check_shape(rep, sh, expect_solids={**EXPECTED_SOLIDS, **(expected_solids or {})}.get(f.stem))
    for f in stls:
        rep = Report(f.name)
        reports[f.name] = rep
        try:
            m = meshmod.load_mesh(f)
        except Exception as exc:
            rep.add("stl_import", "mesh", EXACT, FAIL, f"cannot import: {exc}")
            continue
        meshes[f.stem] = m
        sh = shapes.get(f.stem)
        bb = [h - l for l, h in zip(*brep.tight_bbox(sh))] if sh is not None else None
        meshmod.check_mesh(rep, m, brep_bbox=bb, brep_volume=sh.Volume() if sh is not None else None)
        if f.stem in (NOT_PRINTED | set(not_printed or ())):
            rep.add("printability", "print", EXACT, SKIPPED, "mock part is not printed")
        else:
            printability.check_printability(rep, m, profile)

    pj = inp / PARAMS_FILE
    if pj.is_file() and all(k in shapes for k in ("base", "lid_assembly_pose", "pcb_mock")):
        rep = Report("enclosure_assembly")
        reports["enclosure_assembly"] = rep
        try:
            cfg = config_from_dict(json.loads(pj.read_text(encoding="utf-8")))
            brep.check_enclosure(rep, cfg, shapes["base"], shapes["lid_assembly_pose"], shapes["pcb_mock"])
            if "base" in meshes:
                check_wall_thicknesses(rep, cfg, meshes["base"], meshes.get("lid"))
        except Exception as exc:
            rep.add("enclosure_checks", "assembly", EXACT, FAIL, f"enclosure checks failed to run: {exc}")
    else:
        rep = Report("enclosure_assembly")
        rep.add("enclosure_checks", "assembly", EXACT, SKIPPED, f"{PARAMS_FILE} or base/lid/pcb STEP files not present in {inp}")
        reports["enclosure_assembly"] = rep

    result = {
        "tool": f"ai_cad {__version__}",
        "generated_utc": datetime.now(timezone.utc).isoformat(timespec="seconds"),
        "input": str(inp),
        "platform": platform.platform(),
        "printer_profile": {**profile.__dict__, "build_volume_mm": list(profile.build_volume_mm)},
        "profile_basis": ("NOMINAL: legacy API without a PrinterProfile; 256x256x256 mm manufacturer envelope, not the slicer effective volume"
                          if nominal_profile else "caller supplied legacy PrinterProfile"),
        "status_definitions": {
            "PASS": "check executed and criterion met", "WARNING": "criterion marginal or heuristic hint of a problem",
            "FAIL": "criterion violated (blocks use)", "REVIEW": "cannot be decided automatically; human review required",
            "SKIPPED": "not applicable / prerequisite missing",
        },
        "check_kinds": {"exact": "B-rep or topological query", "measured": "numeric measurement on tessellated mesh",
                        "heuristic": "rule of thumb, can be wrong", "manual": "needs human judgement"},
        "overall": worst(r.status for r in reports.values()),
        "files": {k: v.to_dict() for k, v in reports.items()},
        "elapsed_s": round(time.perf_counter() - t0, 3),
    }
    (out / "validation.json").write_text(json.dumps(result, indent=2, default=str), encoding="utf-8")
    (out / "validation.md").write_text(render_markdown(result), encoding="utf-8")
    log.info("validation overall=%s -> %s", result["overall"], out / "validation.json")
    return result


def render_markdown(res: dict) -> str:
    L = [f"# Validation report", "", f"- Tool: {res['tool']}", f"- Generated (UTC): {res['generated_utc']}", f"- Input: `{res['input']}`",
         f"- Printer profile: {res['printer_profile']['name']}, build volume {res['printer_profile']['build_volume_mm']}, nozzle {res['printer_profile']['nozzle_mm']} mm (assumed)",
         f"- **Overall: {res['overall']}**", "", "## Status definitions", ""]
    L += [f"- **{k}**: {v}" for k, v in res["status_definitions"].items()]
    L += ["", "Check kinds: " + "; ".join(f"`{k}` = {v}" for k, v in res["check_kinds"].items()), "", "## Summary", "",
          "| Subject | Status | PASS | WARNING | FAIL | REVIEW | SKIPPED |", "|---|---|---|---|---|---|---|"]
    for name, r in res["files"].items():
        c = r["counts"]
        L.append(f"| {name} | {r['status']} | {c['PASS']} | {c['WARNING']} | {c['FAIL']} | {c['REVIEW']} | {c['SKIPPED']} |")
    for name, r in res["files"].items():
        L += ["", f"## {name} - {r['status']}", "", "| Check | Kind | Status | Detail |", "|---|---|---|---|"]
        for c in r["checks"]:
            L.append(f"| {c['id']} | {c['kind']} | {c['status']} | {str(c['message']).replace('|', '/')} |")
    return "\n".join(L) + "\n"
