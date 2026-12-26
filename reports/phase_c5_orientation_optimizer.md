# Phase C5 – Automatic print-orientation optimizer

Module `validation/orientation.py` (`docs/orientation_optimizer.md`). `optimize_orientation(part, printer_profile, material_profile, max_candidates=6, ...)`.

* Stage 1: six axis orientations (+ user-specified, + optional ±15°/30° tilts); each is scored with the C4 layer analysis (build feasibility, first-layer contact, overhang/bridge area, support estimate, height, critical surface, load direction). Returns rank, cost, 4×4 transform, sub-scores, reasons and the oriented model on request (`export_oriented`).
* Stage 2: if a slicer + `ProfileSet` + output dir are supplied, the top `slice_top` (≤3, default 0 in CLI) are really sliced offline and the slice data are attached.
* Original design/assembly coordinates are never modified (tested).

## Real run – L-bracket template (`reports/data/c12_orientation_l_bracket.json`)
Ranking (lower cost better): 1 `bottom=-Z (as modelled)` (-0.855), 2 `bottom=-X` (-0.651), 3/4 `-Y`/`+Y` (-0.112), 5 `+Z` (4.78, upside down), 6 worst last. Top-2 sliced with Bambu Studio 02.08.02.61:
| Orientation | Est. print time | Filament | Support detected |
|---|---|---|---|
| -Z (as modelled) | 1207.7 s | 4.41 g | no |
| -X | 1382.1 s | 4.42 g | no |
The geometry ranking agrees with the slice time ranking here (shorter time for the recommended orientation); this is one data point, not a validation of the scoring model. Time/filament are slicer estimates, not measured prints.

Orientation time per template (stage 1, 6 candidates): 1.3–10.5 s p50 (see C11); the stage-1 cost for the enclosure base is the largest.

## Limits
Scores are heuristic; strength anisotropy and surface quality are not modelled beyond the user-supplied critical normals/load direction; no physical comparison print exists.
