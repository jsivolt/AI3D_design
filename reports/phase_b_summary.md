# Phase B summary – General-purpose parametric CAD SDK

Status: B1–B10 implemented and tested on AI-05. Phase B stops here; awaiting instructions.
Detailed reports: `phase_b1_…` to `phase_b9_…` in this directory; docs in `docs/`.

## 1. Deployment environment
AI-05: Intel N97 (4C/4T), 15.7 GiB RAM (≈ 6 GiB available during tests), 4 GiB swap (3.9 GiB used by other users – untouched), no NVIDIA GPU, no display, Ubuntu 22.04.5, Python 3.10.12 in the existing uv `.venv`. Bambu Studio 02.08.02.61 CLI (`~/.local/bin/bambu-studio`). Printer profiles read from `~/printerbot/profiles/generated` (read-only). No printer, MCP or service was contacted or changed.

## 2. Versions
cadquery 2.7.0, cadquery-ocp 7.8.1.1.post1, trimesh 5.2.6, numpy 2.2.6, pydantic 2.14.4, PyYAML 6.0.5, pytest 9.2.0, ai-cad 0.1.0. No new dependency was added in Phase B.

## 3. Implemented
| Item | Result |
|---|---|
| B1 SDK architecture | packages `core, geometry, features, assembly, hardware, slicer, materials, projects, templates, schemas, utils` on top of Phase A modules; typed public API, unified exceptions (`AiCadError` tree), mm units, native CadQuery access retained |
| B2 geometry & features | 9 primitives/solids, 16 engineering features, Booleans, transforms, mirror, measurement; 33 verified STEP/STL examples |
| B3 templates | 9 Pydantic templates, JSON Schema export, YAML/JSON/Python configs, CLI `templates list/describe/schema`, `generate` |
| B4 assembly | frames, placements, mates, constraints, interference/clearance/distance, BOM, exploded views, assembly STEP; print pose kept separate |
| B5 hardware | M2–M5 fasteners, nut traps, heat-set holes, PCB/connector/LED/button/speaker/mic/vent models, user STEP import; every spec carries source/applicability/status (none verified) |
| B6 slicer SDK | `BambuSlicer` with discovery, version, profiles, per-job datadir, timeout, error taxonomy, 3MF/G-code, parsing, multi-model, effective build volume 256×256×250 + exclusion zone |
| B7 materials | 6 ASSUMED profiles, versioned store, blank tolerance record template, CSV/JSON import with validation, statistics, MEASURED-version derivation (needs real data) |
| B8 projects | revisions, diff, rollback, SHA-256 manifests, environment versions, atomic publish, failed-revision records, slice records, CLI `project …` |
| CLI | original commands unchanged; added `templates`, `project`, `slice`, `materials` |

## 4. Automated tests
Full suite: **180 tests (42 Phase A + 138 new), 3 consecutive runs, 180/180 passed each (115.1 s, 111.3 s, 113.1 s; peak RSS ≈ 0.88 GiB).** Phase A's 42 tests were also run on their own after the changes: 42 passed (74.8 s). Logs: `reports/data/phase_b_test_*`.

## 5. Model inventory (`outputs/phase_b/`, `projects/example_enclosure/`, `configs/`)
- 9 geometry primitives (18 files), 18 feature examples (36 files), 6 hardware examples (12 files), `assembly_enclosure.step` (33 geometry/feature/hardware examples in `b_examples.json`), plus 6 assembly cases.
- 9 template configs (`configs/*.yaml`, `configs/templates/electronic_enclosure.yaml`).
- Example project: rev_001 and rev_002 (base/lid/mock-PCB STEP+STL, assembly STEP, validation JSON/MD, preview).
- 3MF: `outputs/phase_b/3mf/example_enclosure_base.3mf`; slicer output (G-code, result JSON, log) in `outputs/phase_b/slicer/example_base/`.
- Material profiles and tolerance record template in `data/materials/`.

## 6. Previews
`outputs/phase_b/previews/`: `asm_enclosure_assembled.png`, `asm_enclosure_exploded.png` (base → mock PCB → lid), `asm_support_exploded.png`, `asm_stud_plate.png`, `asm_pin_in_hole.png`, `asm_interference.png`; per-revision `previews/parts_iso.png` in the example project. Headless matplotlib/trimesh rendering (no GUI).

## 7. Performance (details: B9 report, `docs/benchmark.md`)
Enclosure generate+export+validate 3.3 s; other templates 0.25–1.6 s; slices 0.45 s (plate) – 2.3 s (enclosure base); 100-job runs: 99/99 valid jobs succeeded in each of 3 runs, injected failure handled, no leaks or temp residue; single-worker RSS peak 785 MiB (trimmed) / 996 MiB (untrimmed); 2 workers +60 % throughput. All B9 targets met without skipping checks.

## 8. Issues found
1. Sphere STL export produced degenerate faces → `export_stl(drop_degenerate=True)` and a regression test.
2. Real slicing failed with relative output paths (slicer runs with `cwd=output_dir`) although fake-CLI tests passed → paths made absolute, real-slice regression test.
3. The Phase A validator's default build volume is a nominal 256³; the P1S slicer profile gives 256×256×250 plus an exclusion rectangle. The new code uses the effective volume; the Phase A default was not changed (backward compatibility).
4. Exploded view ordered parts incorrectly (PCB under base) → explicit `order`.
5. RSS grows ~2.8 MiB/job in a long-lived worker (glibc heap retention, not a leak) → `release_memory()`.
6. No template reaches an unqualified PASS: heuristic checks report WARNING/REVIEW by design.
7. Tangent contact faces give non-manifold meshes when merged.
8. Material profile file keys contain parentheses (cosmetic).
9. Host runs hot under load (88–92 °C peaks) and swap is nearly full from other users.

## 9. Not verified
- Physical prints and measurements: tolerances, material profiles, slicer time/filament estimates against reality (material data is ASSUMED, measured fields empty, **awaiting manual calibration**).
- Hardware dimensions: all specs are nominal/typical/assumed; ISO fastener values were entered from memory and not re-checked against the standard; connector/LED/speaker sizes are not tied to specific products.
- STEP input to the slicer (CLI does not support it), OrcaSlicer, FreeCAD.
- Behaviour beyond 100 jobs or with more than two workers; concurrent writers on one project.
- Whether the slicer's 0.4 mm nozzle/printerbot profile matches the actual printer configuration.

## 10. Suggestions for Phase C
1. Print the A6 calibration set, measure, import with `materials import`, and move profiles to MEASURED; feed gaps into templates.
2. Verify the hardware specs against datasheets/calipers and add model-specific parts.
3. Make validation use the effective build volume by default and refine heuristics so reviewed items can be signed off (REVIEW → PASS with recorded human approval).
4. Add a parameter-solver/optimiser or an LLM-friendly design-spec layer on top of the template schemas (out of Phase B scope).
5. Add a worker queue wrapper around `generate_design` with `release_memory()` and the resource guard from the benchmark.
6. Expand the templates (threaded inserts, snap-fits, hinges) and add STEP-to-3MF conversion for the slicer.

## Delivery
Repository `/home/sihot/AI3D_design` (commit following `053e8a9`); Google Drive copy in `~/shared/AI_Shared/ai-cad/phase_b/` (reports, configs, example models, previews, logs, raw data); Phase A files untouched. See the final sync verification at the end of the hand-off message.
