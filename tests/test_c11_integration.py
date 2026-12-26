"""Phase C11: end-to-end integration and negative cases. The slicing test runs the real offline Bambu Studio CLI (no printer contact)."""
import shutil
from pathlib import Path

import cadquery as cq
import pytest
import trimesh

from ai_cad.projects.store import ProjectStore
from ai_cad.readiness import ReadinessManager
from ai_cad.slicer import BambuSlicer, ProfileSet
from ai_cad.templates import generate_design, list_templates
from ai_cad.validation.context import ValidationContext
from ai_cad.validation.engine import ValidationEngine, merge
from ai_cad.validation.orientation import optimize_orientation
from ai_cad.validation.toolpath import feedback_from_slice_result

ROOT = Path(__file__).parent.parent
PROFILES_OK = (Path.home() / "printerbot" / "profiles" / "generated").exists() and shutil.which("bambu-studio") or (Path.home() / ".local/bin/bambu-studio").exists()
slicer_required = pytest.mark.skipif(not PROFILES_OK, reason="printerbot profiles / bambu-studio not available")
CFGS = {"electronic_enclosure": "configs/templates/electronic_enclosure.yaml", "mounting_plate": "configs/mounting_plate.yaml", "l_bracket": "configs/l_bracket.yaml",
        "pcb_holder": "configs/pcb_holder.yaml", "adjustable_support": "configs/adjustable_support.yaml", "u_bracket": "configs/u_bracket.yaml", "spacer": "configs/spacer.yaml",
        "cable_clip": "configs/cable_clip.yaml", "ventilation_panel": "configs/ventilation_panel.yaml"}
NOMINAL = ValidationContext.nominal_context()


def test_all_nine_templates_covered():
    assert len(CFGS) == 9 and set(CFGS) <= {t.name for t in list_templates()}


@pytest.mark.parametrize("name", sorted(CFGS))
def test_template_quick_engine_roundtrip(tmp_path, name):
    generate_design(ROOT / CFGS[name], tmp_path, validate=False)
    rep = ValidationEngine(NOMINAL, mode="quick").validate_directory(tmp_path)
    assert rep.findings and rep.overall in ("PASS", "WARNING", "REVIEW", "FAIL")
    assert "nominal" in str(rep.context).lower()
    assert not any(f.status == "PASS" and f.method.value == "MANUAL" for f in rep.findings)


def test_enclosure_local_thin_wall_found_and_located(tmp_path):
    generate_design(ROOT / CFGS["electronic_enclosure"], tmp_path, validate=False)
    rep = ValidationEngine(NOMINAL, mode="full").validate_directory(tmp_path)
    thin = [f for f in rep.findings if f.rule_id.startswith("wall.") and f.status in ("WARNING", "FAIL")]
    assert thin and any(f.location for f in thin)      # the Phase A enclosure has thin regions near the bosses / lid lip (documented in the Phase C report)


def test_interfering_pcb_detected_and_clearance_ok_case():
    from ai_cad.assembly import Assembly
    from ai_cad.core import Part
    from ai_cad.geometry import box
    from ai_cad.validation.assembly import analyze_assembly
    for z, expect in ((8, "FAIL"), (30, "PASS")):
        asm = Assembly("t")
        asm.add(Part("enc", box(60, 60, 20)), "enc")
        asm.add(Part("pcb", box(50, 50, 5)), "pcb", translation=(0, 0, z))
        _, fs = analyze_assembly(asm, ctx=NOMINAL)
        assert any(f.status == expect for f in fs), [(f.rule_id, f.status) for f in fs]


def test_oversize_flagged_against_effective_profile():
    ctx = ValidationContext.from_printerbot() if PROFILES_OK else NOMINAL
    if not PROFILES_OK:
        pytest.skip("no printerbot profiles")
    m = trimesh.creation.box((256, 240, 10))
    rep = ValidationEngine(ctx, mode="quick").validate_part("big", mesh=m)
    assert any(f.rule_id == "print.build_volume" and f.status == "FAIL" for f in rep)


def test_bracket_orientation_scores_differ(tmp_path):
    generate_design(ROOT / CFGS["l_bracket"], tmp_path, validate=False)
    m = trimesh.load(sorted(tmp_path.glob("*.stl"))[0])
    r = optimize_orientation(m, None, max_candidates=6)
    assert len(r.candidates) == 6 and r.recommended and r.nominal_context
    assert len({round(c.cost, 6) for c in r.candidates}) > 1
    assert r.candidates[0].name == r.recommended.name


@slicer_required
def test_end_to_end_config_to_slice_to_readiness(tmp_path):
    prof = ProfileSet.from_printerbot()
    ctx = ValidationContext.from_printerbot()
    store = ProjectStore(tmp_path / "projects")
    p = store.create("e2e", config=ROOT / CFGS["spacer"], previews=False)
    models = p.root / "revisions" / "rev_001" / "models"
    rep = ValidationEngine(ctx, mode="full").validate_directory(models)
    stl = sorted(models.glob("*.stl"))[0]
    o = optimize_orientation(trimesh.load(stl), prof, max_candidates=6)
    res = BambuSlicer().slice(stl, prof.printer, prof.process, prof.filament, tmp_path / "slice", timeout_s=240)
    assert res.ok
    bounds = trimesh.load(stl).bounds
    stats, fb = feedback_from_slice_result(res, ctx, bounds, rep.findings, "spacer")
    assert stats is not None and fb
    assert any(f.rule_id == "slicer.status" and f.status == "PASS" for f in fb)
    p.record_slice("rev_001", res.to_dict())
    rm = ReadinessManager(p, ctx)
    rm.record_validation("rev_001", merge([rep, type(rep)("fb", fb, rep.context, "full")], "e2e"))
    st = rm.status("rev_001")
    assert st.readiness in ("SLICE_VALIDATED", "REVIEW_REQUIRED", "GEOMETRY_FAILED")
    assert st.physical_calibration == "PENDING" and o.recommended
    assert p.verify("rev_001")
    assert (p.root / "history.json").exists()


def test_stale_approval_after_parameter_change(tmp_path):
    p = ProjectStore(tmp_path / "p").create("st", config=ROOT / CFGS["spacer"], previews=False)
    rm = ReadinessManager(p, NOMINAL)
    rep = ValidationEngine(NOMINAL, mode="quick").validate_directory(p.root / "revisions" / "rev_001" / "models")
    rm.record_validation("rev_001", rep)
    before = rm.status("rev_001")
    p.revise({"height": 12}, "change")
    assert rm.status("rev_002").readiness == "DRAFT"              # a new revision never inherits rev_001's review state
    assert rm.status("rev_001").readiness == before.readiness


def test_template_assembly_solid_count_not_judged_by_enclosure_expectation(tmp_path):
    generate_design(ROOT / CFGS["pcb_holder"], tmp_path, validate=False)
    rep = ValidationEngine(NOMINAL, mode="quick").validate_directory(tmp_path)
    assert not [f for f in rep.findings if f.rule_id == "solid_count" and f.status == "FAIL"]
