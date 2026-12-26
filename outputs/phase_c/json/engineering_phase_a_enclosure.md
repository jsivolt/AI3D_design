# Engineering validation report - /home/sihot/AI3D_design/outputs

- Schema: `ai_cad.validation/2`; tool: ai_cad 0.1.0; generated (UTC): 2026-12-26T23:28:11+00:00; mode: **full**
- **Overall geometry validation status: FAIL**  (PASS 76, WARNING 4, FAIL 16, REVIEW 10, SKIPPED 1)
- Printer: Bambu Lab P1S 0.4 nozzle; effective build volume {'x': [0.0, 256.0], 'y': [0.0, 256.0], 'height': 250.0, 'exclude': [[0.0, 0.0, 18.0, 28.0]], 'size': [256.0, 256.0, 250.0], 'nominal_mm': [256.0, 256.0, 256.0], 'differs_from_nominal': True}; nominal profile: **False**; process: 0.20mm Standard @BBL X1C
- Material rules: GENERIC - weakest data status **ASSUMED**; physical calibration **PENDING**; supports: advisory only (ASSUMED parameters, not calibrated)

Status definitions: **PASS** check executed, criterion met (never granted to MANUAL rules); **WARNING** criterion marginal, or a heuristic indicates a probable problem; **FAIL** criterion violated (blocks use); **REVIEW** cannot be decided automatically; human review required; **SKIPPED** not applicable / prerequisite missing

Methods: `EXACT` B-rep / topology / arithmetic - exact up to kernel tolerance; `MEASURED` sampled numeric measurement on a tessellation or on layer outlines (resolution-limited); `SLICER_DERIVED` taken from real offline slicer output (G-code/3MF/log); `HEURISTIC` prediction by rule of thumb; may over- or under-report; confidence capped at 0.7; `MANUAL` cannot be decided automatically; never PASS

Timings (s): brep 0.19, mesh 0.08, thickness 5.68, printability 2.76, assembly 0.48, total 9.60

## Summary by category

| Category | PASS | WARNING | FAIL | REVIEW | SKIPPED |
|---|---|---|---|---|---|
| Geometry | 27 | 0 | 0 | 1 | 0 |
| Mesh | 24 | 0 | 0 | 0 | 0 |
| WallThickness | 2 | 1 | 16 | 2 | 0 |
| Assembly | 9 | 0 | 0 | 1 | 0 |
| Printability | 14 | 2 | 0 | 4 | 1 |
| Material | 0 | 1 | 0 | 1 | 0 |
| ManualReview | 0 | 0 | 0 | 1 | 0 |

## Geometry

