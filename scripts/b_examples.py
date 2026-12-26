"""Phase B examples: generates verifiable STEP/STL for every geometry/feature type, hardware examples and the B4 assembly cases.
Writes to outputs/phase_b/ and raw results to reports/data/b_examples.json. Everything here is computed, nothing is hand-entered."""
from __future__ import annotations

import json
import math
import sys
import time
from pathlib import Path

import trimesh

from ai_cad.assembly import Assembly, Placement, to_print_pose
from ai_cad.core import Frame, Geometry, Part
from ai_cad.exporters.io import export_step, export_stl, step_shape
from ai_cad.features import (BlindHole, Boss, Chamfer, CircularPattern, Counterbore, Countersink, Fillet, Label, LinearPattern, MountingTab,
                             Rib, Shell, Slot, Standoff, ThroughHole, VentilationPattern, apply_all)
from ai_cad.geometry import (analytic_volume, box, cone, cylinder, extrusion, polygon_extrusion, revolution, rounded_box, sphere, tube)
from ai_cad.hardware import (NutTrap, button_hole, connector_cutout, connector_envelope, counterbored_screw_hole, heat_set_hole, led_hole,
                             microphone_port, pcb_envelope, screw_hole, screw_post, speaker_cavity)
from ai_cad.utils.preview import PALETTE, render_png

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "outputs" / "phase_b"
PI = math.pi
results: dict = {"geometry": {}, "features": {}, "hardware": {}, "assembly_cases": {}}


def save(group: str, name: str, g: Geometry, expected_volume: float | None = None, note: str = "") -> None:
    d = OUT / group
    d.mkdir(parents=True, exist_ok=True)
    sp, lp = d / f"{name}.step", d / f"{name}.stl"
    export_step(g.native, sp)
    export_stl(g.native, lp, drop_degenerate=True)
    back = Geometry(step_shape(sp))
    mesh = trimesh.load(str(lp), force="mesh")
    r = {"volume_mm3": round(g.volume, 6), "bbox_mm": [round(v, 4) for v in g.size], "solids": g.solid_count, "valid": g.is_valid,
         "step_reload_volume_mm3": round(back.volume, 6), "step_reload_valid": back.is_valid, "stl_watertight": bool(mesh.is_watertight),
         "stl_volume_mm3": round(float(mesh.volume), 3) if mesh.is_watertight else None, "stl_faces": int(len(mesh.faces)), "note": note}
    if expected_volume is not None:
        r["analytic_volume_mm3"] = round(expected_volume, 6)
        r["analytic_error_rel"] = abs(g.volume - expected_volume) / expected_volume
    results[group][name] = r


def geometry_examples() -> None:
    save("geometry", "box", box(20, 30, 10), analytic_volume("box", width=20, length=30, height=10))
    save("geometry", "rounded_box", rounded_box(40, 30, 10, 4), (40 * 30 - (4 - PI) * 16) * 10)
    save("geometry", "cylinder", cylinder(16, 12), analytic_volume("cylinder", diameter=16, height=12))
    save("geometry", "cone", cone(20, 8, 15), analytic_volume("cone", diameter_bottom=20, diameter_top=8, height=15))
    save("geometry", "tube", tube(20, 12, 15), analytic_volume("tube", outer_diameter=20, inner_diameter=12, height=15))
    save("geometry", "sphere", sphere(20), analytic_volume("sphere", diameter=20))
    save("geometry", "extrusion_ellipse", extrusion("ellipse", 8, a=24, b=14), PI * 12 * 7 * 8)
    save("geometry", "polygon_extrusion", polygon_extrusion([(0, 0), (30, 0), (30, 10), (10, 10), (10, 30), (0, 30)], 6), (30 * 10 + 10 * 20) * 6)
    save("geometry", "revolution", revolution([(3, 0), (8, 0), (8, 4), (5, 10), (3, 10)]), None, "profile revolved 360 deg about Z")


