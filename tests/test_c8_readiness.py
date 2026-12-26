"""Phase C8: review workflow and manufacturing readiness. The slice record in these unit tests is a hand-written stand-in (no slicer run)."""
from pathlib import Path

import pytest

from ai_cad.errors import ConfigError, ProjectError
from ai_cad.projects.store import ProjectStore
from ai_cad.readiness import ReadinessManager
from ai_cad.validation.context import ValidationContext
from ai_cad.validation.engine import ValidationEngine
from ai_cad.validation.findings import Finding, Method
from ai_cad.validation.report import UnifiedReport

CFG = Path(__file__).parent.parent / "configs" / "spacer.yaml"
CTX = ValidationContext.nominal_context()


@pytest.fixture()
def proj(tmp_path):
    return ProjectStore(tmp_path / "p").create("rd", config=CFG, previews=False)


def _report(statuses):
    fs = [Finding(rid, "Geometry", st, f"{rid} {st}", Method.EXACT if st != "REVIEW" else Method.MANUAL, part_id="spacer") for rid, st in statuses]
    return UnifiedReport("t", fs, CTX.to_dict(), "quick")


def _slice(p, rev="rev_001"):
    p.record_slice(rev, {"ok": True, "model": "x.stl", "time_s": 10, "filament_g": 1.0})


def test_no_validation_is_draft(proj):
    s = ReadinessManager(proj, CTX).status("rev_001")
    assert s.readiness == "DRAFT" and s.geometry_status == "NONE" and s.physical_calibration == "PENDING"


def test_fail_gives_geometry_failed_and_cannot_be_accepted(proj):
    m = ReadinessManager(proj, CTX)
    m.record_validation("rev_001", _report([("a", "FAIL"), ("b", "PASS")]))
    s = m.status("rev_001")
    assert s.readiness == "GEOMETRY_FAILED" and s.geometry_status == "FAIL"
    with pytest.raises(ProjectError):
        m.add_review("rev_001", "a", "ACCEPT_RISK", "alice", "ok", residual_risk="none")
    _slice(proj)
    assert m.status("rev_001").readiness == "GEOMETRY_FAILED"          # slicing cannot hide it
    with pytest.raises(ProjectError):
        m.approve_for_test_print("rev_001", "alice", "go")
    assert [f.status for f in m.findings("rev_001") if f.rule_id == "a"] == ["FAIL"]   # automatic result untouched


def test_full_lifecycle_to_physically_verified(proj):
    m = ReadinessManager(proj, CTX, material="PLA-test")
    m.record_validation("rev_001", _report([("w", "WARNING"), ("r", "REVIEW"), ("ok", "PASS")]))
    assert m.status("rev_001").readiness == "REVIEW_REQUIRED" and len(m.status("rev_001").open_items) == 2
    with pytest.raises(ConfigError):
        m.add_review("rev_001", "w", "ACCEPT_RISK", "alice", "fine")                 # no residual risk statement
    with pytest.raises(ConfigError):
        m.add_review("rev_001", "nope", "NOTE", "alice", "x")
    with pytest.raises(ConfigError):
        m.add_review("rev_001", "w", "ACCEPT_RISK", "", "fine", residual_risk="r")
    m.add_review("rev_001", "w", "ACCEPT_RISK", "alice", "thin but non-structural", evidence=["photo.png"], residual_risk="may need a re-print")
    m.add_review("rev_001", "r", "ACCEPT_RISK", "alice", "checked visually", residual_risk="visual only")
    assert m.status("rev_001").readiness == "REVIEW_REQUIRED"                       # still not sliced
    _slice(proj)
    s = m.status("rev_001")
    assert s.readiness == "SLICE_VALIDATED" and not s.open_items
    m.approve_for_test_print("rev_001", "bob", "print one test piece")
    assert m.status("rev_001").readiness == "APPROVED_FOR_TEST_PRINT"
    with pytest.raises(ConfigError):
        m.record_physical("rev_001", "bob", {"printer": "P1S"}, [{"feature": "d", "nominal_mm": 5, "measured_mm": 5.1}])   # missing print date
    with pytest.raises(ConfigError):
        m.record_physical("rev_001", "bob", {"printer": "P1S", "printed_on": "2025-01-01"}, [])
    m.record_physical("rev_001", "bob", {"printer": "P1S", "printed_on": "2025-01-01"}, [{"feature": "d", "nominal_mm": 5, "measured_mm": 5.1}])
    s = m.status("rev_001")
    assert s.readiness == "PHYSICALLY_VERIFIED" and s.physical_calibration == "RECORDED"


