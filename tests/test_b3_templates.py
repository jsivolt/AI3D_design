"""Phase B3: parameter schema, template registry, all templates, CLI."""
import json
from pathlib import Path

import pytest
import yaml

from ai_cad.cli import main
from ai_cad.errors import ConfigError, ParameterError
from ai_cad.templates import generate_design, get_template, list_templates

ROOT = Path(__file__).resolve().parents[1]
NAMES = ["electronic_enclosure", "mounting_plate", "l_bracket", "u_bracket", "spacer", "cable_clip", "adjustable_support", "ventilation_panel",
         "pcb_holder"]


def test_registry_has_nine_templates():
    assert sorted(t.name for t in list_templates()) == sorted(NAMES)


@pytest.mark.parametrize("name", NAMES)
def test_template_describe_and_schema(name):
    t = get_template(name)
    d = t.describe()
    assert d["parameters"] and all(r["description"] for r in d["parameters"])
    sch = t.config_schema()
    json.dumps(sch)
    assert sch["properties"]["template"]["const"] == name
    cfg = t.default_config()
    assert cfg["schema_version"] == 1 and cfg["units"] == "mm"


@pytest.mark.parametrize("name", NAMES)
def test_template_generates_valid_models(name, tmp_path):
    res = generate_design(get_template(name).default_config(), tmp_path)
    assert res.ok, res.validation.overall if res.validation else "no validation"
    steps = list(tmp_path.glob("*.step"))
    assert steps and list(tmp_path.glob("*.stl"))
    assert (tmp_path / "validation.json").is_file()
    assert res.validation.overall in ("PASS", "WARNING", "REVIEW")


def test_mounting_plate_geometry_matches_parameters(tmp_path):
    cfg = get_template("mounting_plate").default_config()
    p = cfg["parameters"]
    res = generate_design(cfg, tmp_path)
    from ai_cad.exporters.io import step_shape
    from ai_cad.core import Geometry
    g = Geometry(step_shape(tmp_path / "mounting_plate.step"))
    assert g.size == pytest.approx((p["width"], p["length"], p["thickness"]), abs=1e-4)
    import math
    corner = (4 - math.pi) * p["corner_radius"] ** 2
    expect = (p["width"] * p["length"] - corner - 4 * math.pi * (p["hole_diameter"] / 2) ** 2) * p["thickness"]
    assert g.volume == pytest.approx(expect, rel=1e-4)


def test_parameter_override_changes_model(tmp_path):
    cfg = get_template("mounting_plate").default_config()
    a = generate_design(cfg, tmp_path / "a", validate=False)
    b = generate_design(cfg, tmp_path / "b", overrides={"thickness": 6}, validate=False)
    from ai_cad.exporters.io import step_shape
    assert step_shape(tmp_path / "b" / "mounting_plate.step").Volume() > step_shape(tmp_path / "a" / "mounting_plate.step").Volume() * 1.4


@pytest.mark.parametrize("name,over", [
    ("mounting_plate", {"width": 5}), ("mounting_plate", {"thickness": -1}), ("mounting_plate", {"hole_spacing_x": 200}),
    ("mounting_plate", {"nonsense": 1}), ("l_bracket", {"thickness": 0}), ("spacer", {"inner_diameter": 50}),
    ("electronic_enclosure", {"enclosure.width_mm": 1}),
])
def test_invalid_template_parameters_rejected(name, over, tmp_path):
    with pytest.raises(ConfigError):
        generate_design(get_template(name).default_config(), tmp_path, overrides=over)


def test_header_checks(tmp_path):
    cfg = get_template("spacer").default_config()
    for bad in ({**cfg, "schema_version": 99}, {**cfg, "units": "inch"}, {**cfg, "template": "no_such"}):
        with pytest.raises(ConfigError):
            generate_design(bad, tmp_path)


def test_json_and_yaml_configs_equivalent(tmp_path):
    cfg = get_template("spacer").default_config()
    (tmp_path / "c.json").write_text(json.dumps(cfg))
    (tmp_path / "c.yaml").write_text(yaml.safe_dump(cfg))
    a = generate_design(tmp_path / "c.json", tmp_path / "a", validate=False)
    b = generate_design(tmp_path / "c.yaml", tmp_path / "b", validate=False)
    assert a.params == b.params


def test_cli_templates_and_generate(tmp_path, capsys):
    assert main(["templates", "list"]) == 0
    assert "mounting_plate" in capsys.readouterr().out
    assert main(["templates", "describe", "mounting_plate"]) == 0
    capsys.readouterr()
    assert main(["templates", "schema", "l_bracket"]) == 0
    assert json.loads(capsys.readouterr().out)["properties"]["template"]["const"] == "l_bracket"
    assert main(["generate", "--config", str(ROOT / "configs/mounting_plate.yaml"), "--output", str(tmp_path), "--validate"]) == 0
    assert (tmp_path / "mounting_plate.step").is_file()
    assert main(["generate", "--config", str(ROOT / "configs/mounting_plate.yaml"), "--output", str(tmp_path / "x"), "--set", "width=5"]) == 2
    assert main(["templates", "describe", "nope"]) != 0


def test_legacy_enclosure_config_still_works(tmp_path):
    assert main(["generate", "--config", str(ROOT / "configs/enclosure.yaml"), "--output", str(tmp_path)]) == 0
    assert (tmp_path / "base.step").is_file()
