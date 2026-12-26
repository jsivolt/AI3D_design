# Phase B3 – Parameter schema & design templates

Code: `src/ai_cad/schemas/params.py`, `src/ai_cad/templates/{base,builtin}.py`; docs `docs/template_development.md`, `docs/parameter_reference.md` (generated tables). Tests: `tests/test_b3_templates.py` (32 collected).

## Parameter system
- Pydantic v2 models (`ParamModel`, `extra="forbid"`, re-validation on assignment). `P(default, description, unit="mm", ge/le/gt/lt)` attaches type limits, description and unit (`x-unit` in JSON Schema).
- Cross-parameter constraints are `model_validator`s (e.g. hole-to-edge material, leg length vs hole, vent web ≥ 0.4 mm); all errors name the field and the reason.
- Config files: YAML or JSON with `schema_version: 1`, `template`, `units: mm`, `parameters`. A wrong version, unit or unknown key is a `ConfigError` (exit 2). Python API: `generate_design(dict_or_path, out_dir, overrides=…)`; CLI overrides: `--set key=value`.
- `templates schema <name>` exports a JSON Schema (draft 2020-12) for the entire config file.
- Registry: `@register`, `get_template`, `list_templates`. `Template.default_config()` gives the example configuration of each template; the shipped copies are `configs/*.yaml` and `configs/templates/electronic_enclosure.yaml`.

## Templates (9)
| Template | Parts | Notes |
|---|---|---|
| `electronic_enclosure` | base, lid, mock PCB | **reuses the Phase A model** (`models/enclosure.py`, `exporters/enclosure_export.py`); legacy config still works |
| `mounting_plate` | plate | the example from the task (80×100×4, M3-nominal holes 60×80) |
| `l_bracket` | bracket | optional fillet and gusset |
| `u_bracket` | bracket | base hole + optional cross hole |
| `spacer` | spacer | round or hex |
| `cable_clip` | clip | opening narrower than cable (snap) |
| `adjustable_support` | base plate + slider (2-part assembly) | slider position along slot is a parameter |
| `ventilation_panel` | panel | slot grid + corner holes |
| `pcb_holder` | tray + mock PCB | four standoffs, optional edge guides |

Each template provides parameter definitions, a default configuration, a generator, geometry validation through the Phase A engine (+ assembly checks for multi-part templates), STEP/STL export, tests and a generated parameter table. All default dimensions are sample values, not dimensions of real hardware; mock parts carry `metadata.kind = "mock"`.

## Measured results (`reports/data/b9_w1_trim_jobs.csv`, 11–12 runs per template, medians, single worker, validate against 256×256×250)
| Template | build s | export s | validate s | overall validation |
|---|---|---|---|---|
| electronic_enclosure | 0.558 | 0.859 | 1.836 | WARNING |
| mounting_plate | 0.067 | 0.038 | 0.180 | REVIEW |
| l_bracket | 0.047 | 0.016 | 0.184 | WARNING |
| u_bracket | 0.041 | 0.018 | 0.241 | WARNING |
| spacer | 0.008 | 0.013 | 0.452 | REVIEW |
| cable_clip | 0.081 | 0.022 | 0.322 | WARNING |
| adjustable_support | 0.063 | 0.040 | 0.328 | REVIEW |
| ventilation_panel | 0.716 | 0.268 | 0.647 | REVIEW |
| pcb_holder | 0.224 | 0.099 | 0.402 | REVIEW |

No template reports FAIL. None reports an unqualified PASS either: the validation engine keeps heuristic items (overhang/support need, print orientation, thin-feature judgement) as WARNING/REVIEW by design (the Phase A rule "undecidable ≠ PASS").
REVIEW means at least one item needs a human; WARNING means a heuristic found something to look at (e.g. potential support). The exact (B-rep/mesh) checks pass.

## CLI
`python -m ai_cad templates list|describe <name>|schema <name>` and `python -m ai_cad generate --config configs/mounting_plate.yaml [--output DIR] [--set k=v] [--validate]` are implemented and covered by a CLI test (describe prints type/default/unit/min/max/description; schema is valid JSON; generate writes STEP/STL/design_resolved.json and returns 0; invalid config returns 2).

## Tests (`tests/test_b3_templates.py`, 32 collected incl. parametrisation, all pass)
Registry has exactly the nine templates; `describe`/JSON Schema per template; every template generates from its default config with ok=True, STEP + STL + `validation.json` and an overall status of PASS/WARNING/REVIEW;
mounting-plate volume/bbox follow the parameters; overrides change the model (thickness 4→6 raises the volume by more than 1.4×); invalid parameters are rejected (7 cases: width too small, negative thickness, holes outside the plate, unknown key, zero thickness, bore larger than the spacer, enclosure width 1 mm);
schema-version/unit checks; YAML and JSON configs give the same result; CLI (`templates list|describe|schema`, `generate --validate`, invalid override → exit 2, unknown template → non-zero); legacy Phase A enclosure config still generates.

## Limits
- Parameter limits (e.g. thickness ≥ 1.2 mm for the U-bracket) are software defaults for printability heuristics, not verified printer capabilities.
- Minimum feature rules assume a 0.4 mm nozzle preset that has not been confirmed as the actual printer configuration.
