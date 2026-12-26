# Validation report

- Tool: ai_cad 0.1.0
- Generated (UTC): 2026-12-26T20:23:28+00:00
- Input: `projects/example_enclosure/revisions/.tmp_rev_001_4041057/models`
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
| assembly.step | PASS | 6 | 0 | 0 | 0 | 0 |
| base.step | PASS | 6 | 0 | 0 | 0 | 0 |
| lid.step | PASS | 6 | 0 | 0 | 0 | 0 |
| lid_assembly_pose.step | PASS | 6 | 0 | 0 | 0 | 0 |
| pcb_mock.step | PASS | 6 | 0 | 0 | 0 | 0 |
| base.stl | WARNING | 10 | 1 | 0 | 2 | 0 |
| lid.stl | REVIEW | 12 | 0 | 0 | 1 | 0 |
| pcb_mock.stl | PASS | 8 | 0 | 0 | 0 | 1 |
| enclosure_assembly | REVIEW | 17 | 0 | 0 | 2 | 0 |

## assembly.step - PASS

| Check | Kind | Status | Detail |
|---|---|---|---|
| step_import | exact | PASS | STEP imported |
| brep_valid | exact | PASS | OCC BRepCheck_Analyzer valid |
| solid_count | exact | PASS | 3 solid(s) |
| bbox | exact | PASS | bbox 60.000 x 80.000 x 30.000 mm |
| volume | exact | PASS | volume 40157.595 mm^3 |
| internal_voids | exact | PASS | no enclosed internal voids |

## base.step - PASS

| Check | Kind | Status | Detail |
|---|---|---|---|
| step_import | exact | PASS | STEP imported |
| brep_valid | exact | PASS | OCC BRepCheck_Analyzer valid |
| solid_count | exact | PASS | 1 solid(s) |
| bbox | exact | PASS | bbox 60.000 x 80.000 x 28.000 mm |
| volume | exact | PASS | volume 24330.872 mm^3 |
| internal_voids | exact | PASS | no enclosed internal voids |

## lid.step - PASS

| Check | Kind | Status | Detail |
|---|---|---|---|
| step_import | exact | PASS | STEP imported |
| brep_valid | exact | PASS | OCC BRepCheck_Analyzer valid |
| solid_count | exact | PASS | 1 solid(s) |
| bbox | exact | PASS | bbox 60.000 x 80.000 x 5.000 mm |
| volume | exact | PASS | volume 10278.196 mm^3 |
| internal_voids | exact | PASS | no enclosed internal voids |

## lid_assembly_pose.step - PASS

| Check | Kind | Status | Detail |
|---|---|---|---|
| step_import | exact | PASS | STEP imported |
| brep_valid | exact | PASS | OCC BRepCheck_Analyzer valid |
| solid_count | exact | PASS | 1 solid(s) |
| bbox | exact | PASS | bbox 60.000 x 80.000 x 5.000 mm |
| volume | exact | PASS | volume 10278.196 mm^3 |
| internal_voids | exact | PASS | no enclosed internal voids |

## pcb_mock.step - PASS

| Check | Kind | Status | Detail |
|---|---|---|---|
| step_import | exact | PASS | STEP imported |
| brep_valid | exact | PASS | OCC BRepCheck_Analyzer valid |
| solid_count | exact | PASS | 1 solid(s) |
| bbox | exact | PASS | bbox 50.000 x 70.000 x 1.600 mm |
| volume | exact | PASS | volume 5548.528 mm^3 |
| internal_voids | exact | PASS | no enclosed internal voids |

## base.stl - WARNING

| Check | Kind | Status | Detail |
|---|---|---|---|
| mesh_size | exact | PASS | 7120 faces, 3560 vertices |
| watertight | exact | PASS | is_watertight=True; open (boundary) edges=0 |
| edge_manifold | exact | PASS | edges shared by >2 faces: 0; by 1 face: 0 |
| degenerate_faces | exact | PASS | 0 zero-area faces |
| normal_consistency | exact | PASS | winding consistent=True; signed volume 24330.170 (outward normals) |
| connected_components | exact | PASS | 1 connected component(s) |
| mesh_bbox | measured | PASS | mesh bbox 60.000 x 80.000 x 28.000 mm; max deviation from B-rep 0.0000 mm |
| mesh_volume | measured | PASS | mesh volume 24330.170 mm^3; tessellation error vs B-rep 0.0029 % (B-rep 24330.872) |
| build_volume | exact | PASS | extents 60.0x80.0x28.0 mm vs configured 256x256x256 mm (Bambu Lab P1S (configured, not verified against the real printer)) |
| thin_walls | heuristic | PASS | sampled local thickness (n=3000): min 0.34 mm, 1st percentile 0.86 mm; limit 0.8 mm (2 x assumed 0.4 mm nozzle). Random sampling can miss thin features; very small minima usually come from rays grazing edges, so the 1st percentile decides the status. |
| overhangs | heuristic | WARNING | 24.0 mm^2 (0.1% of surface) steeper than 45 deg from vertical; 24.0 mm^2 near-horizontal (bridges) |
| support_need | heuristic | REVIEW | supports MAY be needed; a face-normal heuristic cannot separate bridgeable spans from true overhangs; confirm in slicer preview |
| orientation | manual | REVIEW | modelled orientation: overhang 24.0 mm^2, bed contact 4792.3 mm^2, height 28.0 mm; heuristic best of 6 axis orientations: +Z (overhang 24.0 mm^2). Strength and finish trade-offs need human judgement. |