| Rule | Part | Status | Method | Conf. | Expected | Actual | Message |
|---|---|---|---|---|---|---|---|
| usb_opening_vs_real_connector | enclosure_assembly | REVIEW | MANUAL | 0.00 |  |  | opening size/position is a placeholder; check against the real connector and PCB |
| brep_valid | assembly | PASS | EXACT | 1.00 |  | True | OCC BRepCheck_Analyzer valid |
| solid_count | assembly | PASS | EXACT | 1.00 |  | 3 | 3 solid(s) |
| bbox | assembly | PASS | EXACT | 1.00 |  |  | bbox 60.000 x 80.000 x 30.000 mm |
| volume | assembly | PASS | EXACT | 1.00 |  | 4.016e+04 | volume 40157.595 mm^3 |
| internal_voids | assembly | PASS | EXACT | 1.00 |  | 0 | no enclosed internal voids |
| brep_valid | base | PASS | EXACT | 1.00 |  | True | OCC BRepCheck_Analyzer valid |
| solid_count | base | PASS | EXACT | 1.00 |  | 1 | 1 solid(s) |
| bbox | base | PASS | EXACT | 1.00 |  |  | bbox 60.000 x 80.000 x 28.000 mm |
| volume | base | PASS | EXACT | 1.00 |  | 2.433e+04 | volume 24330.872 mm^3 |
| internal_voids | base | PASS | EXACT | 1.00 |  | 0 | no enclosed internal voids |
| brep_valid | lid | PASS | EXACT | 1.00 |  | True | OCC BRepCheck_Analyzer valid |
| solid_count | lid | PASS | EXACT | 1.00 |  | 1 | 1 solid(s) |
| bbox | lid | PASS | EXACT | 1.00 |  |  | bbox 60.000 x 80.000 x 5.000 mm |
| volume | lid | PASS | EXACT | 1.00 |  | 1.028e+04 | volume 10278.196 mm^3 |
| internal_voids | lid | PASS | EXACT | 1.00 |  | 0 | no enclosed internal voids |
| brep_valid | lid_assembly_pose | PASS | EXACT | 1.00 |  | True | OCC BRepCheck_Analyzer valid |
| solid_count | lid_assembly_pose | PASS | EXACT | 1.00 |  | 1 | 1 solid(s) |
| bbox | lid_assembly_pose | PASS | EXACT | 1.00 |  |  | bbox 60.000 x 80.000 x 5.000 mm |
| volume | lid_assembly_pose | PASS | EXACT | 1.00 |  | 1.028e+04 | volume 10278.196 mm^3 |
| internal_voids | lid_assembly_pose | PASS | EXACT | 1.00 |  | 0 | no enclosed internal voids |
| brep_valid | pcb_mock | PASS | EXACT | 1.00 |  | True | OCC BRepCheck_Analyzer valid |
| solid_count | pcb_mock | PASS | EXACT | 1.00 |  | 1 | 1 solid(s) |
| bbox | pcb_mock | PASS | EXACT | 1.00 |  |  | bbox 50.000 x 70.000 x 1.600 mm |
| volume | pcb_mock | PASS | EXACT | 1.00 |  | 5549 | volume 5548.528 mm^3 |
| internal_voids | pcb_mock | PASS | EXACT | 1.00 |  | 0 | no enclosed internal voids |
| usb_opening_present | enclosure_assembly | PASS | EXACT | 1.00 |  | True | front-wall opening present at configured position |
| vent_slots_present | enclosure_assembly | PASS | EXACT | 1.00 |  | True | 5 vent slots open through the lid |

## Mesh

| Rule | Part | Status | Method | Conf. | Expected | Actual | Message |
|---|---|---|---|---|---|---|---|
| mesh_size | base | PASS | EXACT | 1.00 |  | 7120 | 7120 faces, 3560 vertices |
| watertight | base | PASS | EXACT | 1.00 |  | 0 | is_watertight=True; open (boundary) edges=0 |
| edge_manifold | base | PASS | EXACT | 1.00 |  |  | edges shared by >2 faces: 0; by 1 face: 0 |
| degenerate_faces | base | PASS | EXACT | 1.00 |  | 0 | 0 zero-area faces |
| normal_consistency | base | PASS | EXACT | 1.00 |  | True | winding consistent=True; signed volume 24330.170 (outward normals) |
| connected_components | base | PASS | EXACT | 1.00 |  | 1 | 1 connected component(s) |
| mesh_bbox | base | PASS | MEASURED | 0.85 |  |  | mesh bbox 60.000 x 80.000 x 28.000 mm; max deviation from B-rep 0.0000 mm |
| mesh_volume | base | PASS | MEASURED | 0.85 |  | 2.433e+04 | mesh volume 24330.170 mm^3; tessellation error vs B-rep 0.0029 % (B-rep 24330.872) |
| mesh_size | lid | PASS | EXACT | 1.00 |  | 4928 | 4928 faces, 2456 vertices |
| watertight | lid | PASS | EXACT | 1.00 |  | 0 | is_watertight=True; open (boundary) edges=0 |
| edge_manifold | lid | PASS | EXACT | 1.00 |  |  | edges shared by >2 faces: 0; by 1 face: 0 |
| degenerate_faces | lid | PASS | EXACT | 1.00 |  | 0 | 0 zero-area faces |
| normal_consistency | lid | PASS | EXACT | 1.00 |  | True | winding consistent=True; signed volume 10278.245 (outward normals) |
| connected_components | lid | PASS | EXACT | 1.00 |  | 1 | 1 connected component(s) |
| mesh_bbox | lid | PASS | MEASURED | 0.85 |  |  | mesh bbox 60.000 x 80.000 x 5.000 mm; max deviation from B-rep 0.0000 mm |
| mesh_volume | lid | PASS | MEASURED | 0.85 |  | 1.028e+04 | mesh volume 10278.245 mm^3; tessellation error vs B-rep 0.0005 % (B-rep 10278.196) |
| mesh_size | pcb_mock | PASS | EXACT | 1.00 |  | 2044 | 2044 faces, 1016 vertices |
| watertight | pcb_mock | PASS | EXACT | 1.00 |  | 0 | is_watertight=True; open (boundary) edges=0 |
| edge_manifold | pcb_mock | PASS | EXACT | 1.00 |  |  | edges shared by >2 faces: 0; by 1 face: 0 |
| degenerate_faces | pcb_mock | PASS | EXACT | 1.00 |  | 0 | 0 zero-area faces |
| normal_consistency | pcb_mock | PASS | EXACT | 1.00 |  | True | winding consistent=True; signed volume 5548.551 (outward normals) |
| connected_components | pcb_mock | PASS | EXACT | 1.00 |  | 1 | 1 connected component(s) |
| mesh_bbox | pcb_mock | PASS | MEASURED | 0.85 |  |  | mesh bbox 50.000 x 70.000 x 1.600 mm; max deviation from B-rep 0.0000 mm |
| mesh_volume | pcb_mock | PASS | MEASURED | 0.85 |  | 5549 | mesh volume 5548.551 mm^3; tessellation error vs B-rep 0.0004 % (B-rep 5548.528) |

