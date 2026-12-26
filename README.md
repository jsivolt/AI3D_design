# ai-cad

Python Code-CAD toolkit and SDK for AI-driven parametric 3D design (Phase A foundation + Phase B SDK).
Code first, parameter driven, validation first, reproducible, local only.

- CAD kernel: CadQuery 2.7 (OpenCASCADE via `cadquery-ocp`), fully headless
- Mesh analysis: trimesh; config: pydantic + YAML; tests: pytest
- Slicer check: Bambu Studio CLI (offline slicing only - **nothing is ever sent to a printer**)

> All example dimensions are generic sample values for software validation. They are **not** the dimensions of any real hardware. The 0.4 mm nozzle / P1S build volume are initial assumptions, not a confirmed printer configuration.

## Quick start

```bash
uv venv --python 3.10 .venv
uv pip install --python .venv/bin/python -e '.[dev]'     # or: uv pip install -r requirements.lock.txt && pip install -e .
.venv/bin/python -m ai_cad generate --config configs/enclosure.yaml        # -> outputs/
.venv/bin/python -m ai_cad validate --input outputs/                       # -> outputs/validation.{json,md}
.venv/bin/python -m ai_cad calibration                                     # -> outputs/calibration/
.venv/bin/python -m ai_cad info --input outputs/base.step
.venv/bin/python -m pytest
```

CLI exit codes: `0` ok, `1` unexpected, `2` config error, `3` geometry/file error, `4` validation reported FAIL, `5` slicer error, `6` project error.
Useful options: `generate --set enclosure.width_mm=70`, `generate --validate`, `--build-volume X Y Z`, global `-v`, `--log-file`.

## Phase B: SDK, templates, projects

```bash
.venv/bin/python -m ai_cad templates list                                  # 9 parametric templates
.venv/bin/python -m ai_cad templates describe mounting_plate               # parameters, units, limits
.venv/bin/python -m ai_cad templates schema mounting_plate                 # JSON Schema
.venv/bin/python -m ai_cad generate --config configs/mounting_plate.yaml   # STEP/STL + validation
.venv/bin/python -m ai_cad slice --input outputs/base.stl --output outputs/slicer/base   # offline Bambu Studio slice
.venv/bin/python -m ai_cad project create example_enclosure                # revisioned design project
.venv/bin/python -m ai_cad project revise example_enclosure --set enclosure.width_mm=64
.venv/bin/python -m ai_cad project diff example_enclosure --from rev_001 --to rev_002
.venv/bin/python -m ai_cad materials --root data/materials init            # ASSUMED test profiles + tolerance record template
.venv/bin/python examples/sdk_quickstart.py                                # Python SDK tour
```
Python: `from ai_cad.geometry import box, rounded_box, ...`, `from ai_cad.features import ThroughHole, ...`, `from ai_cad.assembly import Assembly`,
`from ai_cad.templates import generate_design`, `from ai_cad.slicer import BambuSlicer`, `from ai_cad.projects import ProjectStore`.
Hardware dimensions are nominal/unverified placeholders and the material profiles are `ASSUMED` (no calibration data yet). The slicer SDK never contacts a printer.

## Phase C: engineering validation and printability

```bash
.venv/bin/python -m ai_cad engine --input outputs/ --mode full              # unified validation (quick|full) -> engineering_validation.json/.md
.venv/bin/python -m ai_cad thickness --input outputs/base.stl --png t.png   # wall-thickness map
.venv/bin/python -m ai_cad printability --input outputs/base.stl            # layer-based FDM analysis (heuristic)
.venv/bin/python -m ai_cad orient --input outputs/base.stl --slice-top 3    # orientation ranking (+ real offline slices)
.venv/bin/python -m ai_cad toolpath --gcode f.gcode --mesh m.stl            # slicer feedback
.venv/bin/python -m ai_cad review example_enclosure status --rev rev_001    # manufacturing readiness
.venv/bin/python -m ai_cad suggest example_enclosure --rev rev_001          # correction suggestions (no changes)
.venv/bin/python -m ai_cad queue submit pipeline --params '{"config": "configs/spacer.yaml"}' && .venv/bin/python -m ai_cad queue run
```
The effective P1S build volume comes from the real slicing profile (256x256x250 mm plus plate exclusion zone); without a profile the nominal profile is used and flagged. All printability results are CAD predictions (HEURISTIC); physical calibration is PENDING and no printer is ever contacted.

## Layout

```
src/ai_cad/{params,errors,cli}.py   parameter models, errors, CLI
src/ai_cad/models/                  primitives, enclosure, calibration geometry
src/ai_cad/exporters/               STEP/STL I/O, enclosure + calibration export
src/ai_cad/validation/              B-rep, mesh, printability checks, runner/report
src/ai_cad/{core,geometry,features,assembly,hardware,templates,schemas,slicer,materials,projects}/   Phase B SDK
src/ai_cad/{worker,readiness,correction}/   Phase C queue/resource guard, review workflow, correction patches
src/ai_cad/cli_c.py                 Phase C CLI commands
src/ai_cad/utils/                   headless preview renderer, memory helper
configs/*.yaml                      sample parameters (enclosure.yaml = legacy Phase A; others = template configs)
examples/sdk_quickstart.py          SDK example
projects/example_enclosure/         example revisioned project (mock PCB, software test only)
data/materials/                     ASSUMED material profiles + blank tolerance record template
scripts/                            A3 validation, previews, slicer runner, 3x test runners, b_examples.py, b9_benchmark.py
tests/  reports/  docs/  outputs/   tests, phase reports, docs, generated models
```

## Documentation

[installation](docs/installation.md) - [architecture](docs/architecture.md) - [parameter reference](docs/parameter_reference.md) - [modeling guide](docs/modeling_guide.md) - [troubleshooting](docs/troubleshooting.md) - [Phase A summary](reports/phase_a_summary.md)

Phase B: [SDK architecture](docs/sdk_architecture.md) - [SDK reference](docs/python_sdk_reference.md) - [geometry & features](docs/geometry_feature_library.md) - [template development](docs/template_development.md) - [assembly](docs/assembly_guide.md) - [hardware library](docs/hardware_library.md) - [slicer SDK](docs/slicer_sdk.md) - [material profiles](docs/material_profiles.md) - [projects & revisions](docs/project_revision_guide.md) - [benchmark](docs/benchmark.md) - [Phase B summary](reports/phase_b_summary.md)

Phase C: [validation architecture](docs/validation_architecture.md) - [wall thickness](docs/wall_thickness_analysis.md) - [assembly clearance](docs/assembly_clearance.md) - [printability](docs/printability_analysis.md) - [orientation](docs/orientation_optimizer.md) - [slicer feedback](docs/slicer_feedback.md) - [material validation](docs/material_validation.md) - [manufacturing readiness](docs/manufacturing_readiness.md) - [design correction](docs/design_correction.md) - [worker management](docs/worker_management.md) - [benchmark](docs/phase_c_benchmark.md) - [Phase C summary](reports/phase_c_summary.md)

## Validation status vocabulary

`PASS`, `WARNING`, `FAIL`, `REVIEW` (cannot be decided automatically - human required), `SKIPPED`. Each check is labelled `exact`, `measured`, `heuristic` or `manual`; heuristic/undecidable items never silently pass.
