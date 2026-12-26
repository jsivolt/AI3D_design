"""Phase C7: material-aware validation. No physical measurements exist, so nothing here may claim VERIFIED."""
import csv

import pytest

from ai_cad.errors import MaterialError
from ai_cad.materials.db import MaterialStore, Measurement, apply_measurements
from ai_cad.validation.context import ValidationContext
from ai_cad.validation.engine import ValidationEngine, context_findings
from ai_cad.validation.material_validation import (SUPPORTED, compare_materials, context_for_material, manufacturing_statement, material_findings,
                                                   prefilled_record_sheet, rule_table)


def test_all_six_materials_selectable_and_differ():
    cmp = compare_materials()
    assert set(cmp) == set(SUPPORTED)
    assert cmp["PLA"]["min_wall_mm"] != cmp["ABS"]["min_wall_mm"] or cmp["PLA"]["sliding_gap_mm"] != cmp["TPU"]["sliding_gap_mm"]
    assert all(v["weakest_status"] == "ASSUMED" for v in cmp.values())
    with pytest.raises(MaterialError):
        context_for_material("WOOD")


def test_uncalibrated_materials_never_allow_verified_conclusions():
    for m in SUPPORTED:
        ms = manufacturing_statement(context_for_material(m, None, False))
        assert ms["verified_conclusion_allowed"] is False and ms["physical_calibration"] == "PENDING" and "advisory" in ms["max_conclusion"]
    f = {x.rule_id: x for x in material_findings(context_for_material("PETG", None, False))}
    assert f["material.physical_calibration"].status == "REVIEW" and f["ctx.material_rules"].status == "WARNING"
    assert all(x.status != "PASS" for x in f.values())


def test_rule_table_carries_source_and_status():
    rows = rule_table(context_for_material("ASA", None, False))
    assert len(rows) == 12 and all(r["status"] and r["source"] for r in rows)


def test_material_rules_drive_wall_limit_in_engine(tmp_path):
    import cadquery as cq
    from ai_cad.exporters.io import export_step, export_stl
    w = cq.Workplane("XY").box(30, 30, 1.0)               # 1.0 mm plate
    export_step(w, tmp_path / "plate.step"); export_stl(w, tmp_path / "plate.stl")
    pla = ValidationEngine(context_for_material("PLA", None, False), mode="quick").validate_directory(tmp_path)
    abs_ = ValidationEngine(context_for_material("ABS", None, False), mode="quick").validate_directory(tmp_path)
    s = lambda r: r.get("wall.min")[0].status
    assert s(pla) == "PASS" and s(abs_) in ("WARNING", "FAIL")      # ABS rule (1.2 mm, ASSUMED) is stricter than PLA's
    assert abs_.get("wall.min")[0].evidence["rule_source"]["status"] == "ASSUMED"


def test_context_findings_include_calibration_pending():
    ids = {f.rule_id for f in context_findings(ValidationContext.nominal_context())}
    assert {"ctx.material_rules", "material.physical_calibration", "ctx.printer_profile"} <= ids


def test_prefilled_sheet_has_empty_measurement_columns(tmp_path):
    p = prefilled_record_sheet(tmp_path / "r.csv", "pla_test")
    rows = list(csv.DictReader(open(p)))
    assert len(rows) == 40 and all(r["material_key"] == "pla_test" and r["measured_mm"] == "" and r["fit_result"] == "" for r in rows)


def test_measured_profile_changes_status_but_stays_unverified(tmp_path):
    store = MaterialStore(tmp_path / "m")
    store.init_defaults()
    key = next(k for k in store.keys() if k.startswith("pla"))
    ms = [Measurement(sample_id="cyl_0.30", test_type="cylinder_hole", nominal_mm=10.0, design_clearance_mm=0.3, measured_mm=10.1, material_key=key,
                      measured_by="tester", measured_date="2025-01-02")]
    apply_measurements(store, key, ms, "tester")        # test-only data, written to a temp store
    c = context_for_material("PLA", store, False)
    st = c.rules.weakest_status().value
    assert st == "ASSUMED"                              # other fields still assumed -> weakest stays ASSUMED
    assert c.rules.get("xy_dev_mm").status.value == "MEASURED"
    assert manufacturing_statement(c)["verified_conclusion_allowed"] is False
