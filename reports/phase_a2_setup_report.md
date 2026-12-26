# Phase A2 – Environment Setup Report

## Method
- Isolated project in `/home/sihot/AI3D_design` (git repo), no other project touched.
- Environment manager: **uv 0.11.27** (conda not available, WSL not applicable). Venv `.venv`, **Python 3.10.12** (system Python; CadQuery 2.7 supports 3.10).
- Install: `uv pip install -e .[dev]` from `pyproject.toml`; exact pins frozen in `requirements.lock.txt` (60 packages).
- No GPU drivers, services, MCP servers or printer configs were modified.

## Installed and verified
| Package | Version | Role |
|---|---|---|
| cadquery | 2.7.0 | CAD engine |
| cadquery-ocp (OpenCASCADE) | 7.8.1.1.post1 | kernel |
| trimesh | 5.2.6 | STL analysis |
| numpy | 2.2.6 | |
| pydantic | 2.14.4 | parameter validation |
| pyyaml | 6.0.5 | configs |
| pytest | 9.2.0 | tests |
| matplotlib / scipy / networkx / shapely / rtree / vtk | 3.10.9 / 1.15.3 / 3.4.2 / 2.1.2 / 1.4.1 / 9.3.1 | support libs |

| Optional component | Status |
|---|---|
| OpenSCAD | 2021.01 already present (`~/.local/bin`); used for STL import cross-check (A7) |
| FreeCAD | **not installed**; skipped (optional, not blocking) |

## Headless proof
No `DISPLAY` is set on AI-05. All modelling, STEP/STL export, validation and preview rendering run without a GUI (A3–A8 results). VTK offscreen rendering crashes without X, so previews use a custom numpy rasteriser (`scripts/a7_previews.py`).

## Layout
Created per spec: `src/ai_cad/{models,validation,exporters,utils}`, `examples/`, `configs/`, `assets/step/`, `outputs/`, `scripts/`, `tests/`, `reports/`, `docs/`, `README.md`, `pyproject.toml`.

## Notes
- Reproduce: `uv venv --python 3.10 .venv && uv pip install -r requirements.lock.txt && uv pip install -e . --no-deps`.
