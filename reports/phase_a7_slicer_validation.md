# Phase A7 – Model Preview & Slicer Compatibility

**No job was sent to any printer; slicing was offline CLI only.**

## Software
- Bambu Studio **02.08.02.61** (CLI, `~/.local/bin` wrapper). OrcaSlicer: not installed. OpenSCAD 2021.01.
- Profiles (read-only copies from `~/printerbot/profiles/generated`): machine Bambu Lab P1S 0.4 nozzle, process `0.20mm Standard @BBL X1C`, filament Bambu PLA Basic. Process settings: `enable_support=0`, 2 wall loops, 15 % infill, printable height 250. Separate `--datadir` in `outputs/slicer/_datadir`. These are assumed profiles, not a confirmed machine config.

## Previews (`outputs/previews/`, numpy z-buffer rasteriser, headless)
assembly_iso, assembly_iso_transparent_lid, exploded_iso, top_view, top_view_lid_removed, side_front_view, side_right_view, section_y0, section_z14. (VTK offscreen crashed without X; matplotlib 3D showed depth-sort artifacts.)

## Import & units
- Slicer CLI **rejects STEP** (rc 250 "Unknown file format"); it accepts STL/OBJ/AMF/GLTF/FBX/3MF. Use STL for slicing; STEP stays the CAD interchange format.
- STL import succeeded for base and lid. G-code outer-wall extents 59.58×79.58×27.8 (base) and 59.58×79.58×4.8 (lid) = model size minus half a 0.42 mm line width → units are mm.
- OpenSCAD imported `base.stl` and re-exported: 60×80×28, watertight, volume 24 330.18 mm³ (matches B-rep).

## Slicing results
| Part | Status | Filament | Time | Triangles |
|---|---|---|---|---|
| base | success | 28.32 g (9344 mm) | ≈ 43 m 22 s (2603 s) | 7120 |
| lid | success | 11.53 g | ≈ 22 m 52 s (1372 s) | – |
| base, `enable_support=1` | success | identical to base | identical | – |

Support: identical time/weight with supports on → none generated/needed in this orientation. G-code still lists short "Bridge" and "Floating vertical shell" features (USB opening roof, etc.); human preview in the GUI is advised (REVIEW stays). Whole slicing ≈ 5 s, ~127 MB RSS. Artifacts: `outputs/slicer/{base,lid,base_support}/` (3mf, gcode, result.json, log); summary `outputs/a7_slicer_results.json`.

## Follow-up integration
Phase B: wrap `scripts/a7_slicer_run.sh` / `a7_slicer_parse.py` in a Python module; compare against OrcaSlicer if installed; feed support/time/weight into the validation report. Do not auto-start prints.
