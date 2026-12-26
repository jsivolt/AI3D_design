# Phase A1 - Environment Discovery (AI-05)

Date: 2026-12-26. All facts below come from commands actually executed on the machine (read-only discovery).

## Host

| Item | Value |
|---|---|
| Hostname | AI-05 |
| OS | Ubuntu 22.04.5 LTS (jammy), kernel 6.8.0-138-generic, x86_64 |
| CPU | Intel N97, 4 cores / 4 threads, 0.8-3.6 GHz |
| GPU | Intel integrated graphics (PCI 00:02.0 "Intel Device 46d1"). **No NVIDIA/CUDA GPU** (`nvidia-smi` not found). No X display in the agent shell (DISPLAY empty) |
| RAM / swap | 15 GiB RAM (about 5.7-6 GiB available during discovery), 2 x 2 GiB swapfiles (both nearly full) |
| Disk | NVMe 468 GB root, 278 GB free (38 % used) |

Resource note: memory is moderately tight because other services are running. The CAD workload is small (peak slicer RSS ~130 MB; CadQuery tests ~ a few hundred MB).

## Tooling

| Tool | Status |
|---|---|
| System Python | 3.10.12 (`/usr/bin/python3`), `venv`/`ensurepip` available, system pip 22.0.2 |
| uv | 0.11.27 (`~/.local/bin/uv`) - used to create the venv |
| Git | 2.34.1 |
| Docker | 29.1.3 installed; several unrelated containers running (`workspace-poc-*`, `guacamole-poc-*`, `chromium-poc-*`). Not touched |
| Conda / Mamba | not installed |
| WSL | not applicable (native Linux) |
| Snap / Flatpak | snap present, flatpak absent (not used) |
| rclone | installed, remote `gdrive` configured |

## CAD / slicing software already present

| Software | Version | Location | CLI |
|---|---|---|---|
| OpenSCAD | 2021.01 (AppImage wrapper) | `~/.local/bin/openscad` -> `~/.local/opt/3dprinterbot/openscad-root/AppRun` | works headless (`openscad -o out.stl in.scad`) |
| Bambu Studio | 02.08.02.61 (AppImage extracted, wrapper sets LD_LIBRARY_PATH) | `~/.local/bin/bambu-studio` | **headless slicing works** (`--slice 0 --export-3mf ...`); accepts only .stl/.obj/.amf/.gltf/.glb/.fbx/.3mf, **not STEP** |
| OrcaSlicer | not found on PATH or at depth <= 4 (`~/orca` holds only a `workspaces` dir) | - | - |
| FreeCAD | not installed (no `freecad`/`freecadcmd`; optional) | - | - |
| CadQuery | not installed system-wide before Phase A (installed in the project venv only) | - | - |

## Existing projects (read-only inspection, not modified)

- `~/printerbot` - "3dprinterbot": headless pipeline STL -> OpenSCAD -> Bambu Studio CLI -> sliced 3MF; "nothing is sent to or printed on a printer". Contains `app/`, `profiles/` (`p1s_pla_standard.json` plus generated machine/process/filament profiles `Bambu Lab P1S 0.4 nozzle`, `0.20mm Standard @BBL X1C`, `Bambu PLA Basic @BBL P1S 0.4 nozzle`), `tests/`, `scripts/`, `workspace/`.
  - Used by Phase A **read-only**: its generated profile JSON files and its documented CLI flags (`app/slicer/bambu.py`) were reused to slice; no file in that tree was changed.
- `~/agentHW`, `~/object`, other home directories: unrelated; not inspected beyond listing.
- No running LLM inference process or P1S MCP server was identified by `ps` (a ChatGPT desktop app and Docker containers are running). Nothing was stopped or modified. (The user described P1S MCP/LLM services; their exact location on this host could not be confirmed, so they were left strictly alone.)

## Shared storage

- `~/shared/AI_Shared` is a local (SMB-exported) folder with `data docs logs repo reports src`.
- `~/.config/systemd/user/smb-gdrive-sync.timer` runs `smb-gdrive-sync.service` every 5 minutes: "SMB AI_Shared -> Google Drive incremental sync (rclone copy)". So AI_Shared **is** synced to Google Drive; deliverables go in a new `ai-cad/phase_a/` subfolder (A9).

## Git

`/home/sihot/AI3D_design` is an existing Git repository with one commit ("Initial commit") and was empty. The project lives in it (the task's `ai-cad/` layout is rooted there; the Python package is `ai_cad`). Nothing outside this directory was overwritten.

## Constraints respected

No change to GPU drivers, LLM services, MCP servers, printer configuration or existing projects. No command was sent to any printer.

## Decisions

| Decision | Reason |
|---|---|
| uv-managed venv on system Python 3.10 | No conda; CadQuery 2.7 supports 3.10; wheels (`cadquery-ocp`) install without compiling |
| Reuse existing Bambu Studio CLI for slicing validation | Already installed and proven headless |
| FreeCAD skipped | Optional and not needed for the core path; installation would need system-level packages (apt/snap) on a shared machine |
| Software renderer for previews | No GPU/X display; VTK offscreen failed (`bad X server connection`) |
