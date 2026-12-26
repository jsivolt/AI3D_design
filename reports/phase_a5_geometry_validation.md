# Phase A5 – Geometry Validation Engine Report

Implementation: `src/ai_cad/validation/{result,brep,mesh,printability,runner}.py`. Outputs: `outputs/validation.json`, `outputs/validation.md`.

## Check categories (each check carries a *kind*)
- **exact** (B-rep/OCC): validity, solid count, tight bbox (`BRepBndLib.AddOptimal`, because OCC's default bbox is padded up to 0.05 mm on curved faces), volume, empty-solid detection, pairwise intersection volume, PCB-to-wall/lid clearance, standoff seating, mount-hole alignment, wall thickness.
- **measured** (mesh, trimesh): watertight, edge manifoldness, degenerate faces, normal consistency/winding, connected components, bbox, volume, mesh-vs-B-rep volume error.
- **heuristic**: P1S build-volume fit (config 256×256×256 – assumption), thin-structure sampling (ray casting; 1st percentile decides), overhang area (face-normal >45°), support need, orientation.
- **manual**: anything not reliably automatable → **REVIEW**, never PASS (real-PCB hole fit, real connector opening, orientation, support need).

Statuses: PASS / WARNING / FAIL / REVIEW / SKIPPED; overall = worst (FAIL > WARNING > REVIEW > PASS).

## Results on the enclosure (`outputs/`)
PASS 77, WARNING 1, FAIL 0, REVIEW 5, SKIPPED 1 (printability of mock PCB).
- No interference: base/lid, base/PCB, lid/PCB (intersection volume 0).
- PCB lateral clearance 1.243 mm; PCB–lid 16.444 mm; PCB seated on standoffs; 4 holes coaxial with pilot holes.
- Mesh volume error 0.003 % (base), 0.0005 % (lid); all meshes watertight.
- **WARNING**: base has 24 mm² near-horizontal overhang = roof of the 12×2 mm USB opening (a short bridge). Correct detection.
- Thin-wall ray sampling shows grazing-edge minima (0.03–0.34 mm); using the 1st percentile avoids false alarms; exact wall measurement gives 2.000 mm.

## Calibration directory
`python -m ai_cad validate --input outputs/calibration`: 120 PASS, 3 WARNING, 0 FAIL, 10 REVIEW (warnings are expected: thin test walls and bridges).

## Fault detection (tests)
`tests/test_validation.py` and `tests/test_enclosure.py` confirm detection of: interference when a part is moved, invalid B-rep, empty shape, open (non-watertight) mesh, inverted normals, multiple components (REVIEW), corrupt files, and the build-volume/overhang heuristics. CLI returns exit code 4 on FAIL.

## Limits
Overhang/support/orientation are heuristics; true support need must be confirmed in the slicer (A7 slicing showed none needed with the default profile).
