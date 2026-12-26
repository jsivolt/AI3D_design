# Validation architecture (Phase C)

All checks produce `Finding` objects (`ai_cad.validation.findings`) that are collected by `ValidationEngine` into a `UnifiedReport` (schema `ai_cad.validation/2`).

## Finding fields
`rule_id, category, status, severity, message, part_id, location, expected_value, actual_value, unit, method, confidence, evidence, suggested_fix`

* **Status**: PASS, WARNING, FAIL, REVIEW, SKIPPED.
* **Category**: Geometry, Mesh, Dimension, Wall Thickness, Assembly, Printability, Slicer, Material, Manual Review.
* **Method**: `EXACT` (B-rep / exact predicate), `MEASURED` (sampled measurement), `SLICER_DERIVED` (slicer output), `HEURISTIC` (confidence capped at 0.7), `MANUAL`.
* A `MANUAL` finding can never be PASS; items that cannot be decided automatically are REVIEW.

## Modes
| Mode | Content |
|---|---|
| `quick` | B-rep + mesh integrity, build volume, coarse wall sampling, material/context findings; layer printability is SKIPPED |
| `full` | quick + advanced wall thickness (C2) + layer-based printability (C4) |

## Printer profile
`ValidationContext.from_printerbot()` takes the *effective* build volume (X 256, Y 256, Z 250 and the plate exclusion rectangle) from the real slicer profile, read-only from `~/printerbot`. `ValidationContext.nominal_context()` (and the legacy API without a profile) is explicitly marked `nominal` in every report. The values come from the current slicing profile only; other P1S configurations can differ.

## Modules (`src/ai_cad/validation/`)
`findings`, `context`, `policy`, `engine`, `report`, `thickness` (C2), `assembly` (C3), `fdm` (C4), `orientation` (C5), `toolpath` (C6), `material_rules` / `material_validation` (C7). Phase A/B modules (`brep`, mesh/print checks) are reused through the engine rather than duplicated.

## CLI
`python -m ai_cad engine --input outputs/ --mode full [--profile printerbot|nominal] [--material PLA]` writes `engineering_validation.json/.md`. Exit code 4 on any FAIL.
