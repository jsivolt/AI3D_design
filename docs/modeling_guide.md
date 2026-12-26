# Modeling guide

## Conventions

- Units: mm. STL has no unit field; slicers assume mm (verified with Bambu Studio and OpenSCAD).
- Z up; base floor underside at z=0; X = width, Y = length; USB opening in the -Y wall.
- Build solids with CadQuery `Workplane`; cut features slightly longer than the host (+0.01..+1 mm) to avoid coplanar boolean faces.
- Always export via `ai_cad.exporters.io.export_step/export_stl` (they normalise solids and create folders).

## Adding a new parametric part

1. Add a pydantic model (extra=forbid, field bounds) in `params.py`, with cross-field checks in a `model_validator`.
2. Write `build_*` functions that take only the config and return a `Workplane`.
3. Export through `exporters/` and write the parameter JSON next to the outputs so `validate` can re-create the context.
4. Add checks in `validation/brep.py` (exact first); use `REVIEW` for anything that depends on real hardware.
5. Add tests: closed-form volume/bbox, round-trip, negative case (deliberately broken input must FAIL).

## Interpreting validation output

| Status | Action |
|---|---|
| PASS | check ran and met the criterion (exact/measured) or showed no issue (heuristic) |
| WARNING | marginal / heuristic hint, e.g. a bridge or overhang; look at the slicer preview |
| FAIL | do not print/use; fix geometry or parameters |
| REVIEW | a human must decide (real hardware fit, print orientation) |
| SKIPPED | not applicable (feature disabled, prerequisite missing) |

## Tolerances (FDM)

`assembly_clearance_mm` is a total gap. The calibration set (`python -m ai_cad calibration`) tests 0.10-0.50 mm. Print it, measure, and only then pick a clearance. Until then the default 0.3 mm is an unverified guess.

## Print orientation

Base prints as modelled (opening up). Lid is exported flat (plate on bed, lip up). The USB opening roof is a 12 mm bridge; the slicer handled it without supports in the Phase A7 test.
