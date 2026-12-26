"""Phase C3: advanced assembly and clearance analysis."""
import pytest

from ai_cad.assembly import Assembly
from ai_cad.core import Part
from ai_cad.errors import AssemblyError
from ai_cad.features import ThroughHole
from ai_cad.geometry import box, cylinder
from ai_cad.validation.assembly import (CLEARANCE, INTERFERENCE, TOUCHING, PairRule, analyze_assembly, analyze_pair, check_linear_path,
                                        connector_opening_check, fit_analysis, fit_findings, path_findings, tolerance_band)
from ai_cad.validation.context import ValidationContext


@pytest.fixture(scope="module")
def ctx():
    return ValidationContext.nominal_context()


def _plate(hole_d):
    return Part("plate", ThroughHole(hole_d, (0, 0, 5)).apply(box(40, 40, 5)))


def _asm(shaft_d, hole_d, z=0.0):
    a = Assembly("fit")
    a.add(_plate(hole_d), "plate")
    a.add(Part("pin", cylinder(shaft_d, 12)), "pin", translation=(0, 0, z))
    return a


def test_clearance_state_and_distance():
    a = Assembly()
    a.add(Part("a", box(10, 10, 10)), "a")
    a.add(Part("b", box(10, 10, 10)), "b", translation=(15, 0, 0))
    r = analyze_pair(a, "a", "b")
    assert r.state == CLEARANCE and r.distance_mm == pytest.approx(5.0, abs=1e-6)


def test_touching_is_not_interference():
    a = Assembly()
    a.add(Part("a", box(10, 10, 10)), "a")
    a.add(Part("b", box(10, 10, 10)), "b", translation=(10, 0, 0))
    r = analyze_pair(a, "a", "b")
    assert r.state == TOUCHING and r.volume_mm3 == 0
    assert r.contact_area_mm2 == pytest.approx(100, rel=1e-3)
    _, f = analyze_assembly(a)
    assert f[0].status == "PASS"


def test_interference_volume_and_region():
    a = Assembly()
    a.add(Part("a", box(10, 10, 10)), "a")
    a.add(Part("b", box(10, 10, 10)), "b", translation=(8, 0, 0))
    r = analyze_pair(a, "a", "b")
    assert r.state == INTERFERENCE and r.volume_mm3 == pytest.approx(200, rel=1e-6)
    assert len(r.regions) == 1 and r.regions[0]["size"] == pytest.approx([2, 10, 10], abs=1e-3)
    _, f = analyze_assembly(a)
    assert f[0].status == "FAIL"


def test_designed_interference_fit_is_warning_not_fail():
    a = Assembly()
    a.add(Part("a", box(10, 10, 10)), "a")
    a.add(Part("b", box(10, 10, 10)), "b", translation=(9.9, 0, 0))
    _, f = analyze_assembly(a, [PairRule("a", "b", interference_fit_max_mm3=15)])
    assert f[0].status == "WARNING"
    _, f = analyze_assembly(a, [PairRule("a", "b", interference_fit_max_mm3=1)])
    assert f[0].status == "FAIL"


def test_required_clearance_and_forbidden_touch():
    a = Assembly()
    a.add(Part("a", box(10, 10, 10)), "a")
    a.add(Part("b", box(10, 10, 10)), "b", translation=(10.2, 0, 0))
    assert analyze_assembly(a, [PairRule("a", "b", required_clearance_mm=0.3)])[1][0].status == "FAIL"
    assert analyze_assembly(a, [PairRule("a", "b", required_clearance_mm=0.1)])[1][0].status == "PASS"
    a2 = Assembly()
    a2.add(Part("a", box(10, 10, 10)), "a")
    a2.add(Part("b", box(10, 10, 10)), "b", translation=(10, 0, 0))
    assert analyze_assembly(a2, [PairRule("a", "b", required_clearance_mm=0.1)])[1][0].status == "FAIL"


def test_contact_outside_permitted_region_warns():
    a = Assembly()
    a.add(Part("a", box(10, 10, 10)), "a")
    a.add(Part("b", box(10, 10, 10)), "b", translation=(10, 0, 0))
    ok = analyze_assembly(a, [PairRule("a", "b", contact_region=((4, -6, -6), (6, 6, 6)))])[1][0]
    bad = analyze_assembly(a, [PairRule("a", "b", contact_region=((-50, -50, -50), (0, 50, 50)))])[1][0]
    assert ok.status == "PASS" and bad.status == "WARNING"


def test_unknown_instance_in_rule_raises():
    a = Assembly()
    a.add(Part("a", box(5, 5, 5)), "a")
    a.add(Part("b", box(5, 5, 5)), "b", translation=(20, 0, 0))
    with pytest.raises(AssemblyError):
        analyze_assembly(a, [PairRule("a", "zzz")])