## lid.stl - REVIEW

| Check | Kind | Status | Detail |
|---|---|---|---|
| mesh_size | exact | PASS | 4928 faces, 2456 vertices |
| watertight | exact | PASS | is_watertight=True; open (boundary) edges=0 |
| edge_manifold | exact | PASS | edges shared by >2 faces: 0; by 1 face: 0 |
| degenerate_faces | exact | PASS | 0 zero-area faces |
| normal_consistency | exact | PASS | winding consistent=True; signed volume 10278.245 (outward normals) |
| connected_components | exact | PASS | 1 connected component(s) |
| mesh_bbox | measured | PASS | mesh bbox 60.000 x 80.000 x 5.000 mm; max deviation from B-rep 0.0000 mm |
| mesh_volume | measured | PASS | mesh volume 10278.245 mm^3; tessellation error vs B-rep 0.0005 % (B-rep 10278.196) |
| build_volume | exact | PASS | extents 60.0x80.0x5.0 mm vs configured 256x256x256 mm (Bambu Lab P1S (configured, not verified against the real printer)) |
| thin_walls | heuristic | PASS | sampled local thickness (n=3000): min 0.03 mm, 1st percentile 1.50 mm; limit 0.8 mm (2 x assumed 0.4 mm nozzle). Random sampling can miss thin features; very small minima usually come from rays grazing edges, so the 1st percentile decides the status. |
| overhangs | heuristic | PASS | no down-facing faces beyond the limit in the modelled orientation |
| support_need | heuristic | PASS | supports not indicated for the modelled orientation (face-normal heuristic) |
| orientation | manual | REVIEW | modelled orientation: overhang 0.0 mm^2, bed contact 4600.8 mm^2, height 5.0 mm; heuristic best of 6 axis orientations: +Z (overhang 0.0 mm^2). Strength and finish trade-offs need human judgement. |

## pcb_mock.stl - PASS

| Check | Kind | Status | Detail |
|---|---|---|---|
| mesh_size | exact | PASS | 2044 faces, 1016 vertices |
| watertight | exact | PASS | is_watertight=True; open (boundary) edges=0 |
| edge_manifold | exact | PASS | edges shared by >2 faces: 0; by 1 face: 0 |
| degenerate_faces | exact | PASS | 0 zero-area faces |
| normal_consistency | exact | PASS | winding consistent=True; signed volume 5548.551 (outward normals) |
| connected_components | exact | PASS | 1 connected component(s) |
| mesh_bbox | measured | PASS | mesh bbox 50.000 x 70.000 x 1.600 mm; max deviation from B-rep 0.0000 mm |
| mesh_volume | measured | PASS | mesh volume 5548.551 mm^3; tessellation error vs B-rep 0.0004 % (B-rep 5548.528) |
| printability | exact | SKIPPED | mock part is not printed |

## enclosure_assembly - REVIEW

| Check | Kind | Status | Detail |
|---|---|---|---|
| interference_base_lid | exact | PASS | no interference (intersection volume 0) |
| interference_base_pcb | exact | PASS | no interference (intersection volume 0) |
| interference_lid_pcb | exact | PASS | no interference (intersection volume 0) |
| pcb_lateral_clearance | exact | PASS | min PCB-to-wall/boss distance in PCB plane: 1.243 mm (threshold 0.3) |
| pcb_lid_clearance | exact | PASS | min PCB-to-lid distance: 16.444 mm |
| pcb_standoff_seating | exact | PASS | PCB underside z=7.000, standoff top z=7.000 |
| lid_lip_clearance | exact | PASS | measured lid-lip to base gap 0.300 mm (configured assembly_clearance 0.300) |
| pcb_mount_hole_alignment | exact | PASS | 4 PCB holes coaxial with M3 pilot holes in standoffs (point-probe test) |
| mount_hole_vs_real_pcb | manual | REVIEW | PCB is a mock; hole pattern must be re-checked against the real board before printing |
| lid_screw_alignment | exact | PASS | lid clearance holes coaxial with base boss pilot holes |
| usb_opening_present | exact | PASS | front-wall opening present at configured position |
| usb_opening_vs_real_connector | manual | REVIEW | opening size/position is a placeholder; check against the real connector and PCB |
| vent_slots_present | exact | PASS | 5 vent slots open through the lid |
| thickness_wall_left(-X) | measured | PASS | ray-measured 2.000 mm vs configured 2.000 mm |
| thickness_wall_right(+X) | measured | PASS | ray-measured 2.000 mm vs configured 2.000 mm |
| thickness_wall_front(-Y) | measured | PASS | ray-measured 2.000 mm vs configured 2.000 mm |
| thickness_wall_back(+Y) | measured | PASS | ray-measured 2.000 mm vs configured 2.000 mm |
| thickness_floor | measured | PASS | ray-measured 2.000 mm vs configured 2.000 mm |
| thickness_lid_plate | measured | PASS | ray-measured 2.000 mm vs configured 2.000 mm |

## Assembly checks

- PASS: no_interference base/lid: intersection volume 0.0000 mm3
- PASS: no_interference base/pcb_mock: intersection volume 0.0000 mm3
- PASS: no_interference lid/pcb_mock: intersection volume 0.0000 mm3
- PASS: interference */*: no overlapping instance pairs
