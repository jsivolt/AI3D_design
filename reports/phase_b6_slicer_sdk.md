# Phase B6 – Bambu Studio Slicer SDK

Code: `src/ai_cad/slicer/{bambu,profiles}.py`; docs `docs/slicer_sdk.md`; tests `tests/test_b6_slicer.py` (17 collected); CLI `python -m ai_cad slice MODEL.stl [--output DIR]`. Reuses the Phase A approach (`scripts/a7_slicer_run.sh` / `a7_slicer_parse.py` are kept untouched) and the read-only profiles in `~/printerbot/profiles/generated/{machine,process,filament}`; nothing in `~/printerbot` is written.

## API
```python
profiles = ProfileSet.from_printerbot()          # printer / process / filament JSON, read-only
slicer = BambuSlicer(SlicerConfig(timeout_s=300))
result = slicer.slice("outputs/base.stl", profiles.printer, profiles.process, profiles.filament,
                      output_dir="outputs/slicer/base")      # -> SliceResult
many = slicer.slice_many([...], profiles, "outputs/slicer")  # sequential, continues after a failed model
```
Features: CLI discovery (explicit path → `BAMBU_STUDIO_CLI` → `~/.local/bin/bambu-studio` → `PATH`), version detection from `--help`, STL and 3MF input, per-job work directory and private `--datadir`, timeout with process-group kill, stdout/stderr log capture, 3MF + G-code export, parsing of filament use, estimated time and support-related G-code features, `slice_result.json`, structured `SliceResult` (`ok`, `errors`, `extra.error_kind`, `build_volume`, `versions`, profile names). Commands are built as argument lists; `shell=True` is never used.
Each job uses its own `--datadir` inside the job work directory (removed afterwards unless `keep_datadir`); the child inherits the caller's environment plus `extra_env`. No network or printer code exists in the module.

## Effective build volume (not the nominal 256³)
From the P1S machine profile: `printable_area` 256×256 with an exclusion rectangle (0,0)–(18,28) (`bed_exclude_area`), `printable_height` **250** (not 256). `BuildVolume.fits()` therefore tests the model's size against 256×256×250 and conservatively rejects any model whose XY footprint could touch the excluded corner (message mentions "excluded"). The test shows a 255 mm tall model is rejected where the nominal volume would accept it. The Phase A validation engine still defaults to a nominal 256³ volume; this is reported as a finding and `generate_design(build_volume=...)` accepts the effective one (the B9 benchmark uses 256×256×250).

## Error handling (each tested)
`cli_not_found`, `unsupported_format` (STEP/other formats: the CLI does not accept STEP – a STL/3MF must be exported first), `invalid_model` (missing, empty, unreadable or faceless STL), `missing_profile`, `exceeds_build_volume`, `timeout` (child process group killed, verified with a fake CLI that spawns a child), `slicer_exit` (non-zero exit with stderr tail), `slicer_reported_error` (result.json with non-zero `return_code`), `incomplete_result` (exit 0 but no outputs), `unparsable_result`, `os_error`. A failed job still writes `slice_result.json` with `ok: false`; `raise_on_error=True` raises `SlicerError(kind=…)`.

## Real results (Bambu Studio 02.08.02.61, P1S profiles from printerbot, `reports/data/b9_slice_summary.json`, 5 runs each)
| Model | Wall s (median / max) | Filament | Est. print time | Support |
|---|---|---|---|---|
| mounting_plate (default) | 0.44 / 0.45 | 21.04 g | 1871 s (31.2 min) | none |
| enclosure_base (default) | ≈2.3 / 2.37 | 28.32 g | 2603 s (43.4 min) | none |
| example_enclosure rev_002 base (project record) | – | 29.50 g | 2668.8 s | none |

Overall slice wall time p50 1.36 s, p95 2.32 s, max 2.37 s (target < 15 s). Estimates come from the slicer's own result; they are not compared with a physical print. The profile layer height/nozzle are the printerbot defaults and are not a confirmed printer setting.

## Bug found by real slicing, fixed
The slicer runs with `cwd=output_dir`, so relative `--outputdir`/profile/model paths broke in the real CLI although fake-CLI tests passed. `slice()` now resolves all paths to absolute; regression test `test_relative_output_dir_real_slice` runs a real slice from a relative directory.

## Tests (17)
Effective vs nominal volume, fits logic, bad profiles, parsers (G-code header, support features), CLI discovery/missing CLI, unsupported format and invalid models, missing profile, oversize model, four parametrised failure modes (crash, no output, garbage, slicer-reported error), timeout with process-group kill, fake success (command is a list, results parsed), sequential multi-model run that continues after a failure, a real offline slice, and the relative-path real slice. The two real-slice tests and profile tests skip if Bambu Studio or the printerbot profiles are missing.

## Not done / limits
- STEP input is not supported by the CLI; 3MF is accepted as input only as produced by the slicer or compatible tools (not separately exercised beyond export).
- Support parsing uses G-code feature markers; it is reliable for "no support" but the support material amount is not broken out.
- OrcaSlicer was not investigated (not required).
- Nothing was sent to a printer.
