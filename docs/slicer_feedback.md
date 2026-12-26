# Slicer feedback and toolpath validation

`ai_cad.validation.toolpath` parses G-code / 3MF produced by the offline `BambuSlicer` (B6) and cross-checks it with the CAD model.

* `parse_gcode`: G90/G91, M82/M83, G92, G0/G1/G2/G3 arcs, extrusion vs travel vs retraction, layers, Z heights, `; FEATURE:` blocks. Printer start/end sections (`MACHINE_START_GCODE_END` / `MACHINE_END_GCODE_START`) and Custom/Skirt/Flush features are excluded from the model extents so homing, nozzle wipe and purge moves are never treated as part out-of-bounds.
* `check_integrity`: file presence, completeness markers, 3MF zip validity.
* `cross_check`: toolpath extents vs CAD bounds and the effective build volume, empty layers, first-layer path, support/bridge/floating-shell markers vs CAD predictions, slicer warnings from the log, thin walls possibly lost.
* `feedback_from_slice_result(result, ctx, mesh_bounds, cad_findings)` returns `(stats, findings)`.

Unknown markers or formats are REVIEW. Everything is offline; no printer is contacted. CLI: `python -m ai_cad toolpath --gcode f.gcode [--mesh m.stl --threemf f.3mf --log slice.log]`.
