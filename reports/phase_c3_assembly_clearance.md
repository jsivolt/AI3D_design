# Phase C3 – Advanced assembly & clearance analysis

Module `validation/assembly.py` on top of the B4 `Assembly` (`docs/assembly_clearance.md`). Results below come from `tests/test_c3_assembly.py` (13 tests, real OCC geometry) and the C11 integration tests.

| Capability | Verification (real execution) |
|---|---|
| State CLEARANCE / TOUCHING / INTERFERENCE / UNKNOWN with exact distance | `test_clearance_state_and_distance`, `test_touching_is_not_interference` (face contact is not interference) |
| Exact interference volume + local region (bbox/centroid) | `test_interference_volume_and_region`; C11 PCB-in-enclosure case: a PCB box moved 8 mm into the enclosure block is FAIL, the same PCB at z=30 passes |
| Intended press fit (bounded interference) → WARNING not FAIL | `test_designed_interference_fit_is_warning_not_fail` |
| Required clearance / forbidden touch / contact outside permitted region | `test_required_clearance_and_forbidden_touch`, `test_contact_outside_permitted_region_warns`; unknown instance names raise `AssemblyError` |
| Cylinder in hole: radial gap, axis offset, engagement; screw in mounting hole with offset axis | `test_cylinder_in_hole_fit`, `test_fit_negative_cases`, `test_screw_in_mounting_hole_offset_axis` |
| Tolerance band nominal / worst-case / best-case | `tolerance_band`; deviations come from the material profile and are ASSUMED unless measured |
| Straight insertion path: nominal pose is clear but the path collides | `test_linear_path_detects_collision_missed_by_nominal_pose` |
| Free path; swept bounding-box overlap without exact hit → REVIEW | `test_linear_path_free_and_swept_bbox_review` |
| Connector envelope vs opening + plug/cable space | `test_connector_plug_path` |

## Path-check accuracy statement
`check_linear_path` samples poses at `step` (default 0.5 mm) along the path; sampling step, number of poses and “collisions between samples may be missed” are written into every path finding. It is not a motion solver.

## Not verified
Real connector/PCB dimensions (hardware library values are assumed/unverified), lid/base snap or screw behaviour under load, and printed-part deviations (calibration PENDING).
