# Phase C2 – Advanced wall-thickness analysis

Module `validation/thickness.py` (`docs/wall_thickness_analysis.md`). Method stack: (1) B-rep opposite-face pair measurement (exact), (2) surface-area sampling with normals, (3) inward mesh ray casting (spatial index), (4) adaptive refinement around thin hits, (5) sharp-edge / grazing-ray filtering, (6) region clustering with location and area. Output per part: min, mean, P01/P05/P50, region list, per-face colour map, sampling spacing, unconfirmed-sample list and limitations.

## Accuracy against analytic fixtures (`validation/fixtures.py`, real run, `reports/data/c12_thickness_accuracy.json`)

| Fixture | Analytic min (mm) | Measured min (mm) | B-rep min | Abs error (mm) | Thin regions (<0.84 mm) | Time (s) |
|---|---|---|---|---|---|---|
| uniform 2 mm shell | 2.0 | 2.0000 | 2.0 | 0.0000 | 0 (correct) | 0.44 |
| stepped plate 0.4–2.4 | 0.4 | 0.4000 | 0.4 | 0.0000 | 2 (0.4 and 0.8 steps) | 2.34 |
| local 0.3 mm floor | 0.3 | 0.3000 | 0.3 | 0.0000 | 1, at the pocket | 0.74 |
| plate with hole 0.5 mm from edge | 0.5 | 0.5005 | **3.0 (missed)** | 0.0005 | 1 at the hole edge | 1.43 |
| thin tube (curved), 0.8 mm | 0.8 | 0.7998 | 0.8 | 0.0002 | 1 | 10.08 |
| wedge 0.4→2.4 | 0.4 | 0.4000 | – | 0.0000 | 1 (thin end) | 2.77 |
| knife edge (prism tip) | 0 | 0.0014 | – | 0.0014 | 46 samples-clusters at the ridge | 1.26 |
| 0.6 mm rib on plate | 0.6 | 0.6000 | 0.6 | 0.0000 | 1 | 1.70 |
| 0.5 mm standoff wall | 0.5 | 0.4998 | 0.5 | 0.0002 | 1 | 3.39 |

* No missed thin feature among the nine fixtures; no false region on the uniform shell.
* The B-rep pair measurement missed the hole-edge margin (reports 3.0 mm); only the mesh stage found it, which is why the stages are combined and the lowest value wins.
* The thin-tube case is the slowest (10 s): curved walls need many refined samples. This exceeds the 5 s quick target only in full mode and for this synthetic case.
* Percentile values are printed but every thin region is its own finding, so a local defect is not hidden by P05/P50 (measured example: for the plate with the 0.5 mm hole margin P01, P05 and P50 are all 3.0 mm while the true minimum is 0.5 mm and the region is still reported).
* Mesh sampling artefacts: sharp-edge samples are listed as `unconfirmed` and, for true knife edges, reported as sharp edges rather than walls. Non-watertight meshes and sparse ray hits give REVIEW.

## Real part results
* Phase A base: 4 thin regions ≈0.335 mm near the corner screw bosses (±28.8, ±38.7, z≈21).
* Phase A lid: 11 regions down to 0.007 mm at the lid-lip relief slivers.
* Cable-clip template: sharp tips of the clip opening (0.011 mm, around (±2.3, 0, 11)) – real wedge tips from the opening cut, not sampling noise (location and geometry agree).
Colour-map previews: `outputs/phase_c/previews/c2_*_thickness.png` (local, not synced).

## Limits
Sampling-based: features smaller than the sampling spacing (reported per run, 0.40–0.89 mm on these fixtures) can be missed; unusual curved geometry may be over/under-estimated by a few percent. Ray casting measures local normal thickness; the manufacturable result is decided by the slicer.

Tests: `tests/test_c2_c4_c5_analysis.py` (thickness part).
