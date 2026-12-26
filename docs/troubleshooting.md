# Troubleshooting

| Symptom | Cause / fix |
|---|---|
| `ModuleNotFoundError: cadquery` | venv not active; use `.venv/bin/python` or reinstall (`uv pip install -e .`) |
| STEP re-import has wrong volume / is a `Shell` | export a shape not produced through `export_step` (CadQuery 2.7 `shell()` quirk). Use `ai_cad.exporters.io.export_step` |
| Bounding box differs by ~0.05 mm after STEP re-import | OCC default bbox is padded on curved faces; compare with `validation.brep.tight_bbox` |
| `vtkXOpenGLRenderWindow: bad X server connection` / core dump | no display; do not use VTK/OCP viewers headless. Use `scripts/a7_previews.py` (software rasteriser) |
| `ConfigError: PCB ... does not fit` | PCB + 2x0.5 mm exceeds interior; widen enclosure or shrink PCB |
| `ConfigError: lid screw boss ... from the PCB corner` | reduce `lid_boss_diameter_mm`, or enlarge the enclosure |
| `validate` exits 4 | at least one FAIL; open `validation.md` and search for `FAIL` |
| `validate` exits 3 | directory missing or no `.step/.stl` found |
| Bambu Studio CLI "Unknown file format" for `.step` | CLI accepts STL/OBJ/AMF/glTF/FBX/3MF only; slice the exported STL |
| Bambu Studio fails with library errors | use the wrapper `~/.local/bin/bambu-studio` (sets `LD_LIBRARY_PATH`); see `~/printerbot/README.md` |
| Slow tests (~25 s per run) | calibration models with engraved text and boolean cuts dominate; run `pytest -k "not calibration"` for quick loops |
| `FutureWarning: save will be removed` | fixed (assembly export uses `Assembly.export`); set `PYTHONWARNINGS=ignore` to silence other third-party warnings |
