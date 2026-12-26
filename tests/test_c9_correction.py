"""Phase C9: suggestions and safe parameter patches (real generation + validation)."""
from pathlib import Path

import pytest
import yaml

from ai_cad.correction import Patch, apply_patch, load_patch, suggest, validate_patch
from ai_cad.correction.suggest import Suggestion
from ai_cad.errors import ConfigError, ProjectError
from ai_cad.projects.store import ProjectStore
from ai_cad.validation.context import ValidationContext
from ai_cad.validation.engine import ValidationEngine
from ai_cad.materials.db import DataStatus
from ai_cad.validation.findings import Finding, Method
from ai_cad.validation.material_rules import RuleValue

CFG = Path(__file__).parent.parent / "configs"
CTX = ValidationContext.nominal_context()
# Template schemas already forbid globally thin parts (>= 1.0 mm), so the wall rule is tightened to 1.5 mm (as a coarser nozzle or a stricter material profile would)
STRICT = ValidationContext.nominal_context()
STRICT.rules.values["min_wall_mm"] = RuleValue(1.5, DataStatus.ASSUMED, "test: stricter material rule")
FIELDS = {"issue_id", "affected_part", "affected_feature", "current_parameter", "recommended_parameter", "reason", "expected_effect", "confidence", "requires_user_review"}


@pytest.fixture()
def thin_plate(tmp_path):
    d = yaml.safe_load((CFG / "mounting_plate.yaml").read_text())
    d["parameters"]["thickness"] = 1.0
    cfg = tmp_path / "thin.yaml"
    cfg.write_text(yaml.safe_dump(d))
    return ProjectStore(tmp_path / "p").create("thin", config=cfg, previews=False)


def test_suggestion_has_required_fields_and_traceable_patch(thin_plate):
    rep = ValidationEngine(STRICT, mode="quick").validate_directory(thin_plate.root / "revisions/rev_001/models")
    sug = suggest(rep.findings, "mounting_plate", thin_plate.design("rev_001")["parameters"], STRICT)
    wall = [s for s in sug if s.kind == "increase_wall_thickness"]
    assert wall and FIELDS <= set(wall[0].to_dict())
    assert wall[0].patch == {"thickness": pytest.approx(1.68)} and wall[0].requires_user_review is True
    assert wall[0].current_parameter == {"thickness": 1.0}


def test_apply_patch_creates_new_revision_and_revalidates(thin_plate):
    rep = ValidationEngine(STRICT, mode="quick").validate_directory(thin_plate.root / "revisions/rev_001/models")
    p = Patch("mounting_plate", "rev_001", {"thickness": 2.0}, ["wall.min@plate"])
    before = (thin_plate.root / "revisions/rev_001/design.yaml").read_text()
    r = apply_patch(thin_plate, p, "alice", STRICT, mode="quick")
    assert r["new_rev"] == "rev_002" and r["base_rev"] == "rev_001" and r["readiness"] != "DRAFT"
    assert thin_plate.design("rev_002")["parameters"]["thickness"] == 2.0
    assert (thin_plate.root / "revisions/rev_001/design.yaml").read_text() == before         # old revision untouched
    new_rep = ValidationEngine(STRICT, mode="quick").validate_directory(thin_plate.root / "revisions/rev_002/models")
    assert new_rep.get("wall.min")[0].status == "PASS" and rep.get("wall.min")[0].status == "WARNING"
    assert thin_plate.history()[-1]["param_changes"]["changed"]["thickness"] == {"from": 1.0, "to": 2.0}


def test_apply_requires_confirmation_and_known_base(thin_plate):
    p = Patch("mounting_plate", "rev_001", {"thickness": 2.0})
    with pytest.raises(ConfigError):
        apply_patch(thin_plate, p, "  ", CTX)
    with pytest.raises(ProjectError):
        apply_patch(thin_plate, Patch("mounting_plate", "rev_099", {"thickness": 2.0}), "a", CTX)
    assert thin_plate.revisions() == ["rev_001"]