## WallThickness

| Rule | Part | Status | Method | Conf. | Expected | Actual | Message |
|---|---|---|---|---|---|---|---|
| wall.min | base | FAIL | MEASURED | 0.85 | >= 0.84 | 0.3354 mm | 4 thin region(s); global minimum 0.335 mm; percentiles P01 0.38 / P05 1.75 / P50 2.00 mm - percentiles do not replace the region list |
| wall.thin_region | base | FAIL | MEASURED | 0.85 | >= 0.84 | 0.3354 mm | thin hole or bore wall #1: min 0.335 mm (< 0.84 mm), ~328.4 mm^2 around (-28.7, -38.8, 21.5) _Fix: increase local wall to >= 0.84 mm (preferably a multiple of the 0.42 mm line width)_ |
| wall.thin_region | base | FAIL | MEASURED | 0.85 | >= 0.84 | 0.3355 mm | thin hole or bore wall #2: min 0.335 mm (< 0.84 mm), ~337.8 mm^2 around (28.8, -38.7, 21.6) _Fix: increase local wall to >= 0.84 mm (preferably a multiple of the 0.42 mm line width)_ |
| wall.thin_region | base | FAIL | MEASURED | 0.85 | >= 0.84 | 0.3355 mm | thin hole or bore wall #3: min 0.335 mm (< 0.84 mm), ~330.3 mm^2 around (-28.7, 38.8, 21.3) _Fix: increase local wall to >= 0.84 mm (preferably a multiple of the 0.42 mm line width)_ |
| wall.thin_region | base | FAIL | MEASURED | 0.85 | >= 0.84 | 0.3357 mm | thin hole or bore wall #4: min 0.336 mm (< 0.84 mm), ~350.8 mm^2 around (28.8, 38.7, 21.4) _Fix: increase local wall to >= 0.84 mm (preferably a multiple of the 0.42 mm line width)_ |
| wall.min | lid | FAIL | MEASURED | 0.85 | >= 0.84 | 0.0072 mm | 11 thin region(s); global minimum 0.007 mm; percentiles P01 0.17 / P05 1.50 / P50 2.00 mm - percentiles do not replace the region list |
| wall.thin_region | lid | FAIL | MEASURED | 0.85 | >= 0.84 | 0.0072 mm | thin hole or bore wall #1: min 0.007 mm (< 0.84 mm), ~116.0 mm^2 around (-28.7, 38.6, 1.0) _Fix: increase local wall to >= 0.84 mm (preferably a multiple of the 0.42 mm line width)_ |
| wall.thin_region | lid | FAIL | MEASURED | 0.85 | >= 0.84 | 0.0072 mm | thin hole or bore wall #2: min 0.007 mm (< 0.84 mm), ~116.9 mm^2 around (28.6, 38.7, 1.0) _Fix: increase local wall to >= 0.84 mm (preferably a multiple of the 0.42 mm line width)_ |
| wall.thin_region | lid | FAIL | MEASURED | 0.85 | >= 0.84 | 0.0072 mm | thin hole or bore wall #3: min 0.007 mm (< 0.84 mm), ~121.2 mm^2 around (-28.6, -38.7, 1.0) _Fix: increase local wall to >= 0.84 mm (preferably a multiple of the 0.42 mm line width)_ |
| wall.thin_region | lid | FAIL | MEASURED | 0.85 | >= 0.84 | 0.0072 mm | thin hole or bore wall #4: min 0.007 mm (< 0.84 mm), ~118.6 mm^2 around (28.7, -38.6, 1.0) _Fix: increase local wall to >= 0.84 mm (preferably a multiple of the 0.42 mm line width)_ |
| wall.thin_region | lid | FAIL | MEASURED | 0.85 | >= 0.84 | 0.0418 mm | thin hole or bore wall #5: min 0.042 mm (< 0.84 mm), ~2.6 mm^2 around (25.6, -35.9, 3.1) _Fix: increase local wall to >= 0.84 mm (preferably a multiple of the 0.42 mm line width)_ |
| wall.thin_region | lid | FAIL | MEASURED | 0.85 | >= 0.84 | 0.0867 mm | thin hole or bore wall #6: min 0.087 mm (< 0.84 mm), ~11.3 mm^2 around (-25.6, 35.8, 3.7) _Fix: increase local wall to >= 0.84 mm (preferably a multiple of the 0.42 mm line width)_ |
| wall.thin_region | lid | FAIL | MEASURED | 0.85 | >= 0.84 | 0.0867 mm | thin hole or bore wall #7: min 0.087 mm (< 0.84 mm), ~0.9 mm^2 around (-25.2, -36.2, 4.0) _Fix: increase local wall to >= 0.84 mm (preferably a multiple of the 0.42 mm line width)_ |
| wall.thin_region | lid | FAIL | MEASURED | 0.85 | >= 0.84 | 0.2639 mm | thin hole or bore wall #8: min 0.264 mm (< 0.84 mm), ~6.1 mm^2 around (-25.8, -35.6, 3.5) _Fix: increase local wall to >= 0.84 mm (preferably a multiple of the 0.42 mm line width)_ |
| wall.thin_region | lid | FAIL | MEASURED | 0.85 | >= 0.84 | 0.2826 mm | thin hole or bore wall #9: min 0.283 mm (< 0.84 mm), ~6.1 mm^2 around (25.6, -35.8, 3.2) _Fix: increase local wall to >= 0.84 mm (preferably a multiple of the 0.42 mm line width)_ |
| wall.thin_region | lid | FAIL | MEASURED | 0.85 | >= 0.84 | 0.2889 mm | thin hole or bore wall #10: min 0.289 mm (< 0.84 mm), ~6.1 mm^2 around (25.8, 35.6, 3.8) _Fix: increase local wall to >= 0.84 mm (preferably a multiple of the 0.42 mm line width)_ |
| wall.thin_region | lid | WARNING | MEASURED | 0.85 | >= 0.84 | 0.6911 mm | thin hole or bore wall #11: min 0.691 mm (< 0.84 mm), ~0.9 mm^2 around (-25.1, -36.5, 4.6) _Fix: increase local wall to >= 0.84 mm (preferably a multiple of the 0.42 mm line width)_ |
| wall.unconfirmed_samples | base | REVIEW | MEASURED | 0.40 |  |  | 524 thin sample(s) next to sharp edges were not confirmed by neighbouring samples (likely sampling artefacts); listed in evidence _Fix: inspect the listed locations in the slicer preview if the part has knife edges_ |
| wall.unconfirmed_samples | lid | REVIEW | MEASURED | 0.40 |  |  | 44 thin sample(s) next to sharp edges were not confirmed by neighbouring samples (likely sampling artefacts); listed in evidence _Fix: inspect the listed locations in the slicer preview if the part has knife edges_ |
| wall.brep_exact | base | PASS | EXACT | 1.00 | >= 0.84 | 1 mm | exact B-rep wall pairs: 17 found, minimum 1.000 mm (planar) |
| wall.brep_exact | lid | PASS | EXACT | 1.00 | >= 0.84 | 1.5 mm | exact B-rep wall pairs: 17 found, minimum 1.500 mm (planar) |

