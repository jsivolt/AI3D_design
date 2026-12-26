# Assembly guide

`ai_cad.assembly.Assembly` places named `Part` instances in one global (assembly) coordinate system. It is deliberately simple: fixed placements plus a few declarative constraints, not a constraint solver and not a motion simulator.

## Coordinate systems
| System | Where | Used for |
|---|---|---|
| Part coordinates | inside `Part.geometry`, `Part.ref_points`, `Part.frames` | modelling |
| Assembly coordinates | `Instance` placement = rotation (XYZ Euler, degrees) + translation | interference, distances, clearances, assembly STEP, BOM, exploded views |
| Print coordinates | `Part.print_geometry` / `to_print_pose` | printable STL only |

The print pose is never used in assembly checks (tested: the interference volume is identical with and without it).

## Building an assembly
```python
from ai_cad.assembly import Assembly
from ai_cad.core import Part, Frame
asm = Assembly("demo")
asm.add(plate_part, "plate")                                       # at the origin
asm.add(pin_part, "pin", translation=(20, 10, 2), rotation_deg=(0, 0, 0))
asm.add(lid_part, "lid", fixed=True)                               # fixed instances cannot be mated later
asm.mate("lid", "underside", "plate", "top", offset=(0, 0, 0.3))   # frame-to-frame (face to face by default)
```
- Named reference points and frames are attached to parts (`Part(ref_points=..., frames={"top": Frame(origin, x_dir, z_dir)})`); `Instance.ref_point(name)` / `.frame(name)` return them in assembly coordinates.
- `Assembly.constrain(kind, a, b, value)` with kind `no_interference`, `min_gap`, `max_distance`, `coincident_frames`; evaluate with `check_constraints()` (PASS/FAIL per constraint).

## Queries
| Call | Result |
|---|---|
| `distance(a, b)` | minimum distance in mm (0 when touching/overlapping) |
| `interference_volume(a, b)` | volume of the Boolean intersection (mm³) |
| `interference_matrix()` | all overlapping pairs above 1e-3 mm³ |
| `clearance_report(min_gap)` | pairs closer than the design gap |
| `bom()` / `bom_csv()` | parts, quantities, volumes, sizes, notes |
| `exploded(distance, mode="radial"|"axis", axis, order)` | translated copies; `order` fixes the stacking order in axis mode |
| `export_step(path)` | assembly STEP in assembly coordinates |

## Validation cases (all measured, see reports/phase_b4_assembly_system.md)
PCB inside the enclosure, stud on mounting plate, cylinder in matching hole (radial gap 0.2 mm), multi-part bracket, and an artificial interference whose measured overlap (151.2677 mm³) equals the analytic value.

## Caveats
- Tangent (touching) faces give zero-volume contact; a contact is not an interference. Design with a real gap or an intentional overlap.
- Intentional press fits are declared per template in `TemplateOutput.allowed_overlaps` and are reported as WARNING instead of FAIL.
- Interference uses exact B-rep Booleans; they are cheap for these part sizes but scale with face count.
