"""Phase B4: assembly system - frames, mates, interference, clearance, BOM, exploded view, print pose separation."""
import math

import pytest

from ai_cad.assembly import Assembly, Placement, to_print_pose
from ai_cad.core import Frame, Part
from ai_cad.errors import AssemblyError
from ai_cad.geometry import box, cylinder, tube


def _plate_with_hole():
    from ai_cad.features import ThroughHole
    g = ThroughHole(6, (0, 0, 5)).apply(box(40, 40, 5))
    return Part("plate", g, frames={"top": Frame((0, 0, 5), (1, 0, 0), (0, 0, 1)), "hole": Frame((0, 0, 5), (1, 0, 0), (0, 0, 1))},
                ref_points={"hole_center": (0, 0, 2.5)})


def _pin(d=5.8):
    return Part("pin", cylinder(d, 12), frames={"bottom": Frame((0, 0, 0), (1, 0, 0), (0, 0, -1)), "mid": Frame((0, 0, 6), (1, 0, 0), (0, 0, 1))})


def test_placement_translation_and_rotation():
    pl = Placement.from_euler((10, 0, 0), (0, 0, 90))
    assert pl.point((1, 0, 0)) == pytest.approx((10, 1, 0), abs=1e-9)
    g = pl.apply(box(10, 20, 5))
    assert g.size == pytest.approx((20, 10, 5), abs=1e-6)
    assert g.center_of_mass[0] == pytest.approx(10, abs=1e-6)


def test_pin_in_hole_clearance_and_no_interference():
    a = Assembly("pin_in_hole")
    a.add(_plate_with_hole(), fixed=True)
    a.add(_pin(5.8)).placement = Placement.from_euler((0, 0, -3))  # pin crosses the plate
    assert a.interference_volume("plate", "pin") == pytest.approx(0, abs=1e-3)
    assert a.distance("plate", "pin") == pytest.approx(0.1, abs=1e-4)  # (6 - 5.8) / 2 radial gap
    a.constrain("no_interference", "plate", "pin")
    a.constrain("min_gap", "plate", "pin", 0.05)
    assert all(c["status"] == "PASS" for c in a.check_constraints())


def test_artificial_interference_detected():
    a = Assembly()
    a.add(_plate_with_hole(), fixed=True)
    a.add(_pin(6.4)).placement = Placement.from_euler((0, 0, -3))
    expect = (math.pi * (3.2 ** 2 - 3.0 ** 2)) * 5
    assert a.interference_volume("plate", "pin") == pytest.approx(expect, rel=1e-3)
    a.constrain("no_interference", "plate", "pin")
    res = a.check_constraints()
    assert res[0]["status"] == "FAIL"
    assert a.interference_matrix()[0]["volume_mm3"] == pytest.approx(expect, rel=1e-3)


def test_mate_frames_and_offset():
    a = Assembly()
    a.add(_plate_with_hole(), fixed=True)
    a.add(_pin())
    a.mate("pin", "bottom", "plate", "top")
    lo, hi = a["pin"].geometry().bbox()
    assert lo[2] == pytest.approx(5, abs=1e-6) and hi[2] == pytest.approx(17, abs=1e-6)
    a.mate("pin", "bottom", "plate", "top", offset=(0, 0, 2))
    assert a["pin"].geometry().bbox()[0][2] == pytest.approx(7, abs=1e-6)
    with pytest.raises(AssemblyError):
        a.mate("plate", "top", "pin", "bottom")  # fixed
    with pytest.raises(AssemblyError):
        a.mate("pin", "nonexistent", "plate", "top")


def test_reference_points_in_assembly_coordinates():
    a = Assembly()
    a.add(_plate_with_hole(), translation=(100, 0, 0))
    assert a["plate"].ref_point("hole_center") == pytest.approx((100, 0, 2.5), abs=1e-9)


def test_unknown_instance_and_duplicate_names():
    a = Assembly()
    a.add(_pin())
    with pytest.raises(AssemblyError):
        a.add(_pin())
    with pytest.raises(AssemblyError):
        a.distance("pin", "ghost")


def test_print_pose_is_separate_from_assembly_pose():
    p = _pin()
    a = Assembly()
    a.add(p, translation=(0, 0, 0))
    a.add(Part("block", box(20, 20, 20)), translation=(0, 0, 0))
    v_before = a.interference_volume("pin", "block")
    p.print_geometry = to_print_pose(p, "-X")  # print the pin lying down
    assert p.printable().size != p.geometry.size
    assert a.interference_volume("pin", "block") == pytest.approx(v_before, rel=1e-9)
    assert a["pin"].geometry().size == pytest.approx(p.geometry.size, abs=1e-9)
    lo, _ = to_print_pose(p, "-X").bbox()
    assert lo[2] == pytest.approx(0, abs=1e-6)


def test_multi_part_bracket_bom_exploded_and_step(tmp_path):
    a = Assembly("bracket")
    a.add(Part("base", box(60, 40, 5), material="PLA"), fixed=True)
    a.add(Part("post", cylinder(10, 30), material="PETG"), "post_1", translation=(15, 0, 5))
    a.add(Part("post", cylinder(10, 30), material="PETG"), "post_2", translation=(-15, 0, 5))
    a.add(Part("top", box(60, 40, 4), material="PLA"), translation=(0, 0, 35))
    assert all(r["volume_mm3"] < 1e-3 for r in a.interference_matrix()) or a.interference_matrix() == []
    bom = a.bom()
    posts = [r for r in bom if r["part"] == "post"]
    assert posts[0]["qty"] == 2
    assert "part" in a.bom_csv().splitlines()[0]
    ex = a.exploded(30)
    assert set(ex) == set(a.instances)
    assert ex["top"].center_of_mass[2] > a["top"].geometry().center_of_mass[2] + 25
    p = a.export_step(tmp_path / "bracket.step")
    from ai_cad.exporters.io import step_shape
    assert len(step_shape(p).Solids()) == 4


def test_clearance_report_flags_tight_gap():
    a = Assembly()
    a.add(Part("a", box(10, 10, 10)))
    a.add(Part("b", box(10, 10, 10)), translation=(10.2, 0, 0))
    r = a.clearance_report(0.3)
    assert len(r) == 1 and r[0]["distance_mm"] == pytest.approx(0.2, abs=1e-6)
    assert a.clearance_report(0.1) == []


def test_pcb_in_enclosure_assembly(tmp_path):
    from ai_cad.templates import generate_design, get_template
    res = generate_design(get_template("electronic_enclosure").default_config(), tmp_path, validate=False)
    asm = res.output.assembly
    assert asm is not None and len(asm.instances) >= 3
    mx = asm.interference_matrix()
    assert all(r["volume_mm3"] < 1e-3 for r in mx), mx
    assert any(c["status"] == "PASS" for c in asm.check_constraints()) or asm.constraints == []


def test_exploded_explicit_order():
    a = Assembly()
    a.add(Part("a", box(10, 10, 10)), "a")
    a.add(Part("b", box(8, 8, 2)), "b", translation=(0, 0, -5))
    ex = a.exploded(20, "axis", order=["a", "b"])
    assert ex["b"].center_of_mass[2] == pytest.approx(-4 + 20)
    with pytest.raises(AssemblyError):
        a.exploded(20, "axis", order=["a"])
