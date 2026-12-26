"""Phase B2: geometry primitives, engineering features, booleans, properties, STEP round-trip."""
import math

import pytest

from ai_cad.errors import GeometryError, ParameterError
from ai_cad.exporters.io import export_step, step_shape
from ai_cad.features import (BlindHole, Boss, Chamfer, CircularPattern, Counterbore, Countersink, Fillet, Label, LinearPattern, MountingTab,
                             Rib, Shell, Slot, Standoff, ThroughHole, VentilationPattern, apply_all)
from ai_cad.geometry import (analytic_volume, box, cone, cylinder, extrusion, polygon_extrusion, revolution, rounded_box, sphere, tube)
from ai_cad.core import Geometry

PI = math.pi


@pytest.mark.parametrize("g,kind,dims,tol", [
    (box(10, 20, 30), "box", dict(width=10, length=20, height=30), 1e-6),
    (cylinder(12, 7), "cylinder", dict(diameter=12, height=7), 1e-6),
    (tube(20, 12, 8), "tube", dict(outer_diameter=20, inner_diameter=12, height=8), 1e-6),
    (cone(20, 8, 15), "cone", dict(diameter_bottom=20, diameter_top=8, height=15), 1e-6),
    (sphere(18), "sphere", dict(diameter=18), 1e-6),
])
def test_primitive_analytic_volume(g, kind, dims, tol):
    assert g.is_valid and g.solid_count == 1
    assert g.volume == pytest.approx(analytic_volume(kind, **dims), rel=tol)


def test_primitive_bbox_sizes():
    assert box(10, 20, 30).size == pytest.approx((10, 20, 30), abs=1e-6)
    assert cylinder(12, 7).size == pytest.approx((12, 12, 7), abs=1e-6)
    assert sphere(18).size == pytest.approx((18, 18, 18), abs=1e-6)


def test_rounded_box_volume_and_extrusions():
    rb = rounded_box(40, 30, 10, 4)
    assert rb.volume == pytest.approx((40 * 30 - (4 - PI) * 16) * 10, rel=1e-6)
    p = polygon_extrusion([(0, 0), (10, 0), (10, 10), (0, 10)], 5)
    assert p.volume == pytest.approx(500, rel=1e-6)
    assert extrusion("circle", 6, diameter=10).volume == pytest.approx(PI * 25 * 6, rel=1e-6)
    # revolve a rectangle (r 3..5, z 0..4) => tube
    r = revolution([(3, 0), (5, 0), (5, 4), (3, 4)])
    assert r.volume == pytest.approx(PI * (25 - 9) * 4, rel=1e-6)


@pytest.mark.parametrize("fn,args", [
    (box, (0, 1, 1)), (box, (1, -1, 1)), (cylinder, (0, 5)), (tube, (10, 12, 5)), (sphere, (-1,)), (cone, (10, 10, 0)),
    (rounded_box, (10, 10, 5, 6)),
])
def test_invalid_primitive_parameters(fn, args):
    with pytest.raises(ParameterError):
        fn(*args)


def test_polygon_rejects_degenerate():
    with pytest.raises(ParameterError):
        polygon_extrusion([(0, 0), (1, 1)], 3)


def test_hole_features_volumes():
    base = box(40, 40, 10)  # z 0..10, centred on XY
    v0 = base.volume
    th = ThroughHole(5, (0, 0, 10)).apply(base)
    assert th.volume == pytest.approx(v0 - PI * 2.5 ** 2 * 10, rel=1e-6)
    bl = BlindHole(5, 4, (0, 0, 10)).apply(base)
    assert bl.volume == pytest.approx(v0 - PI * 2.5 ** 2 * 4, rel=1e-6)
    cb = Counterbore(4, 8, 3, None, (0, 0, 10)).apply(base)
    assert cb.volume == pytest.approx(v0 - PI * 4 * 7 - PI * 16 * 3, rel=1e-6)
    cs = Countersink(4, 8, 90, None, (0, 0, 10)).apply(base)
    cone_v = analytic_volume("cone", diameter_bottom=4, diameter_top=8, height=2)
    assert cs.volume == pytest.approx(v0 - PI * 4 * 8 - cone_v, rel=1e-3)
    sl = Slot(10, 4, None, 0, (0, 0, 10)).apply(base)
    assert sl.volume == pytest.approx(v0 - (6 * 4 + PI * 4) * 10, rel=1e-6)


