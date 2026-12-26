# Phase C7 – Material-aware validation

Modules `validation/material_rules.py`, `validation/material_validation.py` (`docs/material_validation.md`); data from the B7 database (PLA, PETG, ABS, ASA, TPU, PA).

* `context_for_material` feeds min wall, min feature, assembly clearance, hole compensation, bridge/overhang references, dimensional error model, layer height and line width into the engine; `--material` is available on the Phase C commands.
* Every `RuleValue` stores value, status (`ASSUMED / VENDOR_RECOMMENDED / MEASURED / VERIFIED`) and source. `verified_conclusion_allowed` is false unless all used values are VERIFIED and physical calibration is DONE (tested: even a MEASURED profile stays unverified).
* `material.physical_calibration` is REVIEW and calibration status is **PENDING**: there are no measurements; measured fields remain empty. `ctx.material_rules` warns when rules rest on ASSUMED data. A prefilled 40-row record sheet (measured columns empty) is produced for the A6 calibration models.

Tests: `tests/test_c7_material.py` (7): six materials selectable and different, no verified conclusion for uncalibrated data, provenance table, rule drives the wall limit in the engine, calibration PENDING finding, empty measurement columns, measured ≠ verified.

Honest status: all material numbers are ASSUMED software-test values; no physical conclusion is claimed.
