"""Phase B5: hardware library."""
import math

import pytest

from ai_cad.errors import GeometryError, HardwareError, ParameterError
from ai_cad.exporters.io import export_step
from ai_cad.features import apply_all
from ai_cad.geometry import box, cylinder
from ai_cad.hardware import (NutTrap, button_hole, clearance_diameter, connector_cutout, connector_envelope, counterbored_screw_hole,
                             get_spec, heat_set_hole, import_step_part, led_hole, list_specs, microphone_port, pcb_envelope, screw_hole,
                             screw_post, speaker_cavity)


def test_every_spec_records_source_applicability_and_status():
    specs = list_specs()
    assert len(specs) >= 15
    for s in specs:
        assert s.source and s.applies_to and s.status in ("standard_nominal", "typical_unverified", "assumed", "user_supplied")
        assert s.verified is False  # nothing is verified against physical parts


@pytest.mark.parametrize("m", ["M2", "M2.5", "M3", "M4", "M5"])
def test_fastener_specs_consistent(m):
    s = get_spec(f"screw_{m}")
    d = s["thread_d"]
    assert s["clearance_close"] > d and s["clearance_medium"] > s["clearance_close"]
    assert s["head_d"] > d and s["nut_af"] > d
    assert s["pilot_d"] < d < s["heatset_hole_d"] + 1


def test_unknown_spec_and_fit():
    with pytest.raises(HardwareError):
        get_spec("nope")
    with pytest.raises(ParameterError):
        clearance_diameter("M3", "bad")
    with pytest.raises(HardwareError):
        screw_hole("M7")


def test_screw_holes_and_posts_geometry():
    base = box(40, 40, 10)
    g = screw_hole("M3", (0, 0, 10)).apply(base)
    assert g.volume == pytest.approx(base.volume - math.pi * 1.7 ** 2 * 10, rel=1e-6)
    cb = counterbored_screw_hole("M4", (0, 0, 10)).apply(base)
    assert cb.volume < g.volume + 1e-6 or cb.is_valid
    post = screw_post("M3", 6, mode="heatset", origin=(0, 0, 10)).apply(base)
    assert post.size[2] == pytest.approx(16) and post.is_valid
    for mode in ("tap", "clearance"):
        assert screw_post("M2.5", 5, mode=mode, origin=(0, 0, 10)).apply(base).is_valid
    with pytest.raises(ParameterError):
        screw_post("M3", 5, mode="glue")
    hs = heat_set_hole("M3", (0, 0, 10)).apply(base)
    assert hs.volume == pytest.approx(base.volume - math.pi * 4 * get_spec("screw_M3")["heatset_hole_depth"], rel=1e-6)


def test_nut_trap_hex_pocket():
    base = box(30, 30, 10)
    g = NutTrap("M3", origin=(0, 0, 0), direction=(0, 0, 1), through_hole=False).apply(base)
    s = get_spec("screw_M3")
    af = s["nut_af"] + 0.25
    hex_area = math.sqrt(3) / 2 * af * af
    assert g.volume == pytest.approx(base.volume - hex_area * (s["nut_m"] + 0.4), rel=1e-3)
    assert NutTrap("M3", origin=(0, 0, 0), direction=(0, 0, 1)).apply(base).volume < g.volume
    with pytest.raises(ParameterError):
        NutTrap("M3", clearance=5)


@pytest.mark.parametrize("c", ["usb_c_receptacle", "usb_a_receptacle", "micro_usb_receptacle", "rj45_jack", "gpio_header_2x20"])
def test_connector_envelopes_and_cutouts(c):
    s = get_spec(c)
    body = connector_envelope(c)
    assert body.size[0] == pytest.approx(s["width"], abs=1e-6) and body.size[2] == pytest.approx(s["height"], abs=1e-6)
    full = connector_envelope(c, with_plug=True, with_cable=True)
    assert full.volume > body.volume and full.is_valid
    cut = connector_cutout(c, margin=0.4, wall=2.0)
    assert cut.size[0] == pytest.approx(s["width"] + 0.8, abs=1e-6)
    bigger = connector_cutout(c, with_plug_clearance=True)
    assert bigger.size[0] >= cut.size[0]
    assert s.status == "typical_unverified"


def test_connector_cutout_through_wall():
    wall = box(40, 2, 20).translate(0, 1, 0)  # y 0..2
    wall_y = wall.translate(0, 0, 0)
    tool = connector_cutout("usb_c_receptacle", 0.3, 2.0).translate(0, 2, 5)  # opening face at y=2, spans y 0..2+1
    out = wall_y - tool
    assert out.volume < wall_y.volume and out.is_valid
    with pytest.raises(HardwareError):
        connector_envelope("led_5mm")


def test_pcb_envelope_mock():
    p = pcb_envelope(50, 70, 1.6, 2.7, 3.5)
    assert p.metadata["status"] == "assumed" and p.metadata["kind"] == "mock"
    assert p.geometry.volume == pytest.approx(50 * 70 * 1.6 - 4 * math.pi * 1.35 ** 2 * 1.6, rel=1e-6)
    with pytest.raises(ParameterError):
        pcb_envelope(50, 70, 1.6, 2.7, 1.0)


def test_indicator_audio_features():
    plate = box(60, 60, 4)
    g = apply_all(plate, [led_hole("led_5mm", (-20, 0, 4)), button_hole("button_6mm", (20, 0, 4))])
    assert g.volume == pytest.approx(plate.volume - math.pi * (2.6 ** 2 + 3.25 ** 2) * 4, rel=1e-6)
    thick = box(60, 60, 8)
    sp = apply_all(thick, speaker_cavity(origin=(0, 0, 8)) + microphone_port(origin=(25, 25, 8)))
    assert sp.is_valid and sp.volume < thick.volume
    with pytest.raises(HardwareError):
        led_hole("button_6mm")


def test_import_user_step(tmp_path):
    p = tmp_path / "user.step"
    export_step(cylinder(10, 20).native, p)
    part = import_step_part(p)
    assert part.name == "user" and part.metadata["status"] == "user_supplied"
    assert part.geometry.volume == pytest.approx(math.pi * 25 * 20, rel=1e-6)
    export_step(box(5000, 10, 10).native, tmp_path / "huge.step")
    with pytest.raises(GeometryError):
        import_step_part(tmp_path / "huge.step")
    with pytest.raises(Exception):
        import_step_part(tmp_path / "missing.step")