def test_additive_features_and_patterns():
    base = box(60, 60, 4)
    b = Boss(8, 6, 3, None, (0, 0, 4)).apply(base)
    assert b.volume == pytest.approx(base.volume + PI * (16 - 2.25) * 6, rel=1e-6)
    assert b.size[2] == pytest.approx(10)
    lp = LinearPattern(ThroughHole(3, (-15, 0, 4)), 4, (10, 0, 0)).apply(base)
    assert lp.volume == pytest.approx(base.volume - 4 * PI * 2.25 * 4, rel=1e-6)
    cp = CircularPattern(ThroughHole(3, (15, 0, 4)), 6, (0, 0, 1), (0, 0, 0)).apply(base)
    assert cp.volume == pytest.approx(base.volume - 6 * PI * 2.25 * 4, rel=1e-6)
    v = VentilationPattern(2, 3, 8, 8, 2, 6, origin=(0, 0, 4)).apply(base)
    assert v.volume < base.volume and v.is_valid
    rb = Rib(20, 2, 8, (1, 0, 0), (0, 0, 4)).apply(base)
    assert rb.volume > base.volume and rb.is_valid
    t = MountingTab(10, 8, 3, 3.4, up=(0, 0, 1), origin=(30, 0, 0), direction=(1, 0, 0)).apply(base)
    assert t.size[0] > 60 and t.is_valid
    assert Standoff(6, 5, 2.5, (0, 0, 4)).apply(base).is_valid


def test_label_engrave_and_emboss():
    base = box(40, 20, 5)
    en = Label("A1", 6, 0.5, False, (0, 0, 5), (0, 0, 1)).apply(base)
    em = Label("A1", 6, 0.5, True, (0, 0, 5), (0, 0, 1)).apply(base)
    assert en.volume < base.volume < em.volume and en.is_valid and em.is_valid


def test_modifiers():
    b = box(20, 20, 10)
    assert Chamfer(1, "|Z").apply(b).volume == pytest.approx(b.volume - 4 * 0.5 * 10, rel=1e-6)
    f = Fillet(2, "|Z").apply(b)
    assert f.volume == pytest.approx(b.volume - 4 * (4 - PI) * 10, rel=1e-6)
    s = Shell(2, ">Z").apply(b)
    assert s.volume == pytest.approx(b.volume - 16 * 16 * 8, rel=1e-6)


@pytest.mark.parametrize("feat", [
    lambda: ThroughHole(0), lambda: BlindHole(3, -1), lambda: Counterbore(5, 4, 2), lambda: Countersink(5, 4),
    lambda: Slot(2, 5), lambda: Boss(4, 0), lambda: Fillet(-1), lambda: Shell(0), lambda: LinearPattern(ThroughHole(3), 0, (1, 0, 0)),
    lambda: Rib(0, 1, 1), lambda: ThroughHole(3, direction=(0, 0, 0)),
])
def test_invalid_feature_parameters(feat):
    with pytest.raises(ParameterError):
        feat()


def test_feature_too_deep_or_too_big_is_rejected():
    with pytest.raises(ParameterError):
        Shell(20).apply(box(10, 10, 10))
    with pytest.raises(GeometryError):
        Fillet(50, "|Z").apply(box(10, 10, 10))


def test_booleans_transforms_properties():
    a = box(10, 10, 10)
    b = box(10, 10, 10).translate(5, 0, 0)
    assert (a | b).volume == pytest.approx(1500, rel=1e-6)
    assert (a - b).volume == pytest.approx(500, rel=1e-6)
    assert (a & b).volume == pytest.approx(500, rel=1e-6)
    assert a.intersection_volume(b) == pytest.approx(500, rel=1e-6)
    m = box(10, 10, 10).translate(10, 0, 0).mirror("YZ")
    assert m.center_of_mass == pytest.approx((-10, 0, 5), abs=1e-6)
    r = box(10, 20, 30).rotate((0, 0, 1), 90)
    assert r.size == pytest.approx((20, 10, 30), abs=1e-6)
    assert box(10, 20, 30).surface_area == pytest.approx(2 * (200 + 300 + 600), rel=1e-6)
    lo, hi = a.translate(1, 2, 3).bbox()
    assert lo == pytest.approx((-4, -3, 3), abs=1e-6) and hi == pytest.approx((6, 7, 13), abs=1e-6)


def test_native_cadquery_access():
    g = box(10, 10, 10)
    assert hasattr(g.native, "faces") and g.shape.isValid()


def test_step_round_trip(tmp_path):
    g = apply_all(box(40, 30, 8), [Counterbore(3.4, 6.5, 3, None, (10, 10, 8)), Slot(12, 4, None, 0, (-8, -5, 8))])
    p = tmp_path / "x.step"
    export_step(g.native, p)
    back = Geometry(step_shape(p))
    assert back.volume == pytest.approx(g.volume, rel=1e-6)
    assert back.size == pytest.approx(g.size, abs=1e-5)
    assert back.is_valid and back.solid_count == 1


def test_sphere_stl_needs_degenerate_face_removal(tmp_path):
    import trimesh
    from ai_cad.exporters.io import export_stl
    export_stl(sphere(20).native, tmp_path / "raw.stl")
    export_stl(sphere(20).native, tmp_path / "clean.stl", drop_degenerate=True)
    assert not trimesh.load(str(tmp_path / "raw.stl"), force="mesh").is_watertight  # OCC pole triangles have zero area
    m = trimesh.load(str(tmp_path / "clean.stl"), force="mesh")
    assert m.is_watertight and m.volume == pytest.approx(analytic_volume("sphere", diameter=20), rel=0.01)
