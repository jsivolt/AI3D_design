# Wall thickness analysis

`ai_cad.validation.thickness` combines:

1. Surface sampling on the mesh with normals (surface-area weighted, adaptively refined near suspected thin spots).
2. Inward ray casting through a spatial index; the hit distance is the local thickness.
3. Edge filtering: samples closer than a small distance to sharp edges are down-weighted/flagged so knife-edges and mesh-edge artefacts are not reported as walls.
4. Region clustering: thin samples are grouped into regions with a location (centroid, bounding box) and area.

Output: min, mean, P01/P05/P50, thin-region list (location + size), per-face colour data for previews, sampling resolution and ray-hit fraction.

## Rules
* FAIL: thickness below 0.9 × extrusion line width.
* WARNING: below the material rule `min_wall` (default 0.84 mm for 0.42 mm lines).
* Percentiles are reported for context only; a single thin region always yields its own finding, so percentiles cannot hide a local defect.
* REVIEW when the sampling is coarse, the mesh is not watertight, or too few rays hit.

## Limits
Sampling-based (MEASURED): very small features below the sampling resolution can be missed; the resolution is printed in each report. Thin regions near curved fillets can be over-estimated on coarse meshes.

CLI: `python -m ai_cad thickness --input part.stl`.
