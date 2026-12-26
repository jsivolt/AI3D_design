"""Phase C deliverables: analytic fixtures, risk previews, orientation comparison, offline slices, correction example.
Writes models/previews/slices to outputs/phase_c/ (local) and JSON summaries to reports/data/c12_*.json. Never contacts a printer.
"""
from __future__ import annotations

import json
import shutil
import sys
import time
from pathlib import Path

import cadquery as cq
import numpy as np
import trimesh

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))
OUT = ROOT / "outputs" / "phase_c"
DATA = ROOT / "reports" / "data"
for d in (OUT / "models", OUT / "previews", OUT / "slices", OUT / "json"):
    d.mkdir(parents=True, exist_ok=True)

from ai_cad.exporters.io import export_step, export_stl  # noqa: E402
from ai_cad.slicer import BambuSlicer, ProfileSet  # noqa: E402
from ai_cad.templates import generate_design  # noqa: E402
from ai_cad.validation import fixtures  # noqa: E402
from ai_cad.validation.context import ValidationContext  # noqa: E402
from ai_cad.validation.engine import ValidationEngine  # noqa: E402
from ai_cad.validation.fdm import analyze_printability, printability_findings, render_risk_png  # noqa: E402
from ai_cad.validation.orientation import optimize_orientation  # noqa: E402
from ai_cad.validation.thickness import analyze_thickness, render_thickness_png  # noqa: E402
from ai_cad.validation.toolpath import feedback_from_slice_result  # noqa: E402

ctx = ValidationContext.from_printerbot()
prof = ProfileSet.from_printerbot()
index: dict = {}


def save(w, name):
    export_step(w, OUT / "models" / f"{name}.step")
    export_stl(w, OUT / "models" / f"{name}.stl")
    return trimesh.load(OUT / "models" / f"{name}.stl", force="mesh")


def bx(x0, y0, z0, x1, y1, z1):
    return cq.Workplane("XY").box(x1 - x0, y1 - y0, z1 - z0, centered=False).translate((x0, y0, z0))


# ---- C2: analytic wall thickness accuracy -------------------------------------------------------------------------------------------
acc = []
for name, fn in fixtures.ALL.items():
    w, exp = fn()
    m = save(w, f"c2_{name}")
    t0 = time.perf_counter()
    r = analyze_thickness(m, ctx, shape=w.val())
    dt = time.perf_counter() - t0
    truth = exp["min_wall"]
    row = {"fixture": name, "analytic_min_mm": truth, "measured_min_mm": r.min_mm, "brep_min_mm": r.brep_min_mm, "p01": r.p01_mm, "p05": r.p05_mm, "p50": r.p50_mm,
           "n_regions": len(r.regions), "spacing_mm": r.spacing_mm, "seconds": round(dt, 2), "note": exp.get("note"),
           "abs_error_mm": None if r.min_mm is None else round(abs(r.min_mm - truth), 4),
           "region_locations": [list(map(lambda v: round(v, 1), g.centroid)) for g in r.regions[:4]]}
    acc.append(row)
    render_thickness_png(m, r, OUT / "previews" / f"c2_{name}_thickness.png", vmax=3.0, title=f"{name}: thickness")
(DATA / "c12_thickness_accuracy.json").write_text(json.dumps(acc, indent=2, default=str))
index["thickness_accuracy"] = acc

