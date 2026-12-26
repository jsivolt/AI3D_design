"""Phase C2 (wall thickness), C4 (printability) and C5 (orientation) against analytic fixtures."""
import cadquery as cq
import numpy as np
import pytest
import trimesh

from ai_cad.core.geometry import Geometry
from ai_cad.exporters.io import export_stl
from ai_cad.validation import fixtures
from ai_cad.validation.context import ValidationContext
from ai_cad.validation.fdm import analyze_printability, printability_findings, rotation_down
from ai_cad.validation.orientation import AXES, export_oriented, optimize_orientation
from ai_cad.validation.thickness import analyze_thickness, thickness_findings

CTX = ValidationContext()   # nominal context: 0.84 mm minimum wall (two 0.42 mm lines)


def _mesh(tmp_path, w, name="m"):
    p = tmp_path / f"{name}.stl"
    export_stl(w, p)
    return trimesh.load(p, force="mesh")


def bx(x0, y0, z0, x1, y1, z1):
    return cq.Workplane("XY").box(x1 - x0, y1 - y0, z1 - z0, centered=False).translate((x0, y0, z0))


@pytest.mark.parametrize("name", ["uniform_shell", "stepped_plate", "local_thin_floor", "plate_with_holes", "wedge", "rib_on_plate", "standoff_thin_wall"])
def test_min_thickness_matches_analytic(tmp_path, name):
    w, exp = fixtures.ALL[name]()
    m = _mesh(tmp_path, w, name)
    r = analyze_thickness(m, CTX, shape=w.val() if hasattr(w, "val") else None, max_samples=12000)
    assert r.min_mm == pytest.approx(exp["min_wall"], abs=0.03), (name, r.min_mm)
    assert r.p01_mm <= r.p05_mm <= r.p50_mm and r.mean_mm >= r.min_mm


def test_uniform_shell_has_no_thin_region(tmp_path):
    w, _ = fixtures.uniform_shell(2.0)
    r = analyze_thickness(_mesh(tmp_path, w), CTX, shape=w.val(), max_samples=8000)
    assert not r.regions
    assert {f.status for f in thickness_findings(r, CTX, "shell") if f.rule_id == "wall.min"} <= {"PASS", "REVIEW"}


def test_local_thin_region_is_located_and_not_hidden_by_percentiles(tmp_path):
    w, exp = fixtures.local_thin_floor()
    m = _mesh(tmp_path, w)
    r = analyze_thickness(m, CTX, shape=w.val(), max_samples=12000)
    assert r.p50_mm > 1.0 and r.min_mm == pytest.approx(0.3, abs=0.03)   # percentiles look fine, the local defect is real
    assert len(r.regions) >= 1 and r.regions[0].min_thickness < 0.35
    assert abs(r.regions[0].centroid[0]) < 6 and abs(r.regions[0].centroid[1]) < 6
    f = thickness_findings(r, CTX, "plate")
    assert any(x.status == "FAIL" and x.rule_id == "wall.thin_region" and x.location for x in f)


def test_stepped_plate_reports_each_thin_step(tmp_path):
    w, exp = fixtures.stepped_plate()
    r = analyze_thickness(_mesh(tmp_path, w), CTX, shape=w.val(), max_samples=14000)
    mins = sorted(round(g.min_thickness, 1) for g in r.regions)
    assert 0.4 in mins and 0.8 in mins              # 0.4 and 0.8 mm steps are below the 0.84 mm limit
    assert not any(g.min_thickness > 0.85 for g in r.regions)


def test_plate_with_holes_hole_edge_found_where_brep_pairing_cannot(tmp_path):
    w, exp = fixtures.plate_with_holes()
    r = analyze_thickness(_mesh(tmp_path, w), CTX, shape=w.val(), max_samples=12000)
    assert r.min_mm == pytest.approx(0.5, abs=0.03)
    assert r.regions[0].kind in ("hole_or_bore_wall", "planar_wall")


def test_knife_edge_is_flagged_not_silently_passed(tmp_path):
    w, _ = fixtures.knife_edge()
    r = analyze_thickness(_mesh(tmp_path, w), CTX, shape=w.val(), max_samples=8000)
    st = {f.status for f in thickness_findings(r, CTX, "knife")}
    assert st & {"FAIL", "WARNING", "REVIEW"}
    assert any(g.kind == "sharp_edge_or_knife_edge" for g in r.regions)


def test_non_watertight_mesh_reports_limitation_not_pass():
    m = trimesh.creation.box((10, 10, 10))
    m.faces = m.faces[:-2]
    r = analyze_thickness(m, CTX)
    assert r.min_mm is None and r.limitations
    assert not any(f.status == "PASS" for f in thickness_findings(r, CTX, "open") if f.rule_id == "wall.min")


# ----------------------------------------------------------------------------------------------- C4 printability
def test_solid_box_has_no_risks(tmp_path):
    r = analyze_printability(_mesh(tmp_path, bx(0, 0, 0, 20, 20, 20)), CTX)
    assert r.risk_rating == "NONE" and not r.risks and r.first_layer_area == pytest.approx(400, rel=0.02)
    f = {x.rule_id: x for x in printability_findings(r, CTX, "box")}
    assert f["print.unsupported_island"].status == "PASS" and f["print.real_print_quality"].status == "REVIEW"