def test_approval_requires_slice_validated_state(proj):
    m = ReadinessManager(proj, CTX)
    m.record_validation("rev_001", _report([("ok", "PASS")]))
    with pytest.raises(ProjectError):
        m.approve_for_test_print("rev_001", "bob", "go")      # not sliced yet
    with pytest.raises(ProjectError):
        m.record_physical("rev_001", "bob", {"printer": "P1S", "printed_on": "2025-01-01"}, [{"feature": "d", "nominal_mm": 5, "measured_mm": 5.1}])


def test_approval_invalidated_by_file_param_and_print_config_changes(proj):
    m = ReadinessManager(proj, CTX)
    m.record_validation("rev_001", _report([("ok", "PASS")]))
    _slice(proj)
    m.approve_for_test_print("rev_001", "bob", "go")
    assert m.status("rev_001").readiness == "APPROVED_FOR_TEST_PRINT"
    # different print configuration
    other = ValidationContext.from_printerbot()
    s = ReadinessManager(proj, other).status("rev_001")
    assert s.readiness == "REVIEW_REQUIRED" and "print configuration" in s.approval["stale_reason"]
    # different material
    s = ReadinessManager(proj, CTX, material="PETG").status("rev_001")
    assert not s.approval["valid"] and "material" in s.approval["stale_reason"]
    # a model file edited on disk
    stl = next((proj.root / "revisions" / "rev_001" / "models").glob("*.stl"))
    stl.write_bytes(stl.read_bytes() + b" ")
    s = m.status("rev_001")
    assert s.readiness == "REVIEW_REQUIRED" and "model files changed" in s.approval["stale_reason"]


def test_review_becomes_stale_when_file_changes_and_withdraw_works(proj):
    m = ReadinessManager(proj, CTX)
    m.record_validation("rev_001", _report([("w", "WARNING")]))
    ev = m.add_review("rev_001", "w", "ACCEPT_RISK", "alice", "ok", residual_risk="r")
    assert m.status("rev_001").open_items == []
    m.withdraw("rev_001", ev["id"], "alice", "changed my mind")
    assert len(m.status("rev_001").open_items) == 1
    m.add_review("rev_001", "w", "ACCEPT_RISK", "alice", "ok again", residual_risk="r")
    assert m.status("rev_001").open_items == []
    stl = next((proj.root / "revisions" / "rev_001" / "models").glob("*.stl"))
    stl.write_bytes(stl.read_bytes() + b" ")
    s = m.status("rev_001")
    assert len(s.open_items) == 1 and any(not r["valid"] for r in s.reviews)
    assert len(m.events("rev_001")) == 3                                            # append-only history


def test_rejected_review_keeps_item_open(proj):
    m = ReadinessManager(proj, CTX)
    m.record_validation("rev_001", _report([("w", "WARNING")]))
    m.add_review("rev_001", "w", "REJECT", "alice", "needs a fix")
    assert len(m.status("rev_001").open_items) == 1


def test_new_revision_does_not_inherit_approval(proj):
    m = ReadinessManager(proj, CTX)
    m.record_validation("rev_001", _report([("ok", "PASS")]))
    _slice(proj)
    m.approve_for_test_print("rev_001", "bob", "go")
    rev2 = proj.revise({"height": 12.0}, previews=False)
    assert m.status(rev2).readiness == "DRAFT" and m.status("rev_001").readiness == "APPROVED_FOR_TEST_PRINT"


def test_real_engine_report_roundtrip(proj):
    rep = ValidationEngine(CTX, mode="quick").validate_directory(proj.root / "revisions" / "rev_001" / "models")
    m = ReadinessManager(proj, CTX)
    m.record_validation("rev_001", rep)
    s = m.status("rev_001")
    assert s.geometry_status == rep.overall and s.readiness in ("REVIEW_REQUIRED", "GEOMETRY_FAILED")
