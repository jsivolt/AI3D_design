# Phase B2 – Geometry & engineering feature library

Code: `src/ai_cad/geometry/`, `src/ai_cad/features/library.py`; API notes in `docs/geometry_feature_library.md`.
Examples: `scripts/b_examples.py` → `outputs/phase_b/{geometry,features,hardware}/*.step|*.stl` (33 examples, each exported to STEP and STL); raw results `reports/data/b_examples.json`.

## Implemented
- Primitives: Box, Rounded Box, Cylinder, Cone, Tube, Sphere, Extrusion (profiles incl. taper), Revolution, Polygon Extrusion (+ regular polygon).
- Features: Through Hole, Blind Hole, Counterbore, Countersink, Slot, Fillet, Chamfer, Shell, Rib, Boss, Standoff, Mounting Tab, Ventilation Pattern, Text/Label (engrave/emboss), Linear Pattern, Circular Pattern.
- Operations: Union, Cut, Intersection (plus `intersection_volume`), Transform (`translate`/`rotate`/`transform`/`move_to`), Mirror, Bounding Box (tight), Volume, Surface Area, Center of Mass.
- Every feature validates its parameters on construction (positive finite values, non-zero direction, `cb_diameter > diameter`, web ≥ 0.4 mm for vent patterns, …) and raises `ParameterError`. Geometry that cannot be built (fillet too large, shell thicker than the part) raises `GeometryError`/`ParameterError` instead of returning a broken solid.

## Example run (`b_examples.py`: 33 examples in 13.4 s, problems: none)

