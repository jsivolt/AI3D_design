# Phase B4 – Assembly & coordinate system

Code: `src/ai_cad/assembly/assembly.py`; guide `docs/assembly_guide.md`; tests `tests/test_b4_assembly.py` (11); examples `scripts/b_examples.py` → `reports/data/b_examples.json` (`assembly_cases`), previews in `outputs/phase_b/previews/asm_*.png`, `outputs/phase_b/assembly_enclosure.step`.

## Implemented
Global/local coordinates (`Placement` = Euler rotation + translation), part instances (same part may be instanced several times), named reference points and frames on parts (reported in assembly coordinates), fixed instances, `mate` (frame-to-frame with offset/spin, face-to-face by default),
simple declarative constraints (`no_interference`, `min_gap`, `max_distance`, `coincident_frames`), distance, interference volume (exact Boolean intersection), clearance report, design-gap check, assembly STEP export, exploded views (radial or axis stacking, explicit `order`), BOM (JSON rows and CSV).
Not implemented (out of scope): motion simulation, a constraint solver.

## Coordinate systems
| System | Holder |
|---|---|
| Part | `Part.geometry`, `ref_points`, `frames` |
| Assembly | `Instance` placement; all interference/clearance/BOM/STEP |
| Print | `Part.print_geometry` (e.g. the lid flipped for printing); never used by assembly checks |

## Validation cases (measured, `b_examples.json`)
| Case | Result |
|---|---|
| PCB (mock) + electronic enclosure | 0 interference between base, lid, mock PCB; 3 `no_interference` constraints PASS; base–lid and base–PCB touch (distance 0, overlap 0); BOM 3 lines (base 24 330.9 mm³, PCB mock 5 548.5 mm³, lid 10 278.2 mm³) |
| Stud on mounting plate | stud Ø8×10 mated to the plate's `top` frame (`mate`, face-to-face): distance 0, no interference, constraint PASS |
| Cylinder in matching hole | radial gap 0.2000 mm (pin Ø3.0 in Ø3.4 hole); `no_interference` PASS, `min_gap ≥ 0.15` PASS |
| Multi-part bracket (`adjustable_support`: base plate 100×30×4 + slider 20×30×44) | no interference; BOM 2 lines |
| Artificial interference | measured 151.2677 mm³ vs analytic 151.2677 mm³ (relative error 3.8e-16); constraint FAIL as intended |
| Print pose vs assembly | interference identical (1963.495 mm³ before and after applying the print pose to the printable copy); assembly size 10×10×25 vs print size 25×10×10 |

Exploded views: `asm_enclosure_exploded.png` (base → mock PCB → lid), `asm_support_exploded.png`; assembled views `asm_enclosure_assembled.png` and per-case images (`asm_stud_plate`, `asm_pin_in_hole`, `asm_interference`).

## Tests (11, all pass)
Placement maths (translation + rotation), pin-in-hole gap/no interference, artificial interference against an analytic volume, mate with offset (frames coincide), reference points in assembly coordinates, unknown instance/duplicate names rejected, print pose separate from assembly pose, multi-part bracket (BOM, exploded, STEP), clearance report flags a tight gap, PCB in enclosure through the template, explicit exploded order (and invalid order rejected).

## Issues found and fixed during B4
- Tangent (exactly touching) faces give non-manifold meshes if the Boolean union of the two parts is exported as one STL; contacts are therefore reported as zero-volume touches in the assembly, and parts that must merge are made to overlap slightly.
- The first exploded-view example ordered by centre, which put the PCB below the base; `exploded(order=...)` was added.

## Limits
Interference between large, faceted parts costs more time (exact Booleans); constraints are checks, not solvers (positions are given or mated, never optimised).
