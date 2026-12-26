# Phase B7 – Material & tolerance database

Code: `src/ai_cad/materials/db.py`; docs `docs/material_profiles.md`; tests `tests/test_b7_materials.py` (8); data `data/materials/` (6 profiles, `tolerance_record_template.csv`); CLI `python -m ai_cad materials {init,list,show,template,import,…}`.

## Data status
`ASSUMED` < `VENDOR_RECOMMENDED` < `MEASURED` < `VERIFIED` (`DataStatus`), with optional per-field overrides. `MEASURED`/`VERIFIED` profiles are rejected unless they have a `calibration_date` and non-empty `measured` data; `is_calibrated` is true only for those with `awaiting_calibration=False`. Also checked: `press_fit_gap ≤ sliding_fit_gap`, value ranges.

Profile fields: material, brand, product/model, printer model, nozzle diameter, layer height, nozzle/bed temperature, print speed, minimum wall, sliding-fit gap, press-fit gap, screw-hole compensation, XY and Z deviation, source, status, calibration date, `measured` dict, `awaiting_calibration`, version.

## Initial content (all ASSUMED – for software tests only)
PLA, PETG, ABS, ASA, TPU, PA generic profiles ("generic (initial test profile)", brand empty, printer "Bambu Lab P1S", 0.4 mm nozzle preset, 0.2 mm layer – **not a confirmed printer configuration**). Temperatures, speeds, minimum walls and gaps are broad generic starting values, not vendor data and not measured. XY/Z deviation are **empty** (no measurements exist), `calibration_date` empty, `measured` empty, `awaiting_calibration=true`. Example (PLA): sliding gap 0.30 mm, press gap 0.15 mm, screw compensation 0.2 mm, min wall 0.8 mm (assumed).

## Versioning
`MaterialStore` keeps `vNNN.json` per profile plus `history.json`; saving never overwrites (new version number); `load(key, version)`; keys are validated against path traversal. Initialising twice adds nothing.

## Tolerance records
`tolerance_record_template.csv` (40 blank rows = 5 test types × the 8 clearances 0.10…0.50 mm from the Phase A/A6 calibration models; columns: sample id, test type, nominal, design clearance, measured, fit result, orientation, material key, printer, nozzle, layer, measured by/date, instrument, notes). `import_measurements` reads CSV/JSON, skips blank rows, validates each row (test type, fit result, positive numbers, material key) and reports accepted/rejected with reasons. `analyse` computes per test type/clearance count, mean/stdev of deviation (stdev is `null` for n=1). `apply_measurements` derives press/sliding gap etc. and writes a **new MEASURED version** (old version intact); it refuses an empty measurement set (profile stays ASSUMED).

## Current state
No printed and measured data exist. Importing the blank template gives 0 accepted rows, 40 skipped blank, no error. The tests use clearly labelled synthetic data (`measured_by=SYNTHETIC`, in temp directories only; none is stored in `data/materials`). **Status: awaiting manual calibration.** Next step for the user: print the A6 calibration set with the chosen material, measure, fill the CSV, run `materials import`.

## Tests (8)
Defaults cover all six materials and none is calibrated; status rules; versions never overwritten and unsafe keys rejected; blank template; bad-row rejection and unsupported/missing file; JSON import and statistics; applying measurements yields a new MEASURED version while v1 stays ASSUMED; CLI flow (init/list/template/import, bad file → exit 2).

## Limits
The derivation in `apply_measurements` is simple (per-fit-result gap aggregation); with real data, review the statistics (sample counts, orientation effects) before treating a profile as VERIFIED.