## Assembly

| Rule | Part | Status | Method | Conf. | Expected | Actual | Message |
|---|---|---|---|---|---|---|---|
| mount_hole_vs_real_pcb | enclosure_assembly | REVIEW | MANUAL | 0.00 |  |  | PCB is a mock; hole pattern must be re-checked against the real board before printing |
| interference_base_lid | enclosure_assembly | PASS | EXACT | 1.00 |  | 0 | no interference (intersection volume 0) |
| interference_base_pcb | enclosure_assembly | PASS | EXACT | 1.00 |  | 0 | no interference (intersection volume 0) |
| interference_lid_pcb | enclosure_assembly | PASS | EXACT | 1.00 |  | 0 | no interference (intersection volume 0) |
| pcb_lateral_clearance | enclosure_assembly | PASS | EXACT | 1.00 | >= 0.3 mm | 1.243 | min PCB-to-wall/boss distance in PCB plane: 1.243 mm (threshold 0.3) |
| pcb_lid_clearance | enclosure_assembly | PASS | EXACT | 1.00 | >= 0.3 mm | 16.44 | min PCB-to-lid distance: 16.444 mm |
| pcb_standoff_seating | enclosure_assembly | PASS | EXACT | 1.00 |  | 7 | PCB underside z=7.000, standoff top z=7.000 |
| lid_lip_clearance | enclosure_assembly | PASS | EXACT | 1.00 | 0.3 mm | 0.3 | measured lid-lip to base gap 0.300 mm (configured assembly_clearance 0.300) |
| pcb_mount_hole_alignment | enclosure_assembly | PASS | EXACT | 1.00 |  | True | 4 PCB holes coaxial with M3 pilot holes in standoffs (point-probe test) |
| lid_screw_alignment | enclosure_assembly | PASS | EXACT | 1.00 |  | True | lid clearance holes coaxial with base boss pilot holes |

