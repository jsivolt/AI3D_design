"""Phase B7: material/tolerance database. All measurement data in these tests is SYNTHETIC test data, not printer measurements."""
import csv
import json
from datetime import date

import pytest
from pydantic import ValidationError

from ai_cad.cli import main
from ai_cad.errors import MaterialError
from ai_cad.materials import (CLEARANCES_MM, CSV_FIELDS, DataStatus, MaterialProfile, MaterialStore, analyse, apply_measurements,
                              default_profiles, import_measurements, record_template_rows, write_record_template)


def test_default_profiles_cover_materials_and_are_not_calibrated():
    ps = default_profiles()
    assert sorted(p.material for p in ps) == ["ABS", "ASA", "PA", "PETG", "PLA", "TPU"]
    for p in ps:
        assert p.status is DataStatus.ASSUMED and p.awaiting_calibration and not p.is_calibrated
        assert p.measured == {} and p.calibration_date is None
        assert p.tolerance.xy_deviation is None and p.tolerance.z_deviation is None  # no invented measurements
        assert p.tolerance.press_fit_gap <= p.tolerance.sliding_fit_gap
        assert "NOT" in p.source.upper() or "ASSUMED" in p.source


def test_status_enum_and_validation_rules():
    assert [s.value for s in DataStatus] == ["ASSUMED", "VENDOR_RECOMMENDED", "MEASURED", "VERIFIED"]
    with pytest.raises(ValidationError):
        MaterialProfile(material="PLA", status=DataStatus.MEASURED)  # no date / measurements
    with pytest.raises(ValidationError):
        MaterialProfile(material="PLA", nozzle_diameter_mm=-1)
    with pytest.raises(ValidationError):
        MaterialProfile(material="PLA", tolerance={"sliding_fit_gap": 0.1, "press_fit_gap": 0.3})
    with pytest.raises(ValidationError):
        MaterialProfile(material="PLA", bogus=1)


def test_store_versions_never_overwrite(tmp_path):
    st = MaterialStore(tmp_path)
    added = st.init_defaults()
    assert len(added) == 6 and st.init_defaults() == []
    key = added[0]
    p = st.load(key)
    st.save(p.model_copy(update={"notes": "edited"}), "note")
    assert st.versions(key) == [1, 2]
    assert st.load(key, 1).notes != "edited" and st.load(key).notes == "edited"
    assert [h["version"] for h in st.history(key)] == [1, 2]
    with pytest.raises(MaterialError):
        st.load(key, 9)
    with pytest.raises(MaterialError):
        st.load("nothing")
    with pytest.raises(MaterialError):
        st.save(MaterialProfile(material="../evil", brand="x/y"))


def test_record_template_is_blank(tmp_path):
    rows = record_template_rows()
    assert len(rows) == 5 * len(CLEARANCES_MM)
    assert all(r["measured_mm"] == "" for r in rows)
    p = write_record_template(tmp_path / "t.csv")
    rep = import_measurements(p)
    assert rep.accepted == [] and rep.skipped_blank == len(rows) and rep.ok  # blank template: nothing invented


def _synthetic_csv(path, bad=False):
    with open(path, "w", newline="") as f:
        w = csv.DictWriter(f, CSV_FIELDS)
        w.writeheader()
        for i, c in enumerate((0.2, 0.3, 0.4)):
            w.writerow({"sample_id": f"S{i}", "test_type": "cylinder_hole", "nominal_mm": "10", "design_clearance_mm": str(c),
                        "measured_mm": str(10 + c - 0.1), "fit_result": ["press", "sliding", "loose"][i], "material_key": "pla_synthetic",
                        "measured_by": "SYNTHETIC", "measured_date": "2026-01-01"})
        if bad:
            w.writerow({"sample_id": "B1", "test_type": "bogus", "design_clearance_mm": "0.2", "measured_mm": "5", "material_key": "x"})
            w.writerow({"sample_id": "B2", "test_type": "slot_gap", "design_clearance_mm": "0.2", "measured_mm": "-3", "material_key": "x"})


def test_import_validates_and_rejects_bad_rows(tmp_path):
    _synthetic_csv(tmp_path / "m.csv", bad=True)
    rep = import_measurements(tmp_path / "m.csv")
    assert len(rep.accepted) == 3 and len(rep.rejected) == 2 and not rep.ok
    with pytest.raises(MaterialError):
        import_measurements(tmp_path / "m.txt")
    with pytest.raises(MaterialError):
        import_measurements(tmp_path / "absent.csv")


def test_json_import_and_stats(tmp_path):
    _synthetic_csv(tmp_path / "m.csv")
    rows = list(csv.DictReader(open(tmp_path / "m.csv")))
    (tmp_path / "m.json").write_text(json.dumps({"measurements": rows}))
    rep = import_measurements(tmp_path / "m.json")
    assert len(rep.accepted) == 3
    st = analyse(rep.accepted)
    assert st["cylinder_hole"]["0.20"]["mean_dev_mm"] == pytest.approx(0.1)
    assert st["cylinder_hole"]["0.20"]["stdev_mm"] is None  # n=1


def test_apply_measurements_creates_new_measured_version(tmp_path):
    st = MaterialStore(tmp_path)
    key = st.init_defaults()[0]
    with pytest.raises(MaterialError):
        apply_measurements(st, key, [])
    _synthetic_csv(tmp_path / "m.csv")
    ms = import_measurements(tmp_path / "m.csv").accepted
    new = apply_measurements(st, key, ms, by="SYNTHETIC", today=date(2026, 1, 1))
    assert new.status is DataStatus.MEASURED and new.version == 2 and new.is_calibrated
    assert new.tolerance.press_fit_gap == 0.2 and new.tolerance.sliding_fit_gap == 0.3
    assert st.load(key, 1).status is DataStatus.ASSUMED  # old version intact


def test_cli_materials(tmp_path, capsys):
    root = str(tmp_path / "db")
    assert main(["materials", "--root", root, "init"]) == 0
    assert main(["materials", "--root", root, "list"]) == 0
    assert "ASSUMED" in capsys.readouterr().out
    t = tmp_path / "t.csv"
    assert main(["materials", "template", "--output", str(t)]) == 0
    assert main(["materials", "import", str(t)]) == 0
    _synthetic_csv(tmp_path / "bad.csv", bad=True)
    assert main(["materials", "import", str(tmp_path / "bad.csv")]) == 2
