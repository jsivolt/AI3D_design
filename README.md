# ai-cad

Python Code-CAD toolkit for AI-driven parametric 3D design (Phase A foundation).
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

CLI exit codes: `0` ok, `2` config error, `3` geometry/file error, `4` validation reported FAIL, `1` unexpected error.
Useful options: `generate --set enclosure.width_mm=70`, `generate --validate`, `--build-volume X Y Z`, global `-v`, `--log-file`.

## Layout

```
src/ai_cad/{params,errors,cli}.py   parameter models, errors, CLI
src/ai_cad/models/                  primitives, enclosure, calibration geometry
src/ai_cad/exporters/               STEP/STL I/O, enclosure + calibration export
src/ai_cad/validation/              B-rep, mesh, printability checks, runner/report
configs/enclosure.yaml              sample parameters
scripts/                            A3 validation, previews, slicer runner, 3x test runner
tests/  reports/  docs/  outputs/   tests, phase reports, docs, generated models
```

## Documentation

[installation](docs/installation.md) - [architecture](docs/architecture.md) - [parameter reference](docs/parameter_reference.md) - [modeling guide](docs/modeling_guide.md) - [troubleshooting](docs/troubleshooting.md) - [Phase A summary](reports/phase_a_summary.md)

## Validation status vocabulary

`PASS`, `WARNING`, `FAIL`, `REVIEW` (cannot be decided automatically - human required), `SKIPPED`. Each check is labelled `exact`, `measured`, `heuristic` or `manual`; heuristic/undecidable items never silently pass.
