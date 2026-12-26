import json

import cadquery as cq
import pytest

from ai_cad.exporters.enclosure_export import generate_enclosure
from ai_cad.exporters.io import step_shape
from ai_cad.models.enclosure import build_base, build_lid, build_pcb_mock
from ai_cad.params import config_from_dict
from ai_cad.validation.brep import check_enclosure, intersection_volume, tight_bbox
from ai_cad.validation.result import Report


def dims(s):
    lo, hi = tight_bbox(s)
    return [h - l for l, h in zip(lo, hi)]


def test_files_exported(enc_dir):
    for n in ["base.step", "base.stl", "lid.step", "lid.stl", "pcb_mock.step", "assembly.step"]:
        assert (enc_dir / n).stat().st_size > 0


def test_dimensions_accurate(cfg):
    assert dims(build_base(cfg).val()) == pytest.approx([60, 80, 28], abs=1e-6)
    assert dims(build_lid(cfg).val()) == pytest.approx([60, 80, 5], abs=1e-6)    # 2 mm plate + 3 mm lip
    assert dims(build_pcb_mock(cfg).val()) == pytest.approx([50, 70, 1.6], abs=1e-6)


def test_step_roundtrip_preserves_geometry(enc_dir, cfg):
    for name in ("base", "lid", "pcb_mock"):
        s = step_shape(enc_dir / f"{name}.step")
        assert s.isValid() and len(s.Solids()) == 1
    assert step_shape(enc_dir / "base.step").Volume() == pytest.approx(build_base(cfg).val().Volume(), rel=1e-6)
    assert len(step_shape(enc_dir / "assembly.step").Solids()) == 3


def test_no_interference_and_clearances(cfg):
    base, lid, pcb = (f(cfg).val() for f in (build_base, build_lid, build_pcb_mock))
    assert intersection_volume(base, lid) < 1e-6
    assert intersection_volume(base, pcb) < 1e-6
    rep = Report("t")
    check_enclosure(rep, cfg, base, lid, pcb)
    bad = [c for c in rep.checks if c.status == "FAIL"]
    assert not bad, [(c.id, c.message) for c in bad]
    assert any(c.id == "usb_opening_vs_real_connector" and c.status == "REVIEW" for c in rep.checks)


def test_parameter_change_regenerates(cfg, tmp_path):
    d = cfg.model_dump()
    d["enclosure"]["width_mm"] = 70
    d["enclosure"]["height_mm"] = 36
    d["enclosure"]["assembly_clearance_mm"] = 0.5
    c2 = config_from_dict(d)
    generate_enclosure(c2, tmp_path)
    base = step_shape(tmp_path / "base.step")
    assert dims(base) == pytest.approx([70, 80, 34], abs=1e-6)
    assert json.loads((tmp_path / "enclosure_params.json").read_text())["enclosure"]["assembly_clearance_mm"] == 0.5
    rep = Report("t")
    check_enclosure(rep, c2, build_base(c2).val(), build_lid(c2).val(), build_pcb_mock(c2).val())
    gap = next(c for c in rep.checks if c.id == "lid_lip_clearance")
    assert gap.value == pytest.approx(0.5, abs=0.01)


def test_features_can_be_disabled(cfg):
    d = cfg.model_dump()
    d["features"].update(usb_opening=False, ventilation=False, screw_mount=False)
    c2 = config_from_dict(d)
    full = build_base(cfg).val().Volume()
    assert build_base(c2).val().Volume() != pytest.approx(full)
    assert len(build_lid(c2).val().Faces()) < len(build_lid(cfg).val().Faces())


def test_interference_detected_when_part_moved(cfg):
    base, lid, pcb = (f(cfg).val() for f in (build_base, build_lid, build_pcb_mock))
    rep = Report("t")
    check_enclosure(rep, cfg, base, lid, pcb.translate(cq.Vector(0, 0, -1.0)))   # PCB pushed into standoffs
    assert any(c.id == "interference_base_pcb" and c.status == "FAIL" for c in rep.checks)
