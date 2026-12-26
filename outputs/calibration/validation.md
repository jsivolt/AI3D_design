# Validation report

- Tool: ai_cad 0.1.0
- Generated (UTC): 2026-12-26T16:55:06+00:00
- Input: `outputs/calibration`
- Printer profile: Bambu Lab P1S (configured, not verified against the real printer), build volume [256.0, 256.0, 256.0], nozzle 0.4 mm (assumed)
- **Overall: WARNING**

## Status definitions

- **PASS**: check executed and criterion met
- **WARNING**: criterion marginal or heuristic hint of a problem
- **FAIL**: criterion violated (blocks use)
- **REVIEW**: cannot be decided automatically; human review required
- **SKIPPED**: not applicable / prerequisite missing

Check kinds: `exact` = B-rep or topological query; `measured` = numeric measurement on tessellated mesh; `heuristic` = rule of thumb, can be wrong; `manual` = needs human judgement

## Summary

| Subject | Status | PASS | WARNING | FAIL | REVIEW | SKIPPED |
|---|---|---|---|---|---|---|
| cylinder_hole_plate.step | PASS | 6 | 0 | 0 | 0 | 0 |
| cylinder_pin_strip.step | PASS | 6 | 0 | 0 | 0 | 0 |
| screw_hole_plate.step | PASS | 6 | 0 | 0 | 0 | 0 |
| sliding_fit_set.step | PASS | 6 | 0 | 0 | 0 | 0 |
| slot_plate.step | PASS | 6 | 0 | 0 | 0 | 0 |
| slot_tab_strip.step | PASS | 6 | 0 | 0 | 0 | 0 |
| wall_thickness_test.step | PASS | 6 | 0 | 0 | 0 | 0 |
| cylinder_hole_plate.stl | REVIEW | 12 | 0 | 0 | 1 | 0 |
| cylinder_pin_strip.stl | WARNING | 10 | 1 | 0 | 2 | 0 |
| screw_hole_plate.stl | REVIEW | 12 | 0 | 0 | 1 | 0 |
| sliding_fit_set.stl | WARNING | 9 | 1 | 0 | 3 | 0 |
| slot_plate.stl | REVIEW | 12 | 0 | 0 | 1 | 0 |
| slot_tab_strip.stl | REVIEW | 12 | 0 | 0 | 1 | 0 |
| wall_thickness_test.stl | WARNING | 11 | 1 | 0 | 1 | 0 |
| enclosure_assembly | SKIPPED | 0 | 0 | 0 | 0 | 1 |

## cylinder_hole_plate.step - PASS

| Check | Kind | Status | Detail |
|---|---|---|---|
| step_import | exact | PASS | STEP imported |
| brep_valid | exact | PASS | OCC BRepCheck_Analyzer valid |
| solid_count | exact | PASS | 1 solid(s) |
| bbox | exact | PASS | bbox 132.000 x 20.000 x 5.000 mm |
| volume | exact | PASS | volume 9871.068 mm^3 |
| internal_voids | exact | PASS | no enclosed internal voids |

## cylinder_pin_strip.step - PASS

| Check | Kind | Status | Detail |
|---|---|---|---|
| step_import | exact | PASS | STEP imported |
| brep_valid | exact | PASS | OCC BRepCheck_Analyzer valid |
| solid_count | exact | PASS | 1 solid(s) |
| bbox | exact | PASS | bbox 132.000 x 10.000 x 9.500 mm |
| volume | exact | PASS | volume 6610.548 mm^3 |
| internal_voids | exact | PASS | no enclosed internal voids |

## screw_hole_plate.step - PASS

| Check | Kind | Status | Detail |
|---|---|---|---|
| step_import | exact | PASS | STEP imported |
| brep_valid | exact | PASS | OCC BRepCheck_Analyzer valid |
| solid_count | exact | PASS | 1 solid(s) |
| bbox | exact | PASS | bbox 100.000 x 16.000 x 6.000 mm |
| volume | exact | PASS | volume 9185.871 mm^3 |
| internal_voids | exact | PASS | no enclosed internal voids |

## sliding_fit_set.step - PASS

| Check | Kind | Status | Detail |
|---|---|---|---|
| step_import | exact | PASS | STEP imported |
| brep_valid | exact | PASS | OCC BRepCheck_Analyzer valid |
| solid_count | exact | PASS | 9 solid(s) |
| bbox | exact | PASS | bbox 120.000 x 61.250 x 9.500 mm |
| volume | exact | PASS | volume 16895.365 mm^3 |
| internal_voids | exact | PASS | no enclosed internal voids |

## slot_plate.step - PASS