| group | example | volume mm³ | analytic mm³ | rel. err | bbox mm | STEP reload vol Δ | STL watertight | STL vol mm³ | note |
|---|---|---|---|---|---|---|---|---|---|
| geometry | box | 6000.000 | 6000 | 0.0e+00 | 20.00×30.00×10.00 | 0.0e+00 | True | 6000.00 |  |
| geometry | rounded_box | 11862.655 | 11862.654825 | 3.1e-16 | 40.00×30.00×10.00 | 0.0e+00 | True | 11862.45 |  |
| geometry | cylinder | 2412.743 | 2412.743158 | 1.9e-16 | 16.00×16.00×12.00 | 0.0e+00 | True | 2411.74 |  |
| geometry | cone | 2450.442 | 2450.44227 | 1.9e-16 | 20.00×20.00×15.00 | 0.0e+00 | True | 2447.01 |  |
| geometry | tube | 3015.929 | 3015.928947 | 0.0e+00 | 20.00×20.00×15.00 | 0.0e+00 | True | 3014.68 |  |
| geometry | sphere | 4188.790 | 4188.790205 | 0.0e+00 | 20.00×20.00×20.00 | 0.0e+00 | True | 4181.07 |  |
| geometry | extrusion_ellipse | 2111.150 | 2111.150263 | 0.0e+00 | 24.00×14.00×8.00 | 0.0e+00 | True | 2110.45 |  |
| geometry | polygon_extrusion | 3000.000 | 3000 | 0.0e+00 | 30.00×30.00×6.00 | 0.0e+00 | True | 3000.00 |  |
| geometry | revolution | 1332.035 | - | - | 16.00×16.00×10.00 | 0.0e+00 | True | 1330.75 | profile revolved 360 deg about Z |
| features | through_hole | 24717.257 | 24717.256661 | 0.0e+00 | 50.00×50.00×10.00 | 0.0e+00 | True | 24717.37 |  |
| features | blind_hole | 24858.628 | 24858.628331 | 2.9e-16 | 50.00×50.00×10.00 | 0.0e+00 | True | 24858.69 |  |
| features | counterbore | 24761.239 | 24761.238958 | 1.5e-16 | 50.00×50.00×10.00 | 0.0e+00 | True | 24761.34 |  |
| features | countersink | 24840.826 | - | - | 50.00×50.00×10.00 | 0.0e+00 | True | 24840.94 | cone volume checked in tests |
| features | slot | 24253.650 | 24253.650459 | 0.0e+00 | 50.00×50.00×10.00 | 0.0e+00 | True | 24253.73 |  |
| features | fillet | 24922.743 | 24922.743339 | 2.9e-16 | 50.00×50.00×10.00 | 0.0e+00 | True | 24922.63 |  |
| features | chamfer | 24920.000 | 24920.0 | 1.5e-16 | 50.00×50.00×10.00 | 0.0e+00 | True | 24920.00 |  |
| features | shell | 8072.000 | 8072.0 | 9.0e-16 | 50.00×50.00×10.00 | 0.0e+00 | True | 8072.00 |  |
| features | rib | 26080.000 | - | - | 50.00×50.00×22.00 | 0.0e+00 | True | 26080.00 | union with base overlaps by construction |
| features | boss | 25527.788 | 25527.787566 | 1.4e-16 | 50.00×50.00×18.00 | 0.0e+00 | True | 25527.57 |  |
| features | standoff | 25188.496 | - | - | 50.00×50.00×16.00 | 0.0e+00 | True | 25188.42 |  |
| features | mounting_tab | 25347.762 | - | - | 62.00×50.00×11.50 | 0.0e+00 | True | 25347.77 |  |
| features | ventilation_pattern | 23360.951 | 23360.951377 | 0.0e+00 | 50.00×50.00×10.00 | 0.0e+00 | True | 23361.19 |  |
| features | label_engraved | 24984.039 | - | - | 50.00×50.00×10.00 | 0.0e+00 | True | 24984.04 |  |
| features | label_embossed | 25015.961 | - | - | 50.00×50.00×10.60 | 0.0e+00 | True | 25015.96 |  |
| features | linear_pattern | 24497.345 | 24497.345175 | 1.5e-16 | 50.00×50.00×10.00 | 0.0e+00 | True | 24497.55 |  |
| features | circular_pattern | 24246.018 | 24246.017763 | 4.5e-16 | 50.00×50.00×10.00 | 0.0e+00 | True | 24246.33 |  |
| features | combined_part | 18538.015 | - | - | 60.00×40.00×14.00 | 0.0e+00 | True | 18537.93 | rounded plate + counterbores + slot + boss + chamfer |
| hardware | fastener_panel | 13602.848 | - | - | 60.00×40.00×6.00 | 0.0e+00 | True | 13603.15 | M3 clearance, M4 counterbore, M3 heat-set hole (assumed dims), M3 nut trap, LED, button, mic |
| hardware | screw_posts | 3637.366 | - | - | 50.00×20.00×11.00 | 0.0e+00 | True | 3637.10 | tap pilot holes (assumed) |
| hardware | speaker_panel | 16811.814 | - | - | 50.00×50.00×8.00 | 0.0e+00 | True | 16813.13 | 28 mm speaker pocket + grille (assumed dims) |
| hardware | connector_wall | 6065.717 | - | - | 80.00×3.00×30.00 | 0.0e+00 | True | 6065.72 | typical (unverified) connector cut-outs |
| hardware | usb_c_envelope_with_plug | 2077.539 | - | - | 12.40×47.35×6.50 | 0.0e+00 | True | 2077.43 | receptacle body + plug overmold + cable stub (assumed) |
| hardware | pcb_mock | 5563.356 | - | - | 50.00×70.00×1.60 | 0.0e+00 | True | 5563.37 | MOCK PCB |

"analytic" is a closed-form volume, given only where one exists; features without a closed form are checked in unit tests against the expected construction (e.g. hole volume = π r² h removed). "STEP reload Δ" is |volume after export→import − volume before|. The STL volume differs from the B-rep volume by the tessellation error (e.g. sphere −0.18 %).

## Tests (`tests/test_b2_geometry.py`, 35 collected, all pass)
Dimensional accuracy (bounding boxes), analytic volumes (relative error 1e-6), solid validity, invalid-parameter tables for primitives and features (zero/negative/NaN, tube inner ≥ outer, rounded-box radius too large, degenerate polygon, …), oversize or too-deep features rejected, combined additive/cutting features and patterns, label engrave/emboss volume change, Boolean/transform/mirror invariants, native CadQuery access, STEP export → reload, and the sphere STL regression.

## Finding: OCC sphere tessellation is not watertight
STL export of a sphere yields 8002 triangles including two zero-area triangles at each pole; trimesh reports the mesh as not watertight (also with `Workplane.sphere`; tolerance settings do not change it).
Fix: `export_stl(..., drop_degenerate=True)` removes zero-area faces (8000 faces remain, watertight, consistent winding, volume 4181 mm³ vs 4188.8 mm³ analytic = −0.18 %). The option is off by default, so Phase A outputs are unaffected. A regression test covers both behaviours.

## Limits
- Label/text depends on a font available to the OCC text engine on the host; it is checked geometrically (volume change), not typographically.
- Pattern copies are unioned; overlapping copies merge silently.
