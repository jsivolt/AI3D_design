import math

import cadquery as cq
import pytest

from ai_cad.models import primitives as P
from ai_cad.validation.brep import intersection_volume, tight_bbox


def test_cube_volume_and_bbox():
    s = P.cube(20).val()
    assert s.Volume() == pytest.approx(8000, abs=1e-6)
    lo, hi = tight_bbox(s)
    assert [h - l for l, h in zip(lo, hi)] == pytest.approx([20, 20, 20], abs=1e-9)


def test_union_and_cut():
    a = cq.Workplane("XY").box(10, 10, 10)
    b = a.translate((5, 0, 0))
    assert a.union(b).val().Volume() == pytest.approx(1500, abs=1e-6)
    cyl = cq.Workplane("XY").cylinder(30, 5)
    assert cq.Workplane("XY").box(20, 20, 20).cut(cyl).val().Volume() == pytest.approx(8000 - math.pi * 25 * 20, abs=1e-3)


def test_holes_fillet_chamfer_shell():
    assert P.plate_with_holes().val().Volume() == pytest.approx(60 * 40 * 5 - 4 * math.pi * 9 * 5, abs=1e-3)
    f = cq.Workplane("XY").box(10, 10, 10).edges("|Z").fillet(2).val().Volume()
    assert f == pytest.approx(1000 - 4 * (4 - math.pi) * 10, abs=1e-6)
    c = cq.Workplane("XY").box(10, 10, 10).edges("|Z").chamfer(1).val().Volume()
    assert c == pytest.approx(1000 - 4 * 0.5 * 10, abs=1e-6)
    assert P.hollow_box().val().Volume() == pytest.approx(40 * 30 * 25 - 36 * 26 * 23, abs=1e-6)


def test_assembly_pair_fit_and_interference():
    a, b, asm = P.assembly_pair(0.2)
    assert intersection_volume(a.val(), b.val()) < 1e-9
    assert a.val().distance(b.val()) < 1e-9          # touching
    assert intersection_volume(a.translate((0, 0, -1)).val(), b.val()) > 1.0
    assert len(asm.toCompound().Solids()) == 2
