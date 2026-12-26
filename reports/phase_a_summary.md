# Phase A – Summary

## 1. Deployed environment
AI-05: Ubuntu 22.04.5, Intel N97 (4 cores), 15 GiB RAM, 278 GB free, no NVIDIA GPU, no display (headless). Python 3.10.12 venv via uv 0.11.27 at `/home/sihot/AI3D_design/.venv`. Git 2.34.1; Docker present (unrelated containers untouched); no conda/WSL. Existing OpenSCAD 2021.01 and Bambu Studio 02.08.02.61; no OrcaSlicer, no FreeCAD. Existing `~/printerbot` only read (profiles). No services, drivers, MCP servers or printer settings were changed; no printer contacted.

## 2. Software versions
cadquery 2.7.0, cadquery-ocp 7.8.1.1.post1, trimesh 5.2.6, numpy 2.2.6, pydantic 2.14.4, pytest 9.2.0, pyyaml 6.0.5, matplotlib 3.10.9, scipy 1.15.3, networkx 3.4.2, shapely 2.1.2, rtree 1.4.1, vtk 9.3.1. Full pins: `requirements.lock.txt`.

## 3. Implemented
Package `ai_cad` (params with pydantic validation, exporters, enclosure + calibration models, B-rep/mesh/printability validation with PASS/WARNING/FAIL/REVIEW/SKIPPED, CLI with logging and exit codes); A3 engine validation (12/12 PASS); parametric enclosure; 7 calibration models; previews; offline slicing; docs.

## 4. Test results
42 tests × 3 consecutive runs: 126/126 passed, 75.2–75.8 s each (`phase_a8_test_report.md`). A3 script: 12/12 PASS. Enclosure validation: 77 PASS, 1 WARNING, 0 FAIL, 5 REVIEW, 1 SKIPPED.

## 5. Model inventory
- `outputs/`: base, lid, pcb_mock (STEP+STL), lid_assembly_pose.step, assembly.step, enclosure_params.json, validation.json/.md.
- `outputs/calibration/`: 7 models (STEP+STL) + dimensions + validation.
- `outputs/a3_models/`: A3 test models (cube, plate with holes, fillet, shell box, standoff plate, assembly pair); `assets/step/selftest_bracket.step`.
- `outputs/slicer/`: 3mf + gcode for base, lid, base_support.

## 6. Previews
`outputs/previews/`: assembly (opaque/transparent lid), exploded, top, top (lid removed), front & right side, sections y=0 and z=14.

## 7. Performance
Generate enclosure ≈ 2.6 s; validate ≈ 4.8 s; calibration generation ≈ 16 s; full tests ≈ 75 s; slicing 3 jobs ≈ 5 s (slicer ~127 MB RSS). Slice estimates (assumed profile): base 28.32 g / ≈43 m; lid 11.53 g / ≈23 m.

## 8. Issues found
- Corner bosses protruded 1 mm → clipped (fixed).
- OCC default bbox over-sized by up to 0.05 mm on curved faces → tight bbox via `AddOptimal` (fixed).
- CadQuery 2.7 `shell()` result re-imported from STEP as an open shell with wrong volume → `normalize()` (fixed).
- VTK offscreen crashes without X → custom rasteriser.
- Bambu Studio CLI does not accept STEP (STL/3MF only).
- Printing profile has supports disabled by default; supports-on test gave identical result.
- Thin-wall ray sampling gives grazing-edge false minima → percentile rule.
- USB opening roof flagged as 24 mm² bridge WARNING (genuine).
- `Assembly.save` deprecated → `export`.

## 9. Not verified
Real printing, real tolerances and material behaviour (calibration awaits user measurement); fit with any real PCB/connector; FreeCAD and OrcaSlicer checks; GUI slicer preview of supports/bridges; whether a P1S MCP project exists/where it runs (nothing in process list; only `~/printerbot` profiles were found); P1S build volume and 0.4 mm nozzle are assumptions. Google Drive sync health only inferred from the timer config.

## 10. Phase B suggestions
1. Print calibration set, collect measurements → material/tolerance DB feeding clearance defaults.
2. Python wrapper for slicer CLI with result parsing in validation reports.
3. Install OrcaSlicer/FreeCAD for cross-checks.
4. Generalise enclosure (connector library, snap-fit/hinges, text), more shape generators.
5. Better support/overhang analysis (per-layer), orientation optimiser.
6. Optionally LLM → YAML parameter generation with schema validation, then CAD MCP server (out of scope for A).
7. CI running the 3× test loop; speed up calibration tests.

**Phase A complete. Stopping; awaiting approval for Phase B.**
