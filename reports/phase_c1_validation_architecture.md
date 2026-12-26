# Phase C1 – Unified validation architecture

Implemented in `src/ai_cad/validation/` (details: `docs/validation_architecture.md`).

* `findings.py`: `Finding` with all 14 required fields (`rule_id, category, status, severity, message, part_id, location, expected_value, actual_value, unit, method, confidence, evidence, suggested_fix`); statuses PASS/WARNING/FAIL/REVIEW/SKIPPED; methods EXACT/MEASURED/SLICER_DERIVED/HEURISTIC/MANUAL; nine categories. Invariants enforced in the constructor: MANUAL never PASS, HEURISTIC confidence ≤ 0.7.
* `engine.py`: `ValidationEngine(ctx, policy, mode="quick"|"full")`. Reuses the Phase A/B B-rep, mesh and legacy print checks (wrapped through `_legacy`), adds C2 thickness and C4 printability in full mode, the C3 enclosure assembly check and context/material findings.
* `context.py`: `ValidationContext` carries the PrinterProfile-derived `BuildVolume` (effective 256×256×250 mm + exclusion rectangle (0,0)–(18,28) taken from the real slicing profile through `~/printerbot`, read-only), nozzle/line width/layer height and the material `RuleSet`. `nominal_context()` (and the legacy API without profile) is stamped `nominal`.
* `policy.py` / `report.py`: severity policy; `UnifiedReport` (JSON `ai_cad.validation/2` + Markdown) with counts, timings and context.
* Legacy `printability.py` still hard-codes 256³ for old callers; the unified engine never uses it for the build-volume decision. The legacy runner now prints `profile_basis: NOMINAL`.

## Verification
`tests/test_c1_validation.py` (14), `tests/test_c_cli.py` (4), and the C11 integration tests (17): finding invariants, status aggregation, quick vs full modes, effective vs nominal volume (a 250×250 part is rejected by the exclusion zone; a 256×240 box FAILs `print.build_volume`), empty mesh → SKIPPED, round trip through JSON.

## Bug found and fixed during C11
The built-in expectation "`assembly` has 3 solids" belongs to the Phase A enclosure only; it was applied to template assemblies (2 solids) and produced false FAILs for `pcb_holder` and `adjustable_support`. It is now applied only when the Phase A `enclosure_params.json` is present (regression test added).

## Limits
Wrapper modules named in the proposal (`brep.py`, `mesh.py`, `build_volume.py`, …) were not duplicated: the existing modules are used directly (`brep.py`, `mesh.py`, `printability.py` already existed).
