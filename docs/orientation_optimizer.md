# Print orientation optimizer

```python
from ai_cad.validation.orientation import optimize_orientation, export_oriented
result = optimize_orientation(part, printer_profile, material_profile, max_candidates=6)
result.recommended, result.candidates   # rank, cost, scores, 4x4 transform per candidate
```

Stage 1 (geometry screening) evaluates the six axis orientations, optional user orientations (`user_orientations=["+X"]`), optional ±15/30° tilts (`angle_search=True`), critical surfaces and a load direction. Scores: build-volume feasibility, first-layer contact, overhang area, support estimate, height, bridge risk, critical surface and load penalties.

Stage 2 (optional) slices the top `slice_top` (≤3) candidates with the real Bambu Studio CLI when `slicer`, a `ProfileSet` and `output_dir` are given.

The original part and assembly coordinates are never modified; `export_oriented` writes a separate oriented STL/STEP. Rankings are heuristic; a nominal profile is flagged when no printer profile is given.

CLI: `python -m ai_cad orient --input part.stl [--slice-top 3]`.