# ---- C4: printability fixtures -------------------------------------------------------------------------------------------------------
cases = {
    "bridge": bx(0, 0, 0, 5, 10, 10).union(bx(25, 0, 0, 30, 10, 10)).union(bx(0, 0, 10, 30, 10, 12)),
    "t_overhang": bx(-3, -3, 0, 3, 3, 15).union(bx(-15, -5, 15, 15, 5, 18)),
    "hanging_pillar": bx(0, 0, 0, 30, 30, 3).union(bx(0, 0, 3, 5, 30, 20)).union(bx(20, 10, 12, 26, 20, 20)),
    "slender_column": bx(-15, -15, 0, 15, 15, 2).union(cq.Workplane("XY").workplane(offset=2).circle(1.5).extrude(30)),
    "oversize": bx(0, 0, 0, 256, 240, 10),
}
pr = {}
for name, w in cases.items():
    m = save(w, f"c4_{name}")
    r = analyze_printability(m, ctx)
    render_risk_png(m, r, ctx, OUT / "previews" / f"c4_{name}_risk.png", title=f"{name}: risk map (heuristic)")
    f = printability_findings(r, ctx, name)
    pr[name] = {"rating": r.risk_rating, "counts": r.counts(), "bridge_max_span": r.bridge_max_span, "overhang_area": round(r.overhang_area, 1), "island_area": round(r.island_area, 1),
                "build_ok": r.build_ok, "build_notes": r.build_notes, "findings": [(x.rule_id, x.status, x.method.value) for x in f if x.status != "PASS"]}
(DATA / "c12_printability_cases.json").write_text(json.dumps(pr, indent=2, default=str))
index["printability"] = pr

# ---- C5 + C6: orientation with real slices of the top two candidates (bracket) ---------------------------------------------------------
res = generate_design(ROOT / "configs" / "l_bracket.yaml", OUT / "models" / "l_bracket", validate=False)
stl = sorted((OUT / "models" / "l_bracket").glob("*.stl"))[0]
slicer = BambuSlicer()
t0 = time.perf_counter()
o = optimize_orientation(trimesh.load(stl), prof, max_candidates=6, slicer=slicer, slice_top=2, output_dir=OUT / "slices" / "orient_l_bracket")
orient = {"seconds": round(time.perf_counter() - t0, 1), **o.to_dict()}
(DATA / "c12_orientation_l_bracket.json").write_text(json.dumps(orient, indent=2, default=str))
index["orientation_l_bracket"] = {"recommended": orient["recommended"], "sliced": orient["sliced"], "seconds": orient["seconds"],
                                  "candidates": [{"name": c["name"], "rank": c["rank"], "cost": c["cost"], "slice": c.get("slice")} for c in orient["candidates"]]}

# ---- C6: slicer feedback for the bracket as modelled ---------------------------------------------------------------------------------------
m = trimesh.load(stl)
r = slicer.slice(stl, prof.printer, prof.process, prof.filament, OUT / "slices" / "l_bracket", timeout_s=240)
stats, fb = feedback_from_slice_result(r, ctx, m.bounds, None, "l_bracket")
fbj = {"slice": r.to_dict(), "gcode": stats.to_dict() if stats and hasattr(stats, "to_dict") else None,
       "findings": [{"rule_id": f.rule_id, "status": f.status, "method": f.method.value, "message": f.message} for f in fb]}
(DATA / "c12_slicer_feedback_l_bracket.json").write_text(json.dumps(fbj, indent=2, default=str))
index["slicer_feedback"] = {"ok": r.ok, "findings": [(f["rule_id"], f["status"]) for f in fbj["findings"]]}

# ---- full engineering report for the Phase A enclosure outputs and the cable clip --------------------------------------------------------
for label, src in (("phase_a_enclosure", ROOT / "outputs"), ("cable_clip", None)):
    d = src
    if src is None:
        d = OUT / "models" / "cable_clip"
        generate_design(ROOT / "configs" / "cable_clip.yaml", d, validate=False)
    rep = ValidationEngine(ctx, mode="full").validate_directory(d)
    rep.write(OUT / "json", stem=f"engineering_{label}")
    shutil.copy(OUT / "json" / f"engineering_{label}.json", DATA / f"c12_engineering_{label}.json")
    index[f"engine_{label}"] = {"overall": rep.overall, **rep.counts(), "timings_s": rep.timings_s}

(DATA / "c12_deliverables_index.json").write_text(json.dumps(index, indent=2, default=str))
print(json.dumps({k: (v if k not in ("thickness_accuracy",) else f"{len(v)} fixtures") for k, v in index.items()}, indent=1, default=str)[:3500])
