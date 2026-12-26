import pytest

from ai_cad.errors import ConfigError
from ai_cad.params import config_from_dict, load_config


def test_default_config_loads(cfg):
    assert cfg.enclosure.width_mm == 60 and cfg.mounting.screw_type == "M3"
    assert cfg.base_height == 28 and cfg.pcb_z == 7


@pytest.mark.parametrize("patch", [
    {"enclosure": {"wall_thickness_mm": 0.2}},                      # below minimum
    {"enclosure": {"width_mm": -5}},                                # negative
    {"enclosure": {"width_mm": 54}},                                # PCB does not fit
    {"enclosure": {"corner_radius_mm": 50}},                        # radius too large
    {"mounting": {"screw_type": "M9"}},                             # unsupported screw
    {"mounting": {"standoff_height_mm": 30}},                       # PCB too high
    {"mounting": {"standoff_diameter_mm": 3}},                      # too thin for screw
    {"pcb": {"hole_inset_mm": 1}},                                  # standoff overhangs PCB
    {"features": {"vent_count": 0}},
    {"features": {"usb_width_mm": 100}},
    {"enclosure": {"unknown_key": 1}},                              # extra keys forbidden
])
def test_invalid_params_rejected(patch):
    with pytest.raises(ConfigError):
        config_from_dict(patch)


def test_missing_and_bad_yaml(tmp_path):
    with pytest.raises(ConfigError):
        load_config(tmp_path / "nope.yaml")
    bad = tmp_path / "bad.yaml"
    bad.write_text("enclosure: [unclosed", encoding="utf-8")
    with pytest.raises(ConfigError):
        load_config(bad)