def feature_examples() -> None:
    base = box(50, 50, 10)
    v0 = base.volume
    save("features", "through_hole", ThroughHole(6, (0, 0, 10)).apply(base), v0 - PI * 9 * 10)
    save("features", "blind_hole", BlindHole(6, 5, (0, 0, 10)).apply(base), v0 - PI * 9 * 5)
    save("features", "counterbore", Counterbore(4, 8, 3, None, (0, 0, 10)).apply(base), v0 - PI * 4 * 7 - PI * 16 * 3)
    save("features", "countersink", Countersink(4, 8, 90, None, (0, 0, 10)).apply(base), None, "cone volume checked in tests")
    save("features", "slot", Slot(16, 5, None, 0, (0, 0, 10)).apply(base), v0 - (11 * 5 + PI * 6.25) * 10)
    save("features", "fillet", Fillet(3, "|Z").apply(base), v0 - (4 - PI) * 9 * 10)
    save("features", "chamfer", Chamfer(2, "|Z").apply(base), v0 - 4 * 0.5 * 4 * 10)
    save("features", "shell", Shell(2, ">Z").apply(base), v0 - 46 * 46 * 8)
    save("features", "rib", Rib(30, 3, 12, (1, 0, 0), (0, 0, 10)).apply(base), None, "union with base overlaps by construction")
    save("features", "boss", Boss(10, 8, 4, None, (0, 0, 10)).apply(base), v0 + PI * (25 - 4) * 8)
    save("features", "standoff", Standoff(7, 6, 3, (0, 0, 10)).apply(base), None)
    save("features", "mounting_tab", MountingTab(12, 10, 3, 3.4, up=(0, 0, 1), origin=(25, 0, 0), direction=(1, 0, 0)).apply(base), None)
    save("features", "ventilation_pattern", VentilationPattern(3, 4, 8, 8, 2.5, 6, origin=(0, 0, 10)).apply(base), v0 - 12 * ((6 - 2.5) * 2.5 + PI * 1.25 ** 2) * 10)
    save("features", "label_engraved", Label("AI-CAD", 6, 0.6, False, (0, 0, 10), (0, 0, 1)).apply(base), None)
    save("features", "label_embossed", Label("AI-CAD", 6, 0.6, True, (0, 0, 10), (0, 0, 1)).apply(base), None)
    save("features", "linear_pattern", LinearPattern(ThroughHole(4, (-15, 0, 10)), 4, (10, 0, 0)).apply(base), v0 - 4 * PI * 4 * 10)
    save("features", "circular_pattern", CircularPattern(ThroughHole(4, (15, 0, 10)), 6, (0, 0, 1), (0, 0, 0)).apply(base), v0 - 6 * PI * 4 * 10)
    combo = apply_all(rounded_box(60, 40, 8, 4), [Counterbore(3.4, 6.5, 3, None, (24, 14, 8)), Counterbore(3.4, 6.5, 3, None, (-24, 14, 8)),
                                                  Slot(14, 5, None, 0, (0, -10, 8)), Boss(8, 6, 3, None, (0, 8, 8)), Chamfer(0.5, ">Z")])
    save("features", "combined_part", combo, None, "rounded plate + counterbores + slot + boss + chamfer")


def hardware_examples() -> None:
    plate = box(60, 40, 6)
    g = apply_all(plate, [screw_hole("M3", (-20, -10, 6)), counterbored_screw_hole("M4", (-5, -10, 6)), heat_set_hole("M3", (10, -10, 6)),
                          NutTrap("M3", origin=(24, -10, 0), direction=(0, 0, 1)), led_hole("led_5mm", (-20, 10, 6)), button_hole("button_6mm", (-5, 10, 6)),
                          microphone_port(origin=(10, 10, 6))[0], microphone_port(origin=(10, 10, 6))[1]])
    save("hardware", "fastener_panel", g, None, "M3 clearance, M4 counterbore, M3 heat-set hole (assumed dims), M3 nut trap, LED, button, mic")
    save("hardware", "screw_posts", apply_all(box(50, 20, 3), [screw_post(m, 8, origin=(x, 0, 3)) for m, x in (("M2", -18), ("M2.5", -6), ("M3", 6), ("M4", 18))]), None,
         "tap pilot holes (assumed)")
    save("hardware", "speaker_panel", apply_all(box(50, 50, 8), speaker_cavity(origin=(0, 0, 8))), None, "28 mm speaker pocket + grille (assumed dims)")
    wall = box(80, 3, 30).translate(0, 1.5, 0)
    tools = [connector_cutout("usb_c_receptacle", 0.3, 3).translate(-25, 3, 8), connector_cutout("usb_a_receptacle", 0.3, 3).translate(0, 3, 8),
             connector_cutout("rj45_jack", 0.3, 3).translate(25, 3, 8)]
    for t in tools:
        wall = wall - t
    save("hardware", "connector_wall", wall, None, "typical (unverified) connector cut-outs")
    env = connector_envelope("usb_c_receptacle", True, True)
    save("hardware", "usb_c_envelope_with_plug", env, None, "receptacle body + plug overmold + cable stub (assumed)")
    p = pcb_envelope(50, 70, 1.6, 2.7, 3.5)
    save("hardware", "pcb_mock", p.geometry, None, "MOCK PCB")


def view(parts, name, elev=28, azim=-55, title=""):
    out = OUT / "previews"
    out.mkdir(parents=True, exist_ok=True)
    ms = []
    for i, g in enumerate(parts):
        p = out / f"_t{i}.stl"
        export_stl(g.native, p)
        ms.append((trimesh.load(str(p), force="mesh"), PALETTE[i % len(PALETTE)], 1.0))
        p.unlink()
    render_png(ms, out / name, elev, azim, title, px=700)


