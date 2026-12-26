# Engineering validation report - /home/sihot/AI3D_design/outputs/phase_c/models/cable_clip

- Schema: `ai_cad.validation/2`; tool: ai_cad 0.1.0; generated (UTC): 2026-12-26T23:28:13+00:00; mode: **full**
- **Overall geometry validation status: FAIL**  (PASS 22, WARNING 3, FAIL 4, REVIEW 4, SKIPPED 0)
- Printer: Bambu Lab P1S 0.4 nozzle; effective build volume {'x': [0.0, 256.0], 'y': [0.0, 256.0], 'height': 250.0, 'exclude': [[0.0, 0.0, 18.0, 28.0]], 'size': [256.0, 256.0, 250.0], 'nominal_mm': [256.0, 256.0, 256.0], 'differs_from_nominal': True}; nominal profile: **False**; process: 0.20mm Standard @BBL X1C
- Material rules: GENERIC - weakest data status **ASSUMED**; physical calibration **PENDING**; supports: advisory only (ASSUMED parameters, not calibrated)

Status definitions: **PASS** check executed, criterion met (never granted to MANUAL rules); **WARNING** criterion marginal, or a heuristic indicates a probable problem; **FAIL** criterion violated (blocks use); **REVIEW** cannot be decided automatically; human review required; **SKIPPED** not applicable / prerequisite missing

Methods: `EXACT` B-rep / topology / arithmetic - exact up to kernel tolerance; `MEASURED` sampled numeric measurement on a tessellation or on layer outlines (resolution-limited); `SLICER_DERIVED` taken from real offline slicer output (G-code/3MF/log); `HEURISTIC` prediction by rule of thumb; may over- or under-report; confidence capped at 0.7; `MANUAL` cannot be decided automatically; never PASS

Timings (s): brep 0.01, mesh 0.01, thickness 2.23, printability 0.25, total 2.52

## Summary by category

| Category | PASS | WARNING | FAIL | REVIEW | SKIPPED |
|---|---|---|---|---|---|
| Geometry | 5 | 0 | 0 | 0 | 0 |
| Mesh | 8 | 0 | 0 | 0 | 0 |
| WallThickness | 1 | 1 | 4 | 1 | 0 |
| Printability | 8 | 1 | 0 | 1 | 0 |
| Material | 0 | 1 | 0 | 1 | 0 |
| ManualReview | 0 | 0 | 0 | 1 | 0 |

## Geometry

| Rule | Part | Status | Method | Conf. | Expected | Actual | Message |
|---|---|---|---|---|---|---|---|
| brep_valid | cable_clip | PASS | EXACT | 1.00 |  | True | OCC BRepCheck_Analyzer valid |
| solid_count | cable_clip | PASS | EXACT | 1.00 |  | 1 | 1 solid(s) |
| bbox | cable_clip | PASS | EXACT | 1.00 |  |  | bbox 30.000 x 8.000 x 11.033 mm |
| volume | cable_clip | PASS | EXACT | 1.00 |  | 802.5 | volume 802.537 mm^3 |
| internal_voids | cable_clip | PASS | EXACT | 1.00 |  | 0 | no enclosed internal voids |

## Mesh

| Rule | Part | Status | Method | Conf. | Expected | Actual | Message |
|---|---|---|---|---|---|---|---|
| mesh_size | cable_clip | PASS | EXACT | 1.00 |  | 1776 | 1776 faces, 886 vertices |
| watertight | cable_clip | PASS | EXACT | 1.00 |  | 0 | is_watertight=True; open (boundary) edges=0 |
| edge_manifold | cable_clip | PASS | EXACT | 1.00 |  |  | edges shared by >2 faces: 0; by 1 face: 0 |
| degenerate_faces | cable_clip | PASS | EXACT | 1.00 |  | 0 | 0 zero-area faces |
| normal_consistency | cable_clip | PASS | EXACT | 1.00 |  | True | winding consistent=True; signed volume 802.467 (outward normals) |
| connected_components | cable_clip | PASS | EXACT | 1.00 |  | 1 | 1 connected component(s) |
| mesh_bbox | cable_clip | PASS | MEASURED | 0.85 |  |  | mesh bbox 30.000 x 8.000 x 11.033 mm; max deviation from B-rep 0.0000 mm |
| mesh_volume | cable_clip | PASS | MEASURED | 0.85 |  | 802.5 | mesh volume 802.467 mm^3; tessellation error vs B-rep 0.0087 % (B-rep 802.537) |

## WallThickness

