# Validation report

- Tool: ai_cad 0.1.0
- Generated (UTC): 2026-12-26T23:07:12+00:00
- Input: `/home/sihot/AI3D_design/outputs/phase_c/projects/plate_demo/revisions/.tmp_rev_002_4166276/models`
- Printer profile: Bambu Lab P1S (configured, not verified against the real printer), build volume [256.0, 256.0, 256.0], nozzle 0.4 mm (assumed)
- **Overall: REVIEW**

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
| mounting_plate.step | PASS | 6 | 0 | 0 | 0 | 0 |
| mounting_plate.stl | REVIEW | 12 | 0 | 0 | 1 | 0 |
| enclosure_assembly | SKIPPED | 0 | 0 | 0 | 0 | 1 |

## mounting_plate.step - PASS

| Check | Kind | Status | Detail |
|---|---|---|---|
| step_import | exact | PASS | STEP imported |
| brep_valid | exact | PASS | OCC BRepCheck_Analyzer valid |
| solid_count | exact | PASS | 1 solid(s) |
| bbox | exact | PASS | bbox 80.000 x 100.000 x 1.680 mm |
| volume | exact | PASS | volume 13366.009 mm^3 |
| internal_voids | exact | PASS | no enclosed internal voids |

## mounting_plate.stl - REVIEW

| Check | Kind | Status | Detail |
|---|---|---|---|
| mesh_size | exact | PASS | 2556 faces, 1272 vertices |
| watertight | exact | PASS | is_watertight=True; open (boundary) edges=0 |
| edge_manifold | exact | PASS | edges shared by >2 faces: 0; by 1 face: 0 |
| degenerate_faces | exact | PASS | 0 zero-area faces |
| normal_consistency | exact | PASS | winding consistent=True; signed volume 13366.014 (outward normals) |
| connected_components | exact | PASS | 1 connected component(s) |
| mesh_bbox | measured | PASS | mesh bbox 80.000 x 100.000 x 1.680 mm; max deviation from B-rep 0.0000 mm |
| mesh_volume | measured | PASS | mesh volume 13366.014 mm^3; tessellation error vs B-rep 0.0000 % (B-rep 13366.009) |
| build_volume | exact | PASS | extents 80.0x100.0x1.7 mm vs configured 256x256x256 mm (Bambu Lab P1S (configured, not verified against the real printer)) |
| thin_walls | heuristic | PASS | sampled local thickness (n=3000): min 1.68 mm, 1st percentile 1.68 mm; limit 0.8 mm (2 x assumed 0.4 mm nozzle). Random sampling can miss thin features; very small minima usually come from rays grazing edges, so the 1st percentile decides the status. |
| overhangs | heuristic | PASS | no down-facing faces beyond the limit in the modelled orientation |
| support_need | heuristic | PASS | supports not indicated for the modelled orientation (face-normal heuristic) |
| orientation | manual | REVIEW | modelled orientation: overhang 0.0 mm^2, bed contact 7956.0 mm^2, height 1.7 mm; heuristic best of 6 axis orientations: +Z (overhang 0.0 mm^2). Strength and finish trade-offs need human judgement. |

## enclosure_assembly - SKIPPED

| Check | Kind | Status | Detail |
|---|---|---|---|
| enclosure_checks | exact | SKIPPED | enclosure_params.json or base/lid/pcb STEP files not present in /home/sihot/AI3D_design/outputs/phase_c/projects/plate_demo/revisions/.tmp_rev_002_4166276/models |
