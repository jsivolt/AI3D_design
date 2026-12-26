# SDK architecture (Phase B)

The SDK is layered on top of the Phase A modules, which are unchanged in behaviour (`params`, `models`, `validation`, `exporters`, `cli`).
Everything uses **millimetres**; angles are degrees. `cadquery` is the only CAD engine, and the native `cadquery.Workplane` is always reachable through `Geometry.native`.

```
configs/*.yaml|json ──► schemas ──► templates ──► core (Geometry / Part) ◄── geometry (primitives, booleans)
                                        │                │  ▲                 features (holes, ribs, patterns…)
                                        │                ▼  │                 hardware (fasteners, connectors…)
                                        │            assembly (frames, constraints, interference, BOM)
                                        ▼                │
                              validation (Phase A B-rep / mesh / printability)
                                        │
                              exporters (STEP / STL) ──► slicer (Bambu Studio CLI) ──► projects (revisions)
                                                              materials (profiles + measured tolerances)
```

| Package | Role |
|---|---|
| `core` | `Geometry` (wraps a CadQuery solid: volume, area, centre of mass, bbox, transform, booleans), `Part` (named geometry + reference points + frames + print pose), `Frame`, and the result types `ExportResult`, `ValidationResult`, `SliceResult`. |
| `geometry` | Primitives (`box`, `rounded_box`, `cylinder`, `cone`, `tube`, `sphere`, `extrusion`, `revolution`, `polygon_extrusion`), `union/cut/intersect/transform/mirror/properties`, `analytic_volume`. |
| `features` | Parametric dataclasses with `.apply(Geometry)`: holes, slot, fillet, chamfer, shell, rib, boss, standoff, tab, ventilation, label, linear/circular pattern. Invalid parameters raise `ParameterError`. |
| `assembly` | `Assembly`, `Placement`, `Instance`, `Constraint`; interference volume, distances, clearance report, BOM, exploded view, `to_print_pose`. |
| `hardware` | `HardwareSpec` registry (each spec carries source/status) and builders for screw holes, posts, nut traps, connectors, LED/button/speaker/mic cut-outs, vent grids, STEP import. |
| `schemas` | Pydantic helpers: `ParamModel`, YAML/JSON loading, `schema_version` check, dotted overrides, JSON Schema export. |
| `templates` | Registry (`register`, `get_template`, `list_templates`), `generate_design` (config → parts → export → validation) and the nine built-in templates. |
| `slicer` | `BambuSlicer`, profile objects, effective `BuildVolume`, G-code header parser. |
| `materials` | `MaterialProfile`, `DataStatus`, versioned `MaterialStore`, measurement import/analysis. |
| `projects` | `ProjectStore`/`Project`: revisions, manifests (SHA-256), diff, rollback, atomic publication. |
| `utils` | `preview` (headless PNG renderer), `memory.release_memory`. |

## Coordinate systems

1. **Part coordinates** – how a part is built (primitives are centred in XY, base on z=0).
2. **Assembly coordinates** – placement of instances (`Placement` = translation + rotation). Interference and clearance checks always run here.
3. **Print coordinates** – `Part.print_pose` / `to_print_pose`; used only when exporting the printable STL. It is never applied to assembly checks.

## Errors and exit codes

`AiCadError` → `ConfigError` (`ParameterError`, `TemplateError`, `HardwareError`, `MaterialError`), `GeometryError` (`AssemblyError`), `ValidationFailed`, `SlicerError` (has `.kind`), `ProjectError`.
CLI exit codes: 0 ok, 1 unexpected, 2 config, 3 geometry, 4 validation FAIL, 5 slicer, 6 project. The Phase A commands (`generate --config configs/enclosure.yaml`, `validate`, `calibration`, `info`) behave as before.

## Design rules

- Do not wrap what CadQuery already does well; `Geometry.native` is the escape hatch.
- External commands use argument lists (never `shell=True`), in their own process group, with timeouts.
- Nothing in the SDK talks to a printer. `~/printerbot` is only read.
- Results are written atomically (temporary directory, then rename) and never overwrite older revisions.