| Rule | Part | Status | Method | Conf. | Expected | Actual | Message |
|---|---|---|---|---|---|---|---|
| wall.min | cable_clip | FAIL | MEASURED | 0.85 | >= 0.84 | 0.0113 mm | 4 thin region(s); global minimum 0.011 mm; percentiles P01 0.60 / P05 1.60 / P50 2.50 mm - percentiles do not replace the region list |
| wall.thin_region | cable_clip | FAIL | MEASURED | 0.85 | >= 0.84 | 0.0113 mm | thin sharp edge or knife edge #1: min 0.011 mm (< 0.84 mm), ~4.3 mm^2 around (-2.3, -0.5, 11.0) _Fix: increase local wall to >= 0.84 mm (preferably a multiple of the 0.42 mm line width)_ |
| wall.thin_region | cable_clip | FAIL | MEASURED | 0.85 | >= 0.84 | 0.0114 mm | thin sharp edge or knife edge #2: min 0.011 mm (< 0.84 mm), ~11.5 mm^2 around (2.4, -0.1, 10.8) _Fix: increase local wall to >= 0.84 mm (preferably a multiple of the 0.42 mm line width)_ |
| wall.thin_region | cable_clip | FAIL | MEASURED | 0.85 | >= 0.84 | 0.1294 mm | thin planar wall #3: min 0.129 mm (< 0.84 mm), ~0.2 mm^2 around (2.2, 3.9, 11.0) _Fix: increase local wall to >= 0.84 mm (preferably a multiple of the 0.42 mm line width)_ |
| wall.thin_region | cable_clip | WARNING | MEASURED | 0.85 | >= 0.84 | 0.4468 mm | thin sharp edge or knife edge #4: min 0.447 mm (< 0.84 mm), ~5.3 mm^2 around (-2.5, 0.2, 10.8) _Fix: increase local wall to >= 0.84 mm (preferably a multiple of the 0.42 mm line width)_ |
| wall.unconfirmed_samples | cable_clip | REVIEW | MEASURED | 0.40 |  |  | 36 thin sample(s) next to sharp edges were not confirmed by neighbouring samples (likely sampling artefacts); listed in evidence _Fix: inspect the listed locations in the slicer preview if the part has knife edges_ |
| wall.brep_exact | cable_clip | PASS | EXACT | 1.00 | >= 0.84 | 1.6 mm | exact B-rep wall pairs: 4 found, minimum 1.600 mm (cylindrical) |

## Printability

| Rule | Part | Status | Method | Conf. | Expected | Actual | Message |
|---|---|---|---|---|---|---|---|
| print.thin_feature |  | WARNING | HEURISTIC | 0.50 | >= 0.84 |  | 2 thin feature region(s) in layer outlines (first at z=10.50 mm, (-2.6, -0.0)); limit 0.84 mm _Fix: thicken the feature to >= two line widths_ |
| print.real_print_quality |  | REVIEW | MANUAL | 0.00 |  |  | predicted from CAD geometry only; actual support, bridging, adhesion and quality require slicer preview or a physical test print |
| ctx.printer_profile |  | PASS | EXACT | 1.00 |  | [256.0, 256.0, 250.0] mm | effective build volume from slicer machine profile 'Bambu Lab P1S 0.4 nozzle': (256.0, 256.0, 250.0) mm, exclusion zones [(0.0, 0.0, 18.0, 28.0)] |
| print.build_volume |  | PASS | EXACT | 1.00 | [256.0, 256.0, 250.0] | [30.0, 8.0, 11.03] mm | fits the effective print volume 256x256x250 mm (exclusion zones respected) |
| print.first_layer |  | PASS | MEASURED | 0.85 |  | 221.8 mm^2 | first-layer footprint 221.8 mm^2 (92% of plan box) |
| print.unsupported_island |  | PASS | HEURISTIC | 0.50 |  |  | no unsupported island found in layer outlines |
| print.overhang |  | PASS | HEURISTIC | 0.50 |  |  | no overhang beyond the 45 deg rule in this orientation (layer outlines) |
| print.support_risk |  | PASS | HEURISTIC | 0.50 |  |  | support risk NONE by layer-outline prediction (the slicer may still add support) |
| print.narrow_gap |  | PASS | HEURISTIC | 0.50 |  |  | no narrow gap detected in sampled layer outlines (sampled, not exhaustive) |
| print.slender |  | PASS | HEURISTIC | 0.50 |  |  | no tall slender column detected |

## Material

| Rule | Part | Status | Method | Conf. | Expected | Actual | Message |
|---|---|---|---|---|---|---|---|
| ctx.material_rules |  | WARNING | MANUAL | 0.00 | VERIFIED | ASSUMED | material rules for GENERIC rest on ASSUMED data (advisory only (ASSUMED parameters, not calibrated)); 12/12 rules are ASSUMED or VENDOR_RECOMMENDED. Results are not VERIFIED manufacturing conclusions. _Fix: print the calibration models, measure, and import the results (materials import)_ |
| material.physical_calibration |  | REVIEW | MANUAL | 0.00 | DONE | PENDING | physical calibration for GENERIC is PENDING: no real print/measurement data imported; clearances, hole compensation and wall limits are software assumptions _Fix: print the Phase A6 tolerance set, fill the record sheet, run `materials import`_ |

## ManualReview

| Rule | Part | Status | Method | Conf. | Expected | Actual | Message |
|---|---|---|---|---|---|---|---|
| review.physical_fit |  | REVIEW | MANUAL | 0.00 |  |  | fit against real hardware, printer behaviour and material are not verified by this software |
