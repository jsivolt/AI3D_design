"""Phase A3: exercise CadQuery operations on 6 reference models; write STEP/STL + reports/phase_a3_cad_validation.md."""
from __future__ import annotations

import json
import sys
import time
import traceback
import warnings
from pathlib import Path

warnings.filterwarnings("ignore")
import cadquery as cq
import trimesh

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "outputs" / "a3_models"
OUT.mkdir(parents=True, exist_ok=True)

from ai_cad.exporters.io import export_step, export_stl, import_step, step_shape
from ai_cad.models import primitives as P
from ai_cad.validation.brep import intersection_volume, tight_bbox
from ai_cad.validation.mesh import load_mesh

rows = []


def check(name, fn):
    t = time.perf_counter()
    try:
        detail = fn()
        ok = True
    except Exception as exc:  # recorded, not hidden
        detail, ok = f"EXCEPTION {exc!r}", False
        traceback.print_exc()
    rows.append({"operation": name, "result": "PASS" if ok else "FAIL", "detail": detail, "seconds": round(time.perf_counter() - t, 3)})
    return ok


def near(a, b, tol=1e-6):
    assert abs(a - b) <= tol, f"{a} != {b}"


models = {}
# 1 cube
def t_cube():
    c = P.cube(20)
    s = c.val()
    near(s.Volume(), 8000.0, 1e-6)
    bb = s.BoundingBox()
    assert (round(bb.xlen, 6), round(bb.ylen, 6), round(bb.zlen, 6)) == (20, 20, 20)
    assert s.isValid()
    models["cube_20"] = c
    return f"volume {s.Volume():.4f}, bbox {bb.xlen}x{bb.ylen}x{bb.zlen}"
check("Primitive solid: 20x20x20 cube (volume/bbox)", t_cube)

def t_union():
    a = cq.Workplane("XY").box(10, 10, 10)
    b = cq.Workplane("XY").box(10, 10, 10).translate((5, 0, 0))
    u = a.union(b)
    near(u.val().Volume(), 1500.0, 1e-6)  # 2*1000 - overlap 500
    return f"union volume {u.val().Volume():.3f} (expected 1500)"
check("Boolean union (overlapping boxes)", t_union)

def t_cut():
    a = cq.Workplane("XY").box(20, 20, 20)
    c = cq.Workplane("XY").cylinder(30, 5)
    r = a.cut(c)
    import math
    near(r.val().Volume(), 8000 - math.pi * 25 * 20, 1e-3)
    return f"cut volume {r.val().Volume():.3f} (expected {8000 - math.pi * 25 * 20:.3f})"
check("Boolean cut (cylinder through cube)", t_cut)

def t_hole():
    import math
    m = P.plate_with_holes()
    expect = 60 * 40 * 5 - 4 * math.pi * 3 ** 2 * 5
    near(m.val().Volume(), expect, 1e-3)
    assert len(m.val().Solids()) == 1 and m.val().isValid()
    models["plate_with_holes"] = m
    return f"4 through holes d=6: volume {m.val().Volume():.3f} (expected {expect:.3f})"
check("Hole (4 through holes in plate)", t_hole)

def t_fillet_chamfer():
    m = P.filleted_block()
    s = m.val()
    assert s.isValid()
    full = 40 * 30 * 20
    assert s.Volume() < full
    assert len(s.Faces()) > 6
    models["filleted_block"] = m
    f = cq.Workplane("XY").box(10, 10, 10).edges("|Z").fillet(2)
    import math
    exp_f = 1000 - 4 * (4 - math.pi) * 10  # four corners each lose (r^2 - pi r^2/4)*h
    near(f.val().Volume(), exp_f, 1e-6)
    ch = cq.Workplane("XY").box(10, 10, 10).edges("|Z").chamfer(1)
    near(ch.val().Volume(), 1000 - 4 * 0.5 * 1 * 1 * 10, 1e-6)
    return f"fillet analytic volume ok ({f.val().Volume():.4f}); chamfer analytic ok ({ch.val().Volume():.4f}); combined block volume {s.Volume():.3f}, {len(s.Faces())} faces"
check("Fillet + Chamfer (analytic volume + combined block)", t_fillet_chamfer)

def t_shell():
    m = P.hollow_box()
    s = m.val()
    assert s.isValid()
    exp = 40 * 30 * 25 - 36 * 26 * 23
    near(s.Volume(), exp, 1e-6)
    models["hollow_box"] = m
    return f"shell wall 2 mm open-top: volume {s.Volume():.3f} (expected {exp})"
check("Shell (open-top box, wall 2 mm)", t_shell)

def t_standoffs():
    import math
    m = P.base_with_standoffs()
    s = m.val()
    assert s.isValid() and len(s.Solids()) == 1
    exp = 60 * 40 * 3 + 4 * math.pi * (3 ** 2 - 1.25 ** 2) * 8
    near(s.Volume(), exp, 1e-3)
    models["base_with_standoffs"] = m
    return f"union posts + cut pilot holes: volume {s.Volume():.3f} (expected {exp:.3f})"
check("Union+Cut: base plate with screw standoffs", t_standoffs)

asm_info = {}
def t_assembly():
    a, b, asm = P.assembly_pair(0.2)
    iv = intersection_volume(a.val(), b.val())
    assert iv < 1e-9, iv
    # touching faces -> zero volume; peg-socket radial gap = 0.1
    d = a.val().distance(b.val())
    assert d < 1e-9  # in contact (block underside on plate top)
    # deliberate interference: push A 1 mm further down into B
    bad = a.translate((0.0, 0.0, -1.0))
    iv_bad = intersection_volume(bad.val(), b.val())
    assert iv_bad > 1.0
    models["assembly_part_a_peg_block"] = a
    models["assembly_part_b_socket_plate"] = b
    asm_info["asm"] = asm
    return f"fit-state intersection volume {iv:.2e} mm^3; contact distance {d:.2e}; deliberate 1 mm overlap detected: {iv_bad:.3f} mm^3"