| Check | Kind | Status | Detail |
|---|---|---|---|
| step_import | exact | PASS | STEP imported |
| brep_valid | exact | PASS | OCC BRepCheck_Analyzer valid |
| solid_count | exact | PASS | 1 solid(s) |
| bbox | exact | PASS | bbox 150.000 x 24.000 x 10.000 mm |
| volume | exact | PASS | volume 33292.274 mm^3 |
| internal_voids | exact | PASS | no enclosed internal voids |

## slot_tab_strip.step - PASS

| Check | Kind | Status | Detail |
|---|---|---|---|
| step_import | exact | PASS | STEP imported |
| brep_valid | exact | PASS | OCC BRepCheck_Analyzer valid |
| solid_count | exact | PASS | 1 solid(s) |
| bbox | exact | PASS | bbox 150.000 x 6.000 x 10.000 mm |
| volume | exact | PASS | volume 3720.000 mm^3 |
| internal_voids | exact | PASS | no enclosed internal voids |

## wall_thickness_test.step - PASS

| Check | Kind | Status | Detail |
|---|---|---|---|
| step_import | exact | PASS | STEP imported |
| brep_valid | exact | PASS | OCC BRepCheck_Analyzer valid |
| solid_count | exact | PASS | 1 solid(s) |
| bbox | exact | PASS | bbox 46.000 x 28.000 x 16.490 mm |
| volume | exact | PASS | volume 4930.000 mm^3 |
| internal_voids | exact | PASS | no enclosed internal voids |

## cylinder_hole_plate.stl - REVIEW

| Check | Kind | Status | Detail |
|---|---|---|---|
| mesh_size | exact | PASS | 30780 faces, 15376 vertices |
| watertight | exact | PASS | is_watertight=True; open (boundary) edges=0 |
| edge_manifold | exact | PASS | edges shared by >2 faces: 0; by 1 face: 0 |
| degenerate_faces | exact | PASS | 0 zero-area faces |
| normal_consistency | exact | PASS | winding consistent=True; signed volume 9872.454 (outward normals) |
| connected_components | exact | PASS | 1 connected component(s) |
| mesh_bbox | measured | PASS | mesh bbox 132.000 x 20.000 x 5.000 mm; max deviation from B-rep 0.0000 mm |
| mesh_volume | measured | PASS | mesh volume 9872.454 mm^3; tessellation error vs B-rep 0.0140 % (B-rep 9871.068) |
| build_volume | exact | PASS | extents 132.0x20.0x5.0 mm vs configured 256x256x256 mm (Bambu Lab P1S (configured, not verified against the real printer)) |
| thin_walls | heuristic | PASS | sampled local thickness (n=3000): min 0.31 mm, 1st percentile 2.82 mm; limit 0.8 mm (2 x assumed 0.4 mm nozzle). Random sampling can miss thin features. |
| overhangs | heuristic | PASS | no down-facing faces beyond the limit in the modelled orientation |
| support_need | heuristic | PASS | supports not indicated for the modelled orientation (face-normal heuristic) |
| orientation | manual | REVIEW | modelled orientation: overhang 0.0 mm^2, bed contact 1976.0 mm^2, height 5.0 mm; heuristic best of 6 axis orientations: +Z (overhang 0.0 mm^2). Strength and finish trade-offs need human judgement. |

## cylinder_pin_strip.stl - WARNING

| Check | Kind | Status | Detail |
|---|---|---|---|
| mesh_size | exact | PASS | 4076 faces, 2040 vertices |
| watertight | exact | PASS | is_watertight=True; open (boundary) edges=0 |
| edge_manifold | exact | PASS | edges shared by >2 faces: 0; by 1 face: 0 |
| degenerate_faces | exact | PASS | 0 zero-area faces |
| normal_consistency | exact | PASS | winding consistent=True; signed volume 6608.885 (outward normals) |
| connected_components | exact | PASS | 1 connected component(s) |
| mesh_bbox | measured | PASS | mesh bbox 132.000 x 10.000 x 9.500 mm; max deviation from B-rep 0.0000 mm |
| mesh_volume | measured | PASS | mesh volume 6608.885 mm^3; tessellation error vs B-rep 0.0252 % (B-rep 6610.548) |
| build_volume | exact | PASS | extents 132.0x10.0x9.5 mm vs configured 256x256x256 mm (Bambu Lab P1S (configured, not verified against the real printer)) |
| thin_walls | heuristic | PASS | sampled local thickness (n=3000): min 1.50 mm, 1st percentile 1.50 mm; limit 0.8 mm (2 x assumed 0.4 mm nozzle). Random sampling can miss thin features. |
| overhangs | heuristic | WARNING | 65.3 mm^2 (1.4% of surface) steeper than 45 deg from vertical; 65.3 mm^2 near-horizontal (bridges) |
| support_need | heuristic | REVIEW | supports MAY be needed; a face-normal heuristic cannot separate bridgeable spans from true overhangs; confirm in slicer preview |
| orientation | manual | REVIEW | modelled orientation: overhang 65.3 mm^2, bed contact 1056.0 mm^2, height 9.5 mm; heuristic best of 6 axis orientations: +Z (overhang 65.3 mm^2). Strength and finish trade-offs need human judgement. |