def test_cylinder_in_hole_fit(ctx):
    a = _asm(5.7, 6.2)
    fit = fit_analysis(a.world_geometry("pin"), a.world_geometry("plate"))
    assert fit.found and fit.diametral_clearance == pytest.approx(0.5, abs=1e-6) and fit.axis_offset == pytest.approx(0, abs=1e-6)
    assert fit.engagement_mm > 0
    f = fit_findings(fit, ctx, "pin/plate")
    assert f[0].status == "PASS"
    assert fit_findings(fit_analysis(_asm(5.7, 6.0).world_geometry("pin"), _asm(5.7, 6.0).world_geometry("plate")), ctx, "x")[0].status == "WARNING"
    # worst-case band: nominal 0.3 mm, +-0.2+0.2 deviation (assumed) -> worst case negative
    band = tolerance_band(0.3, ctx, 0.2, 0.2)
    assert band.worst_case == pytest.approx(-0.1) and band.best_case == pytest.approx(0.7)


def test_fit_negative_cases(ctx):
    tight = fit_analysis(_asm(5.9, 6.0).world_geometry("pin"), _asm(5.9, 6.0).world_geometry("plate"))
    assert fit_findings(tight, ctx, "x")[0].status == "FAIL"  # 0.1 mm < 0.3 sliding requirement
    over = fit_analysis(_asm(6.2, 6.0).world_geometry("pin"), _asm(6.2, 6.0).world_geometry("plate"))
    assert not over.found
    assert fit_findings(over, ctx, "x")[0].status == "REVIEW"
    a = _asm(5.4, 6.0)
    assert a.interference_volume("pin", "plate") == 0


def test_screw_in_mounting_hole_offset_axis(ctx):
    a = Assembly()
    a.add(_plate(3.4), "plate")
    a.add(Part("screw", cylinder(3.0, 10)), "screw", translation=(0.15, 0, 0))
    fit = fit_analysis(a.world_geometry("screw"), a.world_geometry("plate"))
    assert fit.axis_offset == pytest.approx(0.15, abs=1e-6)
    assert fit.min_radial_gap == pytest.approx(0.2 - 0.15, abs=1e-6)


def test_linear_path_detects_collision_missed_by_nominal_pose():
    # pin is nominally clear of the plate, but inserting it along +Z is blocked by a pillar beside the hole
    a = Assembly()
    a.add(_plate(6.0), "plate")
    a.add(Part("pin", cylinder(5.0, 6)), "pin", translation=(0, 0, 10))
    a.add(Part("blocker", box(20, 2, 1.5)), "blocker", translation=(0, 0, 8))
    assert analyze_assembly(a)[0] and all(r.state == CLEARANCE or r.state == TOUCHING for r in analyze_assembly(a)[0])
    pr = check_linear_path(a, "pin", (0, 0, -1), 12, step=0.5, against=["blocker"])
    assert pr.blocked and pr.first_collision_mm == pytest.approx(0.5, abs=0.5)
    assert path_findings(pr)[0].status == "FAIL"
    assert "step" in pr.accuracy


def test_linear_path_free_and_swept_bbox_review():
    a = Assembly()
    a.add(_plate(6.0), "plate")
    a.add(Part("pin", cylinder(5.0, 6)), "pin", translation=(0, 0, 10))
    free = check_linear_path(a, "pin", (1, 0, 0), 6, step=1.0)
    assert not free.blocked and path_findings(free)[0].status == "PASS"
    down = check_linear_path(a, "pin", (0, 0, -1), 6, step=1.0)
    assert not down.blocked and path_findings(down)[0].status == "REVIEW"   # enters the hole: swept bbox overlaps the plate
    # a pin offset from the hole along its axis passes at nominal positions only if it does not hit the plate
    b = Assembly()
    b.add(Part("p", box(10, 10, 10)), "p")
    b.add(Part("q", box(2, 2, 2)), "q", translation=(0, 0, 7))
    pr = check_linear_path(b, "q", (0, 0, -1), 4, step=5.0)   # coarse step steps over the 10 mm... or lands inside
    assert pr.samples == 2
    with pytest.raises(AssemblyError):
        check_linear_path(b, "q", (0, 0, 0), 4)


def test_connector_plug_path():
    wall = Part("wall", ThroughHole(0, (0, 0, 0)).apply(box(40, 2, 20)) if False else box(40, 2, 20).cut(box(12, 4, 8)))
    a = Assembly()
    a.add(wall, "wall")
    a.add(Part("plug", box(10, 12, 6)), "plug", translation=(0, 8, 0))
    ok = connector_opening_check(a, "plug", (0, 1, 0), 10, ["wall"], step=0.5)
    assert ok[0].status == "PASS" and ok[-1].status == "REVIEW"
    b = Assembly()
    b.add(wall, "wall")
    b.add(Part("plug", box(16, 12, 6)), "plug", translation=(0, 8, 0))
    bad = connector_opening_check(b, "plug", (0, -1, 0), 10, ["wall"], step=0.5)
    assert bad[0].status == "FAIL"