def test_hanging_pillar_is_an_unsupported_island(tmp_path):
    hook = bx(0, 0, 0, 5, 20, 30).union(bx(0, 0, 20, 30, 20, 30)).union(bx(25, 0, 10, 30, 20, 20))
    r = analyze_printability(_mesh(tmp_path, hook), CTX)
    isl = [x for x in r.risks if x.kind == "island"]
    assert len(isl) == 1 and isl[0].z == pytest.approx(10.1, abs=0.3) and isl[0].area_mm2 == pytest.approx(100, rel=0.05)
    assert r.risk_rating == "HIGH"
    f = {x.rule_id: x for x in printability_findings(r, CTX, "hook")}
    assert f["print.unsupported_island"].status in ("FAIL", "WARNING") and f["print.unsupported_island"].method.value == "HEURISTIC"


def test_bridge_span_and_threshold(tmp_path):
    arch = bx(0, 0, 0, 5, 40, 20).union(bx(35, 0, 0, 40, 40, 20)).union(bx(0, 0, 20, 40, 40, 24))
    r = analyze_printability(_mesh(tmp_path, arch), CTX)
    assert r.bridge_max_span == pytest.approx(30, abs=1.0) and any(x.kind == "bridge" for x in r.risks)
    f = {x.rule_id: x for x in printability_findings(r, CTX, "arch")}
    assert f["print.bridge"].status == "WARNING"        # 30 mm > the 20 mm ASSUMED generic rule


def test_orientation_changes_the_result(tmp_path):
    t = bx(15, 0, 0, 25, 10, 25).union(bx(0, 0, 25, 40, 10, 30))   # T-shape: lying on a Y face removes the overhang
    m = _mesh(tmp_path, t)
    up = analyze_printability(m, CTX)
    side = analyze_printability(m, CTX, rotation_down("-Y"))
    assert up.overhang_area + up.bridge_area > 0 and side.support_volume_est < up.support_volume_est


def test_thin_wall_and_slender_column_detected(tmp_path):
    m = _mesh(tmp_path, bx(0, 0, 0, 40, 40, 2).union(bx(10, 10, 2, 10.5, 30, 10)).union(bx(30, 30, 2, 33, 33, 40)))
    r = analyze_printability(m, CTX)
    kinds = {x.kind for x in r.risks}
    assert "thin_feature" in kinds and "slender" in kinds


def test_oversize_model_fails_against_effective_volume():
    ctx = ValidationContext.from_printerbot()
    if ctx.nominal:
        pytest.skip("no profile")
    big = trimesh.creation.box((120, 120, 255))
    r = analyze_printability(big, ctx)
    assert r.build_ok is False
    assert {f.status for f in printability_findings(r, ctx, "big") if f.rule_id == "print.build_volume"} == {"FAIL"}


# ----------------------------------------------------------------------------------------------- C5 orientation
def _bracket():
    return Geometry(bx(-20, -10, 0, 20, 10, 3).union(bx(-20, -10, 0, -17, 10, 30)))


def test_optimizer_ranks_six_axes_without_modifying_the_part():
    g = _bracket()
    before = g.bbox()
    r = optimize_orientation(g, ValidationContext.nominal_context(), None, max_candidates=6)
    assert len(r.candidates) == 6 and r.recommended is not None and r.nominal_context
    assert [c.rank for c in r.candidates] == list(range(1, 7))
    assert all(np.asarray(c.transform).shape == (4, 4) for c in r.candidates)
    assert g.bbox() == before and not r.sliced
    names = {c.name for c in r.candidates}
    assert names == {f"bottom={a}" if False else n for n in names} and len(names) == 6
    ranked = [c.cost for c in r.candidates]
    assert ranked == sorted(ranked)
    assert r.recommended.name != "bottom=+Z" or r.recommended.scores["support_volume_mm3"] <= min(c.scores["support_volume_mm3"] for c in r.candidates) + 1e-6


def test_optimizer_prefers_the_orientation_without_supports():
    # a flat plate with a tall rib: lying on the large face (as modelled) beats standing it on its small end
    g = Geometry(bx(-30, -30, 0, 30, 30, 2).union(bx(-30, -1, 2, 30, 1, 15)))
    r = optimize_orientation(g, ValidationContext.nominal_context(), None, max_candidates=6)
    assert r.recommended.scores["support_volume_mm3"] <= 1e-6 + min(c.scores["support_volume_mm3"] for c in r.candidates)


def test_optimizer_limits_candidates_and_validates_input():
    from ai_cad.errors import ParameterError
    g = _bracket()
    assert len(optimize_orientation(g, None, None, max_candidates=2).candidates) == 2
    with pytest.raises(ParameterError):
        optimize_orientation(g, None, None, max_candidates=0)
    with pytest.raises(ParameterError):
        optimize_orientation(g, None, None, user_orientations=["+Q"])
    assert len(AXES) == 6


def test_export_oriented_applies_rigid_transform_and_keeps_volume(tmp_path):
    g = _bracket()
    r = optimize_orientation(g, ValidationContext.nominal_context(), None, max_candidates=6)
    c = next(x for x in r.candidates if x.name.endswith("+X"))
    files = export_oriented(g, c, tmp_path)
    m = trimesh.load(files["stl"], force="mesh")
    assert m.bounds[0][2] == pytest.approx(0, abs=1e-6) and abs(m.volume) == pytest.approx(g.volume, rel=0.01)
    assert m.is_watertight


def test_bridge_span_is_distance_between_anchors_not_short_side(tmp_path):
    deck = bx(0, 0, 0, 5, 10, 10).union(bx(25, 0, 0, 30, 10, 10)).union(bx(0, 0, 10, 30, 10, 12))     # 20 mm gap, deck only 10 mm wide
    r = analyze_printability(_mesh(tmp_path, deck), CTX)
    assert r.bridge_max_span == pytest.approx(20, abs=1.0)