@pytest.mark.parametrize("patch", [
    Patch("mounting_plate", "rev_001", {"width": 90}),                    # not on the allow-list
    Patch("mounting_plate", "rev_001", {"thickness": "1; import os"}),    # not a number
    Patch("mounting_plate", "rev_001", {"thickness": True}),
    Patch("mounting_plate", "rev_001", {"thickness": float("nan")}),
    Patch("mounting_plate", "rev_001", {"thickness": -1}),
    Patch("mounting_plate", "rev_001", {"thickness": 100}),               # > 5x
    Patch("mounting_plate", "rev_001", {"nonexistent": 1}),
    Patch("spacer", "rev_001", {"inner_diameter": 3}),                    # wrong template
    Patch("mounting_plate", "rev_001", {"hole_diameter": 70}),            # > schema/cross-field limits (hole larger than the plate allows)
])
def test_unsafe_patches_rejected_before_anything_is_created(thin_plate, patch):
    with pytest.raises(ConfigError):
        validate_patch(patch, thin_plate.design("rev_001"))
    with pytest.raises(ConfigError):
        apply_patch(thin_plate, patch, "alice", CTX)
    assert thin_plate.revisions() == ["rev_001"]


def test_patch_file_is_data_only(tmp_path):
    bad = tmp_path / "p.yaml"
    bad.write_text("template: mounting_plate\nbase_rev: rev_001\nset: {thickness: 1}\nrun: os.system('x')\n")
    with pytest.raises(ConfigError):
        load_patch(bad)
    bad.write_text("template: mounting_plate\nbase_rev: rev_001\nset: !!python/object/apply:os.system ['echo hi']\n")
    with pytest.raises(ConfigError):
        load_patch(bad)
    ok = tmp_path / "ok.yaml"
    ok.write_text("template: mounting_plate\nbase_rev: rev_001\nset: {thickness: 1.0}\n")
    assert load_patch(ok).set == {"thickness": 1.0}


def test_no_patch_when_cause_is_not_a_template_parameter():
    f = [Finding("wall.thin_region", "WallThickness", "FAIL", "thin 0.3 mm", Method.MEASURED, part_id="base", location={"centroid": [1, 2, 3]})]
    s = suggest(f, "electronic_enclosure", {"enclosure": {"wall_thickness_mm": 2.0, "bottom_thickness_mm": 2.0, "lid_thickness_mm": 2.0}}, CTX)
    assert len(s) == 1 and s[0].patch is None and s[0].requires_user_review and s[0].confidence < 0.5


def test_advisory_only_suggestions_for_print_issues():
    fs = [Finding("print.build_volume", "Printability", "FAIL", "too big", Method.EXACT, part_id="p"),
          Finding("print.unsupported_island", "Printability", "FAIL", "island", Method.HEURISTIC, part_id="p"),
          Finding("print.slender", "Printability", "WARNING", "tall", Method.HEURISTIC, part_id="p"),
          Finding("print.first_layer", "Printability", "WARNING", "small", Method.MEASURED, part_id="p"),
          Finding("x.pass", "Geometry", "PASS", "fine", Method.EXACT, part_id="p")]
    s = suggest(fs, None, None, CTX)
    assert {x.kind for x in s} == {"split_or_reorient", "reduce_overhang", "reduce_slenderness", "increase_base_area"}
    assert all(x.patch is None and x.requires_user_review for x in s)


def test_clearance_deficit_traced_to_enclosure_parameter():
    f = Finding("asm.pair.lid.base", "Assembly", "FAIL", "clearance 0.1 < 0.3", Method.EXACT, part_id="lid", actual_value=0.1,
                evidence={"rule": {"required_clearance_mm": 0.3}})
    p = {"enclosure": {"assembly_clearance_mm": 0.1}}
    s = suggest([f], "electronic_enclosure", p, CTX)
    assert s[0].patch == {"enclosure.assembly_clearance_mm": pytest.approx(0.2)} and s[0].kind == "increase_clearance"