check("Assembly + Intersection volume (2 parts, mate)", t_assembly)

def t_asm_export():
    asm = asm_info["asm"]
    export_step(asm, OUT / "assembly_pair.step")
    back = step_shape(OUT / "assembly_pair.step")
    assert len(back.Solids()) == 2
    near(back.Volume(), sum(c.Volume() for c in [models["assembly_part_a_peg_block"].val(), models["assembly_part_b_socket_plate"].val()]), 1e-3)
    return f"assembly STEP re-imported: {len(back.Solids())} solids"
check("Assembly STEP export + reimport", t_asm_export)

def t_export_all():
    msgs = []
    for name, wp in models.items():
        sp, lp = OUT / f"{name}.step", OUT / f"{name}.stl"
        export_step(wp, sp)
        export_stl(wp, lp)
        re = step_shape(sp)
        s = wp.val()
        (l1, h1), (l2, h2) = tight_bbox(s), tight_bbox(re)
        dev = max(abs(a - b) for a, b in zip(l1 + h1, l2 + h2))
        assert dev < 1e-6, (name, dev)  # default OCC bbox is padded on curved faces (observed 0.05 mm after STEP reimport), so tight bbox is used
        near(re.Volume(), s.Volume(), 1e-3)
        assert re.isValid()
        m = load_mesh(lp)
        assert m.is_watertight and m.is_winding_consistent, name
        rel = abs(m.volume - s.Volume()) / s.Volume()
        assert rel < 5e-3, (name, rel)
        msgs.append(f"{name}: STEP {sp.stat().st_size} B, STL {lp.stat().st_size} B, {len(m.faces)} tris, vol B-rep {s.Volume():.3f} / mesh {m.volume:.3f} (err {rel * 100:.4f}%)")
    return msgs
check("STEP export / STEP import round-trip / STL export / watertight mesh (all models)", t_export_all)

def t_selfmade_step():
    """STEP import using a self-generated file, written independent of the CadQuery solid wrapper."""
    p = ROOT / "assets" / "step" / "selftest_bracket.step"
    br = (cq.Workplane("XY").box(30, 20, 4).faces(">Z").workplane().rect(20, 10, forConstruction=True).vertices().hole(4).edges("|Z").fillet(1.0))
    export_step(br, p)
    wp = import_step(p)
    s = wp.val()
    assert s.isValid()
    near(s.Volume(), br.val().Volume(), 1e-3)
    return f"assets/step/selftest_bracket.step imported: valid={s.isValid()}, volume {s.Volume():.3f}, faces {len(s.Faces())}"
check("STEP import (self-generated asset)", t_selfmade_step)

def t_bbox_vol():
    s = models["plate_with_holes"].val()
    bb = s.BoundingBox()
    return f"bbox min=({bb.xmin:.1f},{bb.ymin:.1f},{bb.zmin:.1f}) max=({bb.xmax:.1f},{bb.ymax:.1f},{bb.zmax:.1f}); center of mass {tuple(round(c, 3) for c in s.Center().toTuple())}"
check("Bounding box + centre of mass", t_bbox_vol)

n_fail = sum(r["result"] != "PASS" for r in rows)
(ROOT / "outputs" / "a3_results.json").write_text(json.dumps(rows, indent=2, default=str), encoding="utf-8")
lines = ["# Phase A3 - CAD Engine Validation", "",
         f"Generated by `scripts/a3_cad_validation.py` on {time.strftime('%Y-%m-%d %H:%M:%S')} (real execution results).", "",
         f"CadQuery {cq.__version__}, OCP/OpenCASCADE via `cadquery-ocp`, trimesh {trimesh.__version__}, Python {sys.version.split()[0]}.", "",
         f"**Result: {len(rows) - n_fail}/{len(rows)} checks PASS.**", "",
         "| # | Operation | Result | Time (s) | Detail |", "|---|---|---|---|---|"]
for i, r in enumerate(rows, 1):
    d = r["detail"]
    d = "<br>".join(d) if isinstance(d, list) else d
    lines.append(f"| {i} | {r['operation']} | {r['result']} | {r['seconds']} | {d} |")
lines += ["", "## Generated test models (`outputs/a3_models/`)", "", "| Model | STEP | STL |", "|---|---|---|"]
for name in models:
    lines.append(f"| {name} | {name}.step | {name}.stl |")
lines += ["| assembly_pair (2 parts) | assembly_pair.step | (parts exported individually) |", "",
          "Requirement mapping: 6 models = cube_20, plate_with_holes, filleted_block, hollow_box, base_with_standoffs, assembly parts A/B (+ assembly_pair.step).",
          "Operations covered: solid creation, Boolean union, Boolean cut, fillet, chamfer, hole, shell, STEP import, STEP export, STL export, assembly, intersection volume, bounding box, volume.", "",
          "## Notes", "",
          "- Volumes are compared to closed-form values (tolerance 1e-3 mm^3 or tighter) rather than only checking `isValid`.",
          "- STL tessellation: linear tolerance 0.01 mm, angular 0.1 rad; mesh-vs-B-rep volume error limit 0.5 %.",
          "- STEP import test uses a self-generated file (`assets/step/selftest_bracket.step`); no external hardware model was used.",
          "- Headless: all runs without display or GUI."]
(ROOT / "reports" / "phase_a3_cad_validation.md").write_text("\n".join(lines) + "\n", encoding="utf-8")
print(f"{len(rows) - n_fail}/{len(rows)} PASS")
sys.exit(1 if n_fail else 0)
