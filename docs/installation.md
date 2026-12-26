# Installation

Verified on Ubuntu 22.04.5 x86_64, Python 3.10.12, no GPU, no display.

## Requirements

- Linux/macOS/Windows with Python 3.10-3.12 (CadQuery wheels). Tested only on the Ubuntu host above.
- ~1 GB disk for the venv (OCP + VTK are large). No compiler needed.

## Steps

```bash
git clone <repo> && cd AI3D_design
uv venv --python 3.10 .venv                  # or: python3 -m venv .venv
uv pip install --python .venv/bin/python -e '.[dev]'
# exact versions used in Phase A:
uv pip install --python .venv/bin/python -r requirements.lock.txt
.venv/bin/python -c "import cadquery as cq; print(cq.__version__)"
.venv/bin/python -m pytest
```

`requirements.lock.txt` is the `uv pip freeze` of the tested environment (60 pinned packages).

## Optional tools (not required)

| Tool | Use | Status on AI-05 |
|---|---|---|
| OpenSCAD | quick scad modelling / STL import cross-check | 2021.01 present at `~/.local/bin/openscad` |
| Bambu Studio CLI | offline slicing check (`scripts/a7_slicer_run.sh`) | 02.08.02.61 present at `~/.local/bin/bambu-studio` |
| FreeCAD | independent STEP inspection | not installed (optional) |

The slicer script reads P1S/PLA/0.20 mm profile JSONs from `$PROFILE_DIR` (default `~/printerbot/profiles/generated`, read-only). Adjust the variable if they live elsewhere.

## Headless notes

All CAD, validation and preview code runs without a display. Previews use a built-in numpy rasteriser because VTK offscreen rendering needs an X server on this host.
