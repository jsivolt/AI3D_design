# Phase B1 – SDK architecture

## Starting point (reviewed, nothing recreated)
- Git: HEAD `5c725b9` (Phase A), working tree clean at start. All Phase B work is additive and was committed on top; no history rewrite, no destructive git operation.
- Phase A code reused unchanged in behaviour: `params.py`, `models/`, `validation/`, `exporters/`, `cli.py` (extended), scripts `a7_slicer_run.sh`/`a7_slicer_parse.py`/`a7_previews.py`.
- **Baseline** (before any Phase B change): `pytest -q` → **42 passed in 1:22**, peak RSS 646 MB (`reports/data/phase_b_baseline_pytest.log`, `phase_b_baseline_time.log`). Host then: 15.7 GiB RAM, ~6.3 GiB available, other users' desktop/Codex processes using several GiB, no printer MCP process visible.

## Result
New packages under `src/ai_cad/` (Phase A modules `models/`, `validation/`, `exporters/` kept in place instead of moving them, so Phase A imports and tests keep working):

| Package | Contents | Report |
|---|---|---|
| `core` | `Geometry`, `Part`, `Frame`, `ExportResult`, `ValidationResult`, `SliceResult` | this |
| `geometry`, `features` | primitives, booleans, 16 engineering features | B2 |
| `schemas`, `templates` | Pydantic parameter system, registry, 9 templates | B3 |
| `assembly` | placements, frames, constraints, interference, BOM, exploded | B4 |
| `hardware` | spec registry + builders | B5 |
| `slicer` | `BambuSlicer`, profiles, effective build volume | B6 |
| `materials` | profiles, measurement import, statistics | B7 |
| `projects` | revisions, manifests, diff, rollback | B8 |
| `utils` | headless preview renderer, `release_memory` | B8/B9 |

The recommended directory list in the task contained `models/`, `validation/`, `exporters/` (kept as Phase A) and `utils/`; `hardware`, `materials`, `projects`, `slicer`, `assembly`, `templates`, `schemas`, `core`, `geometry`, `features` were added. No separate `project/` or `printers/` package exists: printer/process/filament profile objects live in `slicer/profiles.py`.

## Design decisions
- **Millimetres everywhere**; angles in degrees. Config files must say `units: mm` (anything else is rejected).
- **`Geometry` is a thin wrapper**, not a re-implementation: construction that requires at least one solid (one or more solids allowed; `solid_count` and `is_valid()` expose the state), property helpers (`volume`, `surface_area`, `center_of_mass`, tight `bbox`) and Boolean operators. `Geometry.native` returns the CadQuery Workplane; `OCP` types are not exposed in public signatures. CadQuery operations that are already convenient (selectors, `fillet`, `shell`) are passed through rather than duplicated.
- **Typed public interface**: dataclasses and Pydantic models with annotations on all public functions.
- **Unified exceptions** (`errors.py`): `AiCadError` → `ConfigError` (`ParameterError`, `TemplateError`, `HardwareError`, `MaterialError`), `GeometryError` (`AssemblyError`), `ValidationFailed`, `SlicerError(kind)`, `ProjectError`. CLI exit codes: 0 ok, 1 unexpected, 2 config, 3 geometry, 4 validation FAIL, 5 slicer, 6 project. Phase A codes (2/3/4/1) are unchanged.
- **Three coordinate systems** (part / assembly / print) are separate: the print pose is stored in `Part.print_geometry` and is never applied to assembly checks.
- **Backward compatibility**: `generate --config configs/enclosure.yaml` (no `template:` key) still takes the Phase A path; `validate`, `calibration`, `info` unchanged. One additive change to Phase A code: `description=` on `EnclosureConfig` fields so `templates describe` has text (no behavioural change; Phase A tests pass).
- **Safety**: no code path talks to a printer; `~/printerbot` is read only; subprocesses use argument lists without a shell.

## Verification
Phase A: 42/42 pass after all Phase B changes (`reports/data/phase_b_phaseA_regression.log`, 74.84 s, peak RSS 625 MiB). Full suite: 180 tests, 3 consecutive passes (see B9).
Public surface and signatures: `docs/sdk_architecture.md`, `docs/python_sdk_reference.md`.

## Known limits
- The Phase A packages `models/` and `exporters/` still contain enclosure-specific code; they are reused by the `electronic_enclosure` template instead of being rewritten.
- `Geometry` may hold several solids (compound); templates and validation state the expected solid count explicitly (`expected_solids`).