## Printability

| Rule | Part | Status | Method | Conf. | Expected | Actual | Message |
|---|---|---|---|---|---|---|---|
| print.thin_feature |  | WARNING | HEURISTIC | 0.50 | >= 0.84 |  | 4 thin feature region(s) in layer outlines (first at z=16.10 mm, (-28.9, -38.9)); limit 0.84 mm _Fix: thicken the feature to >= two line widths_ |
| print.thin_feature |  | WARNING | HEURISTIC | 0.50 | >= 0.84 |  | 8 thin feature region(s) in layer outlines (first at z=0.10 mm, (-27.4, -39.8)); limit 0.84 mm _Fix: thicken the feature to >= two line widths_ |
| print.bridge |  | REVIEW | HEURISTIC | 0.50 | <= 20 | 11.6 mm | bridge span 11.6 mm at z=14.70 mm within the 20 mm rule (ASSUMED) _Fix: shorten the span, add a support rib, or enable support; verify in the slicer preview_ |
| print.support_risk |  | REVIEW | HEURISTIC | 0.50 |  | 139.2 mm^3 | support risk MEDIUM: estimated support volume 139 mm^3 (0.6% of part volume, vertical-projection upper bound) _Fix: compare orientations (optimize_orientation) and confirm with a real offline slice_ |
| print.real_print_quality |  | REVIEW | MANUAL | 0.00 |  |  | predicted from CAD geometry only; actual support, bridging, adhesion and quality require slicer preview or a physical test print |
| print.real_print_quality |  | REVIEW | MANUAL | 0.00 |  |  | predicted from CAD geometry only; actual support, bridging, adhesion and quality require slicer preview or a physical test print |
| ctx.printer_profile |  | PASS | EXACT | 1.00 |  | [256.0, 256.0, 250.0] mm | effective build volume from slicer machine profile 'Bambu Lab P1S 0.4 nozzle': (256.0, 256.0, 250.0) mm, exclusion zones [(0.0, 0.0, 18.0, 28.0)] |
| print.build_volume |  | PASS | EXACT | 1.00 | [256.0, 256.0, 250.0] | [60.0, 80.0, 28.0] mm | fits the effective print volume 256x256x250 mm (exclusion zones respected) |
| print.first_layer |  | PASS | MEASURED | 0.85 |  | 4792 mm^2 | first-layer footprint 4792.3 mm^2 (100% of plan box) |
| print.unsupported_island |  | PASS | HEURISTIC | 0.50 |  |  | no unsupported island found in layer outlines |
| print.overhang |  | PASS | HEURISTIC | 0.50 |  |  | no overhang beyond the 45 deg rule in this orientation (layer outlines) |
| print.narrow_gap |  | PASS | HEURISTIC | 0.50 |  |  | no narrow gap detected in sampled layer outlines (sampled, not exhaustive) |
| print.slender |  | PASS | HEURISTIC | 0.50 |  |  | no tall slender column detected |
| print.build_volume |  | PASS | EXACT | 1.00 | [256.0, 256.0, 250.0] | [60.0, 80.0, 5.0] mm | fits the effective print volume 256x256x250 mm (exclusion zones respected) |
| print.first_layer |  | PASS | MEASURED | 0.85 |  | 4601 mm^2 | first-layer footprint 4600.8 mm^2 (96% of plan box) |
| print.unsupported_island |  | PASS | HEURISTIC | 0.50 |  |  | no unsupported island found in layer outlines |
| print.overhang |  | PASS | HEURISTIC | 0.50 |  |  | no overhang beyond the 45 deg rule in this orientation (layer outlines) |
| print.support_risk |  | PASS | HEURISTIC | 0.50 |  |  | support risk NONE by layer-outline prediction (the slicer may still add support) |
| print.narrow_gap |  | PASS | HEURISTIC | 0.50 |  |  | no narrow gap detected in sampled layer outlines (sampled, not exhaustive) |
| print.slender |  | PASS | HEURISTIC | 0.50 |  |  | no tall slender column detected |
| print.skipped |  | SKIPPED | EXACT | 1.00 |  |  | part is not printed (mock / reference part) |

## Material

| Rule | Part | Status | Method | Conf. | Expected | Actual | Message |
|---|---|---|---|---|---|---|---|
| ctx.material_rules |  | WARNING | MANUAL | 0.00 | VERIFIED | ASSUMED | material rules for GENERIC rest on ASSUMED data (advisory only (ASSUMED parameters, not calibrated)); 12/12 rules are ASSUMED or VENDOR_RECOMMENDED. Results are not VERIFIED manufacturing conclusions. _Fix: print the calibration models, measure, and import the results (materials import)_ |
| material.physical_calibration |  | REVIEW | MANUAL | 0.00 | DONE | PENDING | physical calibration for GENERIC is PENDING: no real print/measurement data imported; clearances, hole compensation and wall limits are software assumptions _Fix: print the Phase A6 tolerance set, fill the record sheet, run `materials import`_ |

## ManualReview

| Rule | Part | Status | Method | Conf. | Expected | Actual | Message |
|---|---|---|---|---|---|---|---|
| review.physical_fit |  | REVIEW | MANUAL | 0.00 |  |  | fit against real hardware, printer behaviour and material are not verified by this software |
