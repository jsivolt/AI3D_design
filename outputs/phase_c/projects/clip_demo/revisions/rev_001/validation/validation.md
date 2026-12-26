# Validation report

- Tool: ai_cad 0.1.0
- Generated (UTC): 2026-12-26T23:06:47+00:00
- Input: `outputs/phase_c/projects/clip_demo/revisions/.tmp_rev_001_4165851/models`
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
| cable_clip.step | PASS | 6 | 0 | 0 | 0 | 0 |
| cable_clip.stl | WARNING | 9 | 2 | 0 | 2 | 0 |
| enclosure_assembly | SKIPPED | 0 | 0 | 0 | 0 | 1 |

## cable_clip.step - PASS

| Check | Kind | Status | Detail |
|---|---|---|---|
| step_import | exact | PASS | STEP imported |
| brep_valid | exact | PASS | OCC BRepCheck_Analyzer valid |
| solid_count | exact | PASS | 1 solid(s) |
| bbox | exact | PASS | bbox 30.000 x 8.000 x 11.033 mm |
| volume | exact | PASS | volume 802.537 mm^3 |
| internal_voids | exact | PASS | no enclosed internal voids |

## cable_clip.stl - WARNING

| Check | Kind | Status | Detail |
|---|---|---|---|
| mesh_size | exact | PASS | 1776 faces, 886 vertices |
| watertight | exact | PASS | is_watertight=True; open (boundary) edges=0 |
| edge_manifold | exact | PASS | edges shared by >2 faces: 0; by 1 face: 0 |
| degenerate_faces | exact | PASS | 0 zero-area faces |
| normal_consistency | exact | PASS | winding consistent=True; signed volume 802.467 (outward normals) |
| connected_components | exact | PASS | 1 connected component(s) |
| mesh_bbox | measured | PASS | mesh bbox 30.000 x 8.000 x 11.033 mm; max deviation from B-rep 0.0000 mm |
| mesh_volume | measured | PASS | mesh volume 802.467 mm^3; tessellation error vs B-rep 0.0087 % (B-rep 802.537) |
| build_volume | exact | PASS | extents 30.0x8.0x11.0 mm vs configured 256x256x256 mm (Bambu Lab P1S (configured, not verified against the real printer)) |
| thin_walls | heuristic | WARNING | sampled local thickness (n=3000): min 0.01 mm, 1st percentile 0.53 mm; limit 0.8 mm (2 x assumed 0.4 mm nozzle). Random sampling can miss thin features; very small minima usually come from rays grazing edges, so the 1st percentile decides the status. |
| overhangs | heuristic | WARNING | 26.4 mm^2 (2.5% of surface) steeper than 45 deg from vertical; 0.0 mm^2 near-horizontal (bridges) |
| support_need | heuristic | REVIEW | supports MAY be needed; a face-normal heuristic cannot separate bridgeable spans from true overhangs; confirm in slicer preview |
| orientation | manual | REVIEW | modelled orientation: overhang 26.4 mm^2, bed contact 221.8 mm^2, height 11.0 mm; heuristic best of 6 axis orientations: +Z (overhang 26.4 mm^2). Strength and finish trade-offs need human judgement. |

## enclosure_assembly - SKIPPED

| Check | Kind | Status | Detail |
|---|---|---|---|
| enclosure_checks | exact | SKIPPED | enclosure_params.json or base/lid/pcb STEP files not present in outputs/phase_c/projects/clip_demo/revisions/.tmp_rev_001_4165851/models |
