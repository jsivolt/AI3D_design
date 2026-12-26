# Architecture

```
            configs/enclosure.yaml
                     |  load_config (pydantic, cross-field checks -> ConfigError)
                     v
 EnclosureConfig --> models/enclosure.py  (build_base / build_lid / build_pcb_mock / build_assembly)
                     |
                     v
          exporters/io.py  normalize() -> export_step / export_stl (tol 0.01 mm, 0.1 rad)
                     |            outputs/*.step, *.stl, enclosure_params.json
                     v
 validation/runner.py  validate_directory(dir)
   |- brep.py          exact: validity, solids, tight bbox, volume, voids, interference, clearances, hole probes
   |- mesh.py          STL topology: watertight, edge manifold, degenerate faces, winding, components, bbox/volume vs STEP
   |- printability.py  build volume (exact); thin walls, overhang, support, orientation (heuristic/REVIEW)
   '- result.py        Check/Report, statuses, kinds
                     v
          outputs/validation.json + validation.md

 models/calibration.py + exporters/calibration_export.py -> outputs/calibration/*
 cli.py (argparse) maps errors to exit codes; utils/log.py configures logging
```

## Design rules

1. **Single source of truth**: `EnclosureConfig` (pydantic, `extra=forbid`). Geometry functions take only the config.
2. **Assembly pose vs print pose**: the lid is modelled in assembly pose (`lid_assembly_pose.step`, used for interference checks); `lid.step/.stl` are flipped to lie on the bed.
3. **Exact vs heuristic** is explicit per check (`kind`). Items needing human judgement are `REVIEW` and never become `PASS`.
4. **Validation by directory**: `validate` needs only files on disk (+ `enclosure_params.json` for assembly checks), so it also validates externally produced STEP/STL.
5. **STEP normalisation**: `normalize()` re-wraps solids before export because CadQuery 2.7 `shell()` results otherwise re-import as an open Shell with a wrong volume (found in Phase A3).
6. **Tight bounding box**: OCC's default bbox is padded on curved faces (up to ~0.05 mm observed after STEP re-import), so `tight_bbox` uses `BRepBndLib.AddOptimal`.

## Enclosure geometry summary

Base = rounded box minus cavity + 4 PCB standoffs (pilot holes) + 4 full-height corner bosses (clipped to the outer envelope, pilot holes) + front-wall USB cut. Lid = plate + inner lip offset by `assembly_clearance_mm` with notches around bosses + clearance holes + vent slots. PCB mock = plate with 4 holes.
