"""Phase C1: unified findings, policy, engine, report; build-volume consistency with the real slicer profile."""
import json

import cadquery as cq
import pytest
import trimesh

from ai_cad.slicer import BuildVolume, ProfileSet
from ai_cad.validation.context import ValidationContext
from ai_cad.validation.engine import ValidationEngine, validate_directory_engine
from ai_cad.validation.findings import Finding, Method, from_check
from ai_cad.validation.material_rules import resolve_rules
from ai_cad.validation.policy import enforce, open_items, overall
from ai_cad.validation.report import load_report
from ai_cad.validation.result import Check, SKIPPED

PS = ProfileSet.from_printerbot()
HAVE = PS.printer.path.is_file() and PS.process.path.is_file()
REQUIRED = {"rule_id", "category", "status", "severity", "message", "part_id", "location", "expected_value", "actual_value", "unit", "method", "confidence", "evidence", "suggested_fix"}


def test_finding_has_all_required_fields_and_validates():
    f = Finding("x.y", "Geometry", "PASS", "ok", Method.EXACT, actual_value=1.0, unit="mm")
    assert set(f.to_dict()) == REQUIRED and f.to_dict()["method"] == "EXACT" and f.confidence == 1.0
    with pytest.raises(ValueError):
        Finding("x", "Geometry", "MAYBE", "bad")
    with pytest.raises(ValueError):
        Finding("x", "Nope", "PASS", "bad")


def test_manual_never_pass_and_heuristic_confidence_capped():
    assert Finding("m", "ManualReview", "PASS", "looks fine", Method.MANUAL).status == "REVIEW"
    h = Finding("h", "Printability", "PASS", "nothing found", Method.HEURISTIC, confidence=0.99)
    assert h.confidence == 0.7 and h.status == "PASS"


def test_low_confidence_pass_is_withheld_by_policy():
    f = Finding("s", "Slicer", "PASS", "weak", Method.MEASURED, confidence=0.1)
    assert enforce([f])[0].status == "REVIEW"
    e = Finding("e", "Geometry", "PASS", "exact", Method.EXACT, confidence=0.1)
    assert enforce([e])[0].status == "PASS"


def test_legacy_check_conversion_keeps_method():
    f = from_check(Check("t", "walls", "heuristic", "PASS", "m", 1.0))
    assert f.category == "WallThickness" and f.method is Method.HEURISTIC and f.confidence <= 0.7


def test_overall_and_open_items():
    fs = [Finding("a", "Geometry", "PASS", ""), Finding("b", "Geometry", "REVIEW", ""), Finding("c", "Geometry", "SKIPPED", "")]
    assert overall(fs) == "REVIEW" and len(open_items(fs)) == 1
    assert overall([]) == SKIPPED


def test_nominal_context_is_flagged_and_differs_from_effective():
    nom = ValidationContext.nominal_context()
    assert nom.nominal and nom.build_volume.size == (256, 256, 256) and "NOMINAL" in nom.to_dict()["build_volume"].get("note", "NOMINAL")
    if HAVE:
        eff = ValidationContext.from_printerbot()
        assert not eff.nominal and eff.build_volume.size == (256, 256, 250) and eff.build_volume.exclude


@pytest.mark.skipif(not HAVE, reason="printerbot profiles not available")
def test_build_volume_uses_slicer_profile_and_exclusion_zone():
    bv = ValidationContext.from_printerbot().build_volume
    assert bv.fits((230, 230, 245))[0]
    assert not bv.fits((250, 250, 245))[0]          # 256 mm plate minus the 18 x 28 mm exclusion zone leaves no 250 x 250 placement
    assert not bv.fits((230, 230, 251))[0]          # height: effective 250, nominal 256
    assert ValidationContext.nominal_context().build_volume.fits((230, 230, 251))[0]
    tight = BuildVolume(0, 0, 100, 100, 100, ((0, 0, 50, 50),))
    assert not tight.fits((60, 60, 10))[0] and tight.fits((40, 40, 10))[0]   # must be placed beside the exclusion rectangle


