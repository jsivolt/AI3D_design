# Phase C summary – Advanced engineering validation & printability engine

## 1. Deployment environment
AI-05, Ubuntu 22.04.5, Intel N97 4C/4T, 15.7 GiB RAM, no GPU, Python 3.10.12 (uv `.venv`), Bambu Studio 02.08.02.61 (offline CLI), P1S profiles read from `~/printerbot/profiles/generated` (read-only). No printer was contacted; no service, swap or other process was touched.

## 2. Versions
cadquery 2.7.0, cadquery-ocp 7.8.1.1, trimesh 5.2.6, numpy 2.2.6, scipy 1.15.3, shapely 2.1.2, pydantic 2.14.4, pytest 9.2.0. psutil is not installed; `/proc` and `/sys` are read directly.

## 3. Implemented (all in `src/ai_cad/`, reusing Phase A/B code)
* C1 unified `Finding`/`UnifiedReport`/`ValidationEngine` (quick/full), 5 statuses, 5 methods, PrinterProfile-based build volume (256×256×250 + exclusion zone; legacy API flagged "nominal"). HEURISTIC/MANUAL findings can never be a confident PASS.
* C2 wall thickness: B-rep + normal + mesh ray + adaptive sampling + edge filter; locations/regions, P01/P05/P50, colour maps. Accuracy on 9 fixtures ≤ 0.0014 mm abs error.
* C3 assembly: exact interference, distances, radial/axial clearance, CLEARANCE/TOUCHING/INTERFERENCE/UNKNOWN, allowed contacts/intentional interference, tolerance nominal/worst/best, discrete linear-path check with stated step/limits.
* C4 FDM printability (layer-section analysis): overhang, bridge, islands, thin/narrow, contact area, first layer, slender, support risk.
* C5 orientation optimizer (6 axes + custom + optional angle search; real slice of top ≤3).
* C6 slicer feedback incl. G-code analysis (G90/91, M82/83, G92, start/end code excluded).
* C7 material-aware rules with data status (ASSUMED/VENDOR/MEASURED/VERIFIED); physical calibration PENDING.
* C8 manufacturing readiness + review workflow with stale-approval invalidation.
* C9 correction suggestions + safe confirmed parameter patches → new revision.
* C10 queue/worker (timeout, isolation, recycle, resource/temperature gating), cross-process project lock.
* CLI additions (`cli_c.py`), 10 new docs, README update.

## 4. Automated tests
310 tests (180 original + 130 new): 3 consecutive full runs, 310/310 passed each, 212.5 / 210.4 / 218.5 s. Logs: `reports/data/phase_c_test_run_N.log`.

## 5. Generated models
`outputs/phase_c/` (local, not synced): test fixtures, 9 template models (STEP/STL), orientation-transformed STLs, sliced 3MF/G-code for the 9 templates and L-bracket orientations. JSON reports: `reports/data/c12_*.json`.

## 6. Previews
Headless PNGs in `outputs/phase_c/previews/`: wall-thickness colour maps, printability risk maps, orientation comparison (local; Drive carries reports only per your instruction).

## 7. Performance
Quick P95 3.77 s, Full P95 9.72 s over 9 templates (targets 5 / 30 s met). Orientation analysis 1.3–10.4 s; offline slice 0.3–2.3 s. Stability: 500 jobs/10.9 min, 83/83 injected failures recovered, parent RSS plateau ~1.25 GiB, no fd/thread/temp leaks, swap-out 0. Peak CPU temp 90 °C.

## 8. Issues found
* Real design findings: Phase A enclosure has ~0.335 mm thin regions at boss clearances and sliver lid-lip regions (FAIL); cable_clip wedge tips 0.011 mm (FAIL). Reported, not hidden.
* Percentiles can hide defects (plate with hole: P05 3.0 mm, true min 0.5 mm) – local minima are always reported; B-rep stage alone missed it, the mesh stage caught it.
* CAD overhang prediction vs slicer disagree for the L-bracket (`slicer.bridge_markers` REVIEW, floating shell WARNING) – left for review.
* Bugs fixed during C: Phase A solid-count rule misapplied to templates; bridge span measured on the short side.
* In-process single-run RSS reaches 2.58 GiB across all templates (> 2 GiB target); mitigated by per-job subprocesses and recycle. Stability-run RSS grows 552→1247 MiB before plateau.
* Heat: 85–90 °C under load.
* Template wall limits (≥ 1.0 mm) mean global-thin-wall correction was demonstrated using a stricter assumed rule.
* "Success" nuance: 334/417 valid jobs were non-FAIL; 83 were cable_clip geometry FAILs (tool succeeded).

## 9. Not verified / BLOCKED
* All physical results: no real print, no measurements; material/tolerance data ASSUMED; hardware dimensions unverified; PHYSICALLY_VERIFIED unreachable; calibration PENDING.
* Slicer support/bridge flags are only compared qualitatively with CAD predictions; no printed-quality validation.
* C1 wrapper modules (`brep.py`, `mesh.py`, `dimensions.py`, `build_volume.py`, `printability.py`, `review.py`) were not created as separate files; existing modules are used directly (architecture said not to force restructuring).
* 2-worker mode not benchmarked; Drive sync carries reports only (binary models/previews excluded by allow-list and your instruction).

## 10. Phase D suggestions
Measure printed tolerance coupons and move material data to MEASURED; reduce sliver geometry in the enclosure lid/boss cuts; tune thin-region area thresholds with real prints; add STEP-import checks for real hardware; investigate RSS growth (OCC object retention); calibrate temperature thresholds; then consider the dashboard/MCP on top of the readiness API.
