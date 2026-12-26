# FDM printability analysis

`ai_cad.validation.fdm` slices the mesh into layer cross-sections (shapely) for a chosen orientation, layer height and line width and compares consecutive layers.

Detected: overhang area/angle, bridges (unsupported spans), unsupported islands (a layer region with no footprint below), thin features and narrow gaps (relative to line width), small contact area, first-layer footprint, tall slender columns, potential support regions, effective build-volume fit.

Each finding carries `method=HEURISTIC` (confidence ≤ 0.7), the nozzle/layer/line-width inputs and the evidence (layer index, area, location). The support risk rating is derived from the unsupported area fraction.

This is a prediction from CAD geometry only. The slicer decides the real support and bridge paths; only a print confirms quality. Use `python -m ai_cad printability --input part.stl [--orient +Z]`.
