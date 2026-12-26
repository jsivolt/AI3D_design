# Geometry & feature library

Source: `src/ai_cad/geometry/`, `src/ai_cad/features/library.py`. Tests: `tests/test_b2_geometry.py`. Example output: `outputs/phase_b/{geometry,features}/` (STEP + STL for each), generated and checked by `scripts/b_examples.py` (results in `reports/data/b_examples.json`).

## Primitives (`ai_cad.geometry`)
| Function | Key parameters | Analytic volume check |
|---|---|---|
| `box` | width, length, height | yes |
| `rounded_box` | width, length, height, radius, all_edges | yes (corner-radius formula) |
| `cylinder` | diameter, height | yes |
| `cone` | diameter_bottom, diameter_top, height | yes (frustum) |
| `tube` | outer_diameter, inner_diameter, height | yes |
| `sphere` | diameter | yes |
| `extrusion` | profile name (+ `**dims`, e.g. ellipse `a=`,`b=`), height, taper_deg | yes (area × height, untapered) |
| `revolution` | profile points, angle_deg | yes (rectangle revolved into a tube) |
| `polygon_extrusion` / `regular_polygon` | points, or sides + circumscribed_diameter, height | yes |

`analytic_volume(kind, **dims)` gives the closed-form value used by the tests. Invalid input (non-positive, NaN, inf, inner ≥ outer, …) raises `ParameterError`.

## Operations
`Geometry.union/cut/intersect`, `intersection_volume`, `translate/rotate/mirror/transform/move_to`, `bbox`, `volume`, `surface_area`, `center_of_mass`, `fillet/chamfer/shell`.
`shell` with a thickness that is too large raises `ParameterError`; a fillet radius too large for the edges raises `GeometryError`.

## Features
Cutting features take `origin` and a `direction` pointing into the material (default: down −Z).

| Feature | Notes |
|---|---|
| `ThroughHole(diameter, origin, direction)` | starts slightly behind the origin so it always breaks through |
| `BlindHole(diameter, depth, …)` | |
| `Counterbore(diameter, cb_diameter, cb_depth, depth=None, …)` | `cb_diameter` must exceed `diameter` |
| `Countersink(diameter, cs_diameter, angle_deg=90, depth=None, …)` | |
| `Slot(length, width, depth, angle_deg, …)` | obround, `length` is the overall length |
| `Fillet`, `Chamfer`, `Shell` | selector-based; wrap CadQuery edge selectors |
| `Boss`, `Standoff(diameter, height, hole_diameter, …)` | adds material (optionally with hole) |
| `Rib(length, thickness, height, along, …)` | |
| `MountingTab(…)` | tab with a screw hole |
| `VentilationPattern(rows, cols, pitch_x, pitch_y, slot_width, slot_length, …)` | web between slots must be ≥ 0.4 mm |
| `Label(text, size, depth=0.4, emboss=False, …)` | engraved/embossed text (uses CadQuery text; font availability is host dependent) |
| `LinearPattern`, `CircularPattern`, `linear_pattern`, `circular_pattern` | repeat a geometry (union) |

`apply_all(geometry, [feature, …])` applies a list in order.

## Verification (what the tests check)
Dimensions from the bounding box, closed-form volumes (relative error < 1e-6 for B-rep volumes), solid validity, invalid-parameter rejection, combined features, STEP export → reload volume match,
and STL watertightness for every example. Known mesh issue: OCC emits two zero-area triangles at each sphere pole; use `export_stl(..., drop_degenerate=True)` (the example script does).