def assembly_cases() -> None:
    cases = results["assembly_cases"]
    # 1 PCB in electronic enclosure (Phase A implementation reused through the template)
    from ai_cad.templates import generate_design, get_template
    import tempfile
    with tempfile.TemporaryDirectory() as td:
        res = generate_design(get_template("electronic_enclosure").default_config(), td, validate=False)
        asm = res.output.assembly
        cases["pcb_in_enclosure"] = {"interference": asm.interference_matrix(), "clearance_lt_0.5mm": asm.clearance_report(0.5),
                                     "constraints": asm.check_constraints(), "bom": asm.bom()}
        ex = asm.exploded(30, "axis", (0, 0, 1), order=["base", "pcb_mock", "lid"])
        view(list(ex.values()), "asm_enclosure_exploded.png", title="PCB + enclosure exploded (mock PCB)")
        view([i.geometry() for i in asm.instances.values()], "asm_enclosure_assembled.png", title="PCB + enclosure assembled")
        asm.export_step(OUT / "assembly_enclosure.step")
    # 2 stud on mounting plate
    from ai_cad.templates import get_template as gt
    plate = Part("plate", ThroughHole(3.4, (0, 0, 4)).apply(rounded_box(40, 40, 4, 3)), frames={"top": Frame((0, 0, 4), (1, 0, 0), (0, 0, 1))})
    stud = Part("stud", cylinder(8, 10), frames={"bottom": Frame((0, 0, 0), (1, 0, 0), (0, 0, -1))})
    a = Assembly("stud_on_plate")
    a.add(plate, fixed=True)
    a.add(stud)
    a.mate("stud", "bottom", "plate", "top")
    a.constrain("no_interference", "plate", "stud")
    cases["stud_on_plate"] = {"interference": a.interference_matrix(), "distance_mm": a.distance("plate", "stud"), "constraints": a.check_constraints()}
    view([i.geometry() for i in a.instances.values()], "asm_stud_plate.png", title="stud mated on plate")
    # 3 cylinder in matching hole
    blk = Part("block", ThroughHole(10.4, (0, 0, 15)).apply(box(40, 40, 15)))
    pin = Part("pin", cylinder(10, 25))
    a = Assembly("pin_in_hole")
    a.add(blk, fixed=True)
    a.add(pin, translation=(0, 0, -5))
    a.constrain("no_interference", "block", "pin")
    a.constrain("min_gap", "block", "pin", 0.15)
    cases["cylinder_in_hole"] = {"interference": a.interference_matrix(), "radial_gap_mm": a.distance("block", "pin"), "constraints": a.check_constraints()}
    view([i.geometry() for i in a.instances.values()], "asm_pin_in_hole.png", title="cylinder in matching hole (0.2 mm diametral clearance)")
    # 4 multi-part bracket (template)
    with tempfile.TemporaryDirectory() as td:
        res = generate_design(gt("adjustable_support").default_config(), td, validate=False)
        asm = res.output.assembly
        cases["multi_part_bracket"] = {"interference": asm.interference_matrix(), "constraints": asm.check_constraints(), "bom": asm.bom()}
        view(list(asm.exploded(25).values()), "asm_support_exploded.png", title="adjustable support exploded")
    # 5 deliberate interference
    a = Assembly("deliberate_interference")
    a.add(blk, fixed=True)
    a.add(Part("pin_big", cylinder(11, 25)), translation=(0, 0, -5))
    a.constrain("no_interference", "block", "pin_big")
    expected = PI * (5.5 ** 2 - 5.2 ** 2) * 15
    iv = a.interference_volume("block", "pin_big")
    cases["deliberate_interference"] = {"measured_mm3": iv, "analytic_mm3": expected, "rel_error": abs(iv - expected) / expected, "constraints": a.check_constraints(),
                                        "detected": a.check_constraints()[0]["status"] == "FAIL"}
    view([i.geometry() for i in a.instances.values()], "asm_interference.png", title="deliberate interference (oversize pin)")
    # print pose vs assembly pose
    p2 = Part("lying_pin", cylinder(10, 25))
    a = Assembly()
    a.add(p2)
    a.add(Part("blk", box(30, 30, 30)))
    before = a.interference_volume("lying_pin", "blk")
    p2.print_geometry = to_print_pose(p2, "-X")
    cases["print_pose_not_applied_to_assembly"] = {"interference_before": before, "interference_after_print_pose": a.interference_volume("lying_pin", "blk"),
                                                   "assembly_size": list(a["lying_pin"].geometry().size), "print_size": list(p2.printable().size)}


def main() -> int:
    t = time.perf_counter()
    geometry_examples()
    feature_examples()
    hardware_examples()
    assembly_cases()
    results["elapsed_s"] = round(time.perf_counter() - t, 2)
    bad = [f"{g}/{n}" for g in ("geometry", "features", "hardware") for n, r in results[g].items()
           if not (r["valid"] and r["step_reload_valid"] and r["stl_watertight"] and abs(r["step_reload_volume_mm3"] - r["volume_mm3"]) < 1e-3
                   and r.get("analytic_error_rel", 0) < 1e-4)]
    results["problems"] = bad
    (ROOT / "reports" / "data").mkdir(parents=True, exist_ok=True)
    (ROOT / "reports" / "data" / "b_examples.json").write_text(json.dumps(results, indent=2, default=str))
    n = sum(len(results[g]) for g in ("geometry", "features", "hardware"))
    print(f"{n} examples, problems: {bad}, {results['elapsed_s']} s")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
