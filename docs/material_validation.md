# Material-aware validation

`ai_cad.validation.material_rules` / `material_validation` derive engineering rules from the B7 material database for PLA, PETG, ABS, ASA, TPU and PA: minimum wall, minimum feature, assembly clearances, hole compensation, bridge/overhang references, dimensional error model, layer height and line width.

Every rule value carries `source` and a status: `ASSUMED`, `VENDOR_RECOMMENDED`, `MEASURED`, `VERIFIED`. Without measurement all shipped values are ASSUMED.

* `context_for_material(name, ...)` builds a `ValidationContext` with the rules.
* `manufacturing_statement(...)`: `verified_conclusion_allowed` is true only when every used rule is VERIFIED and physical calibration is DONE. Otherwise the statement says so and calibration is **PENDING**.
* `material_findings`: `ctx.material_rules` (WARNING when rules are not measured) and `material.physical_calibration` (REVIEW).
* `compare_materials()`; `prefilled_record_sheet()` (40 empty rows to fill after printing the A6 calibration models; the measured columns stay empty).

CLI: `python -m ai_cad materials-compare`. No physical measurements exist yet.