## screw_hole_plate.stl - REVIEW

| Check | Kind | Status | Detail |
|---|---|---|---|
| mesh_size | exact | PASS | 30780 faces, 15376 vertices |
| watertight | exact | PASS | is_watertight=True; open (boundary) edges=0 |
| edge_manifold | exact | PASS | edges shared by >2 faces: 0; by 1 face: 0 |
| degenerate_faces | exact | PASS | 0 zero-area faces |
| normal_consistency | exact | PASS | winding consistent=True; signed volume 9186.049 (outward normals) |
| connected_components | exact | PASS | 1 connected component(s) |
| mesh_bbox | measured | PASS | mesh bbox 100.000 x 16.000 x 6.000 mm; max deviation from B-rep 0.0000 mm |
| mesh_volume | measured | PASS | mesh volume 9186.049 mm^3; tessellation error vs B-rep 0.0019 % (B-rep 9185.871) |
| build_volume | exact | PASS | extents 100.0x16.0x6.0 mm vs configured 256x256x256 mm (Bambu Lab P1S (configured, not verified against the real printer)) |
| thin_walls | heuristic | PASS | sampled local thickness (n=3000): min 0.16 mm, 1st percentile 3.47 mm; limit 0.8 mm (2 x assumed 0.4 mm nozzle). Random sampling can miss thin features. |
| overhangs | heuristic | PASS | no down-facing faces beyond the limit in the modelled orientation |
| support_need | heuristic | PASS | supports not indicated for the modelled orientation (face-normal heuristic) |
| orientation | manual | REVIEW | modelled orientation: overhang 0.0 mm^2, bed contact 1532.3 mm^2, height 6.0 mm; heuristic best of 6 axis orientations: +Z (overhang 0.0 mm^2). Strength and finish trade-offs need human judgement. |

## sliding_fit_set.stl - WARNING

| Check | Kind | Status | Detail |
|---|---|---|---|
| mesh_size | exact | PASS | 26940 faces, 13488 vertices |
| watertight | exact | PASS | is_watertight=True; open (boundary) edges=0 |
| edge_manifold | exact | PASS | edges shared by >2 faces: 0; by 1 face: 0 |
| degenerate_faces | exact | PASS | 0 zero-area faces |
| normal_consistency | exact | PASS | winding consistent=True; signed volume 16895.374 (outward normals) |
| connected_components | exact | REVIEW | 9 connected component(s) (several bodies in one file; confirm intended) |
| mesh_bbox | measured | PASS | mesh bbox 120.000 x 61.250 x 9.500 mm; max deviation from B-rep 0.0000 mm |
| mesh_volume | measured | PASS | mesh volume 16895.374 mm^3; tessellation error vs B-rep 0.0001 % (B-rep 16895.365) |
| build_volume | exact | PASS | extents 120.0x61.2x9.5 mm vs configured 256x256x256 mm (Bambu Lab P1S (configured, not verified against the real printer)) |
| thin_walls | heuristic | PASS | sampled local thickness (n=3000): min 0.41 mm, 1st percentile 3.00 mm; limit 0.8 mm (2 x assumed 0.4 mm nozzle). Random sampling can miss thin features. |
| overhangs | heuristic | WARNING | 1151.5 mm^2 (9.2% of surface) steeper than 45 deg from vertical; 1151.5 mm^2 near-horizontal (bridges) |
| support_need | heuristic | REVIEW | supports MAY be needed; a face-normal heuristic cannot separate bridgeable spans from true overhangs; confirm in slicer preview |
| orientation | manual | REVIEW | modelled orientation: overhang 1151.5 mm^2, bed contact 1872.0 mm^2, height 9.5 mm; heuristic best of 6 axis orientations: +Z (overhang 1151.5 mm^2). Strength and finish trade-offs need human judgement. |

## slot_plate.stl - REVIEW

