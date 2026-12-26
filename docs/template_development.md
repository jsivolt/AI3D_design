# Template development

A template turns a validated parameter set into parts (and optionally an assembly). Built-ins live in `src/ai_cad/templates/builtin.py`; the registry and `generate_design` are in `templates/base.py`.
All default values are **sample dimensions**, never the dimensions of a real device.

## Using templates
```bash
python -m ai_cad templates list
python -m ai_cad templates describe mounting_plate     # table of parameters: type, default, unit, min, max, description
python -m ai_cad templates schema mounting_plate       # JSON Schema (draft 2020-12) of the whole config file
python -m ai_cad generate --config configs/mounting_plate.yaml --output outputs/mp
```
Config file (YAML or JSON, same structure):
```yaml
schema_version: 1
template: mounting_plate
units: mm
parameters:
  width: 80
  length: 100
  thickness: 4
```
Rules: `schema_version` must equal 1, `units` must be `mm`, unknown parameters are errors (`extra="forbid"`), and cross-parameter constraints are model validators.
Overrides: Python `generate_design(cfg, out, overrides={"thickness": 6})`, CLI `--set thickness=6` (dotted keys for nested models, e.g. `enclosure.width_mm=64`).
Errors surface as `ConfigError` (CLI exit 2) with the offending field names.

The legacy Phase A config (`configs/enclosure.yaml`, no `template:` key) still works through `generate`; `configs/templates/electronic_enclosure.yaml` is the same enclosure in the new format.

## Adding a template
```python
from ai_cad.geometry import box
from ai_cad.core import Part
from ai_cad.schemas.params import P, ParamModel
from ai_cad.templates import register
from ai_cad.templates.base import Template, TemplateOutput

class BlockParams(ParamModel):
    width: float = P(20, "Block size along X", ge=1, le=200)
    height: float = P(10, "Block height", ge=1, le=200)

@register
class Block(Template):
    name = "block"
    title = "Block"
    description = "Plain block."
    params_model = BlockParams

    def build(self, p: BlockParams) -> TemplateOutput:
        part = Part("block", box(p.width, p.width, p.height))
        return TemplateOutput({"block": part})
```
Checklist for a new template: (1) `P(default, description, unit=, ge/le/gt/lt)` for every field; (2) `@model_validator(mode="after")` for relations between parameters (edge distances, minimum walls);
(3) `build` returns `TemplateOutput` (parts, optional `Assembly`, notes, `allowed_overlaps` for intentional press fits); (4) put the print orientation into `Part.print_geometry` rather than moving the part;
(5) add `configs/<name>.yaml` and a test that generates it, checks volume/bbox and an invalid parameter set; (6) mark mock or assumed items (`metadata={"kind": "mock"}`).
Export is shared: every part becomes `<name>.step` and `<name>.stl` (print pose), the assembly becomes `assembly.step`, and `design_resolved.json` records the final parameters.
Validation uses the Phase A engine with the effective P1S build volume passed through `build_volume=`.

## Built-in templates
| Template | Parts |
|---|---|
| `electronic_enclosure` | base, lid, mock PCB (reuses the Phase A model) |
| `mounting_plate` | plate |
| `l_bracket` | bracket |
| `u_bracket` | bracket |
| `spacer` | spacer (round or hex) |
| `cable_clip` | clip |
| `adjustable_support` | base plate with slot + slider |
| `ventilation_panel` | panel |
| `pcb_holder` | tray with standoffs, mock PCB |

The authoritative parameter tables are produced by `templates describe <name>`; the generated copy is in [parameter_reference.md](parameter_reference.md#generated-template-parameter-tables).