def test_material_rules_provenance_never_verified():
    rs = resolve_rules(None)
    assert rs.weakest_status().value == "ASSUMED" and rs.physical_calibration == "PENDING" and "not calibrated" in rs.max_conclusion()


def _box_dir(tmp_path, dims=(20, 20, 20)):
    from ai_cad.exporters.io import export_step, export_stl
    w = cq.Workplane("XY").box(*dims, centered=(True, True, False))
    export_step(w, tmp_path / "part.step")
    export_stl(w, tmp_path / "part.stl")
    return tmp_path


def test_engine_directory_report_schema_and_quick_vs_full(tmp_path):
    d = _box_dir(tmp_path)
    q = ValidationEngine(mode="quick")
    rq = q.validate_directory(d)
    rf = ValidationEngine(mode="full").validate_directory(d)
    assert rq.mode == "quick" and rf.mode == "full"
    assert rq.get("print.layers")[0].status == SKIPPED and not rq.get("print.first_layer") and rf.get("print.first_layer")
    assert rq.get("ctx.printer_profile")[0].status == "WARNING"          # nominal profile is disclosed
    assert rf.get("review.physical_fit")[0].status == "REVIEW"
    paths = rf.write(tmp_path / "out")
    data = load_report(paths["json"])
    assert data["schema"] == "ai_cad.validation/2" and REQUIRED <= set(data["findings"][0])
    assert "Overall geometry validation status" in paths["markdown"].read_text()


def test_engine_flags_oversize_part_against_effective_volume(tmp_path):
    if not HAVE:
        pytest.skip("no profiles")
    d = _box_dir(tmp_path, (120, 120, 252))
    r = ValidationEngine(ValidationContext.from_printerbot(), mode="quick").validate_directory(d)
    bv = r.get("print.build_volume")[0]
    assert bv.status == "FAIL" and not bv.evidence["nominal_profile"]
    rn = ValidationEngine(mode="quick").validate_directory(d)
    assert rn.get("print.build_volume")[0].status in ("WARNING", "PASS")   # nominal 256 height hides the real limit


def test_engine_invalid_inputs(tmp_path):
    from ai_cad.errors import GeometryError
    with pytest.raises(GeometryError):
        ValidationEngine().validate_directory(tmp_path / "missing")
    with pytest.raises(GeometryError):
        ValidationEngine().validate_directory(tmp_path)
    with pytest.raises(ValueError):
        ValidationEngine(mode="turbo")
    (tmp_path / "bad.stl").write_text("garbage")
    (tmp_path / "bad.step").write_text("garbage")
    r = ValidationEngine(mode="quick").validate_directory(tmp_path)
    assert r.overall == "FAIL" and {f.rule_id for f in r.findings if f.status == "FAIL"} >= {"step_import"} and any(f.part_id == "bad" for f in r.findings if f.status == "FAIL")


def test_engine_on_enclosure_outputs(enc_dir, tmp_path):
    r = validate_directory_engine(enc_dir, tmp_path, ValidationContext.from_printerbot() if HAVE else None, "quick")
    assert any(f.category == "Assembly" for f in r.findings)
    assert (tmp_path / "engineering_validation.json").is_file()
    assert json.loads((tmp_path / "engineering_validation.json").read_text())["counts"]


def test_legacy_runner_marks_nominal_profile(enc_dir, tmp_path):
    from ai_cad.validation.runner import validate_directory
    assert "NOMINAL" in validate_directory(enc_dir, tmp_path)["profile_basis"]


def test_mesh_only_nonwatertight_is_not_passed(tmp_path):
    m = trimesh.creation.box((10, 10, 10))
    m.faces = m.faces[:-2]
    m.export(tmp_path / "open.stl")
    r = ValidationEngine(mode="quick").validate_directory(tmp_path)
    assert r.overall in ("FAIL", "REVIEW", "WARNING")
    assert not any(f.status == "PASS" and f.rule_id.startswith("wall.") for f in r.findings)