| Check | Kind | Status | Detail |
|---|---|---|---|
| mesh_size | exact | PASS | 26876 faces, 13424 vertices |
| watertight | exact | PASS | is_watertight=True; open (boundary) edges=0 |
| edge_manifold | exact | PASS | edges shared by >2 faces: 0; by 1 face: 0 |
| degenerate_faces | exact | PASS | 0 zero-area faces |
| normal_consistency | exact | PASS | winding consistent=True; signed volume 33292.284 (outward normals) |
| connected_components | exact | PASS | 1 connected component(s) |
| mesh_bbox | measured | PASS | mesh bbox 150.000 x 24.000 x 10.000 mm; max deviation from B-rep 0.0000 mm |
| mesh_volume | measured | PASS | mesh volume 33292.284 mm^3; tessellation error vs B-rep 0.0000 % (B-rep 33292.274) |
| build_volume | exact | PASS | extents 150.0x24.0x10.0 mm vs configured 256x256x256 mm (Bambu Lab P1S (configured, not verified against the real printer)) |
| thin_walls | heuristic | PASS | sampled local thickness (n=3000): min 0.02 mm, 1st percentile 6.95 mm; limit 0.8 mm (2 x assumed 0.4 mm nozzle). Random sampling can miss thin features. |
| overhangs | heuristic | PASS | no down-facing faces beyond the limit in the modelled orientation |
| support_need | heuristic | PASS | supports not indicated for the modelled orientation (face-normal heuristic) |
| orientation | manual | REVIEW | modelled orientation: overhang 0.0 mm^2, bed contact 3330.0 mm^2, height 10.0 mm; heuristic best of 6 axis orientations: +Z (overhang 0.0 mm^2). Strength and finish trade-offs need human judgement. |

## slot_tab_strip.stl - REVIEW

| Check | Kind | Status | Detail |
|---|---|---|---|
| mesh_size | exact | PASS | 140 faces, 72 vertices |
| watertight | exact | PASS | is_watertight=True; open (boundary) edges=0 |
| edge_manifold | exact | PASS | edges shared by >2 faces: 0; by 1 face: 0 |
| degenerate_faces | exact | PASS | 0 zero-area faces |
| normal_consistency | exact | PASS | winding consistent=True; signed volume 3720.000 (outward normals) |
| connected_components | exact | PASS | 1 connected component(s) |
| mesh_bbox | measured | PASS | mesh bbox 150.000 x 6.000 x 10.000 mm; max deviation from B-rep 0.0000 mm |
| mesh_volume | measured | PASS | mesh volume 3720.000 mm^3; tessellation error vs B-rep 0.0000 % (B-rep 3720.000) |
| build_volume | exact | PASS | extents 150.0x6.0x10.0 mm vs configured 256x256x256 mm (Bambu Lab P1S (configured, not verified against the real printer)) |
| thin_walls | heuristic | PASS | sampled local thickness (n=3000): min 2.00 mm, 1st percentile 2.00 mm; limit 0.8 mm (2 x assumed 0.4 mm nozzle). Random sampling can miss thin features. |
| overhangs | heuristic | PASS | no down-facing faces beyond the limit in the modelled orientation |
| support_need | heuristic | PASS | supports not indicated for the modelled orientation (face-normal heuristic) |
| orientation | manual | REVIEW | modelled orientation: overhang 0.0 mm^2, bed contact 900.0 mm^2, height 10.0 mm; heuristic best of 6 axis orientations: +Z (overhang 0.0 mm^2). Strength and finish trade-offs need human judgement. |

## wall_thickness_test.stl - WARNING

| Check | Kind | Status | Detail |
|---|---|---|---|
| mesh_size | exact | PASS | 140 faces, 72 vertices |
| watertight | exact | PASS | is_watertight=True; open (boundary) edges=0 |
| edge_manifold | exact | PASS | edges shared by >2 faces: 0; by 1 face: 0 |
| degenerate_faces | exact | PASS | 0 zero-area faces |
| normal_consistency | exact | PASS | winding consistent=True; signed volume 4930.000 (outward normals) |
| connected_components | exact | PASS | 1 connected component(s) |
| mesh_bbox | measured | PASS | mesh bbox 46.000 x 28.000 x 16.490 mm; max deviation from B-rep 0.0000 mm |
| mesh_volume | measured | PASS | mesh volume 4930.000 mm^3; tessellation error vs B-rep 0.0000 % (B-rep 4930.000) |
| build_volume | exact | PASS | extents 46.0x28.0x16.5 mm vs configured 256x256x256 mm (Bambu Lab P1S (configured, not verified against the real printer)) |
| thin_walls | heuristic | WARNING | sampled local thickness (n=3000): min 0.40 mm, 1st percentile 0.40 mm; limit 0.8 mm (2 x assumed 0.4 mm nozzle). Random sampling can miss thin features. |
| overhangs | heuristic | PASS | no down-facing faces beyond the limit in the modelled orientation |
| support_need | heuristic | PASS | supports not indicated for the modelled orientation (face-normal heuristic) |
| orientation | manual | REVIEW | modelled orientation: overhang 0.0 mm^2, bed contact 1288.0 mm^2, height 16.5 mm; heuristic best of 6 axis orientations: +Z (overhang 0.0 mm^2). Strength and finish trade-offs need human judgement. |

## enclosure_assembly - SKIPPED

| Check | Kind | Status | Detail |
|---|---|---|---|
| enclosure_checks | exact | SKIPPED | enclosure_params.json or base/lid/pcb STEP files not present in outputs/calibration |
