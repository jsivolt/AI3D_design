import pytest

from ai_cad.models import calibration as cal


def _diam(face):
    return face._geomAdaptor().Cylinder().Radius() * 2


@pytest.fixture(scope="module")
def models():
    return cal.all_models()


def test_clearance_list():
    assert cal.CLEARANCES == [0.10, 0.15, 0.20, 0.25, 0.30, 0.35, 0.40, 0.50]


def test_all_valid_and_expected_solids(models):
    for name, wp in models.items():
        assert wp.val().isValid(), name
    assert len(models["sliding_fit_set"].val().Solids()) == 1 + len(cal.CLEARANCES)


def test_screw_hole_diameters():
    plate = cal.screw_hole_test()["screw_hole_plate"].val()
    cyl = sorted({round(_diam(f), 3) for f in plate.Faces() if f.geomType() == "CYLINDER" and f.Area() > 30})
    assert cyl == sorted(round(3.0 + g, 3) for g in cal.CLEARANCES)


def test_cylinder_hole_diameters():
    plate = cal.cylinder_hole_test()["hole_plate"].val()
    cyl = sorted({round(_diam(f), 3) for f in plate.Faces() if f.geomType() == "CYLINDER" and f.Area() > 40})
    assert cyl == sorted(round(10.0 + g, 3) for g in cal.CLEARANCES)
