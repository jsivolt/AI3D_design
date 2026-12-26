# Material & tolerance profiles

`ai_cad.materials` stores print-material profiles and the tolerances derived from **your own measurements** of the Phase A6 calibration prints.

## Data status (per profile and per field)
| `DataStatus` | meaning |
|---|---|
| `ASSUMED` | generic starting value for software tests; not vendor data, not measured |
| `VENDOR_RECOMMENDED` | taken from a vendor datasheet for a named product (record the source) |
| `MEASURED` | derived from real measurements (requires `calibration_date` and non-empty `measured`) |
| `VERIFIED` | measured and confirmed by a second print/inspection |

The six shipped profiles (PLA, PETG, ABS, ASA, TPU, PA, product "generic (initial test profile)") are **all `ASSUMED`** with `awaiting_calibration=True`. Temperatures, speeds and gaps are broad starting guesses.
`xy_deviation` and `z_deviation` are deliberately empty (`null`): no measurements exist. Nothing in this repository is a calibrated print profile.

## Fields
`material`, `brand`, `product`, `printer_model` (default "Bambu Lab P1S"), `nozzle_diameter_mm` (0.4 is a preset, not a confirmed machine setting), `layer_height_mm`, `nozzle_temp_c`, `bed_temp_c`, `print_speed_mm_s`,
`tolerance` {`sliding_fit_gap`, `press_fit_gap`, `screw_hole_compensation`, `xy_deviation`, `z_deviation`, `min_wall_thickness`}, `status`, `field_status`, `source`, `calibration_date`, `measured`, `awaiting_calibration`, `notes`, `version`.

## Store
```bash
python -m ai_cad materials --root data/materials init      # writes the six ASSUMED defaults (existing profiles are kept)
python -m ai_cad materials --root data/materials list
python -m ai_cad materials --root data/materials template --output data/materials/tolerance_record_template.csv
python -m ai_cad materials --root data/materials import measurements.csv
```
Layout: `<root>/<key>/vNNN.json` + `history.json`. Versions are opened in exclusive mode and never overwritten; every change is a new version with a reason.

## Measurement workflow
1. Print the Phase A6 calibration models (`python -m ai_cad calibration`). The printer is never started by this software.
2. Fill the record template (`tolerance_record_template.csv`: one row per test type × clearance 0.10–0.50 mm). Leave `measured_mm` empty for anything you did not measure; blank rows are skipped, never invented.
   Test types: `slot_gap, cylinder_hole, screw_hole, wall_thickness, sliding_fit`. `fit_result`: `too_tight, press, sliding, loose, free`.
3. `import_measurements(path)` (CSV or JSON) validates rows (types, ranges, enums, dates); bad rows are reported in `ImportReport.rejected`.
4. `analyse(measurements)` → mean/stdev/min/max of (measured − nominal) per test type and clearance. `derive_updates` suggests `sliding_fit_gap` (smallest clearance labelled "sliding"), `press_fit_gap` and deviations.
5. `apply_measurements(store, key, measurements, by=…)` creates a new version with status `MEASURED`. It refuses empty input, so a profile cannot become calibrated without data.

Statistics need at least one sample per group (a standard deviation needs two). The tests use clearly labelled SYNTHETIC rows to exercise the code; they are not results.
