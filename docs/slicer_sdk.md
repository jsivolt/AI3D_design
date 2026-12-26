# Slicer SDK (Bambu Studio, offline)

`ai_cad.slicer.BambuSlicer` wraps the Bambu Studio command line that was validated in Phase A (`scripts/a7_slicer_run.sh`, `scripts/a7_slicer_parse.py`, both kept unchanged).
It slices a model to 3MF + G-code **on disk only**. It never connects to a printer, never uploads or starts anything, and never writes to `~/printerbot` or to any printer configuration.

```python
from ai_cad.slicer import BambuSlicer, ProfileSet
ps = ProfileSet.from_printerbot()            # reads ~/printerbot/profiles/generated/* (read only)
slicer = BambuSlicer()                       # SlicerConfig(executable=None, timeout_s=300, debug_level=2, keep_datadir=False)
print(slicer.version())                      # e.g. 02.08.02.61
result = slicer.slice("outputs/base.stl", ps.printer, ps.process, ps.filament, "outputs/slicer/base")
print(result.ok, result.filament_g, result.time_s, result.support_detected)
```
CLI: `python -m ai_cad slice --input outputs/base.stl --output outputs/slicer/base [--profile-dir D] [--support] [--timeout S]`.

## What it does
- Discovery order: explicit path, `$BAMBU_STUDIO_CLI`, `~/.local/bin/bambu-studio`, `PATH`. Version is parsed from `--help`.
- Input: STL and 3MF (the CLI rejects STEP; export STL first → `unsupported_format`).
- One work directory per job (`output_dir`, resolved to an absolute path because the slicer runs with that directory as cwd) with its own `--datadir`, removed afterwards.
- Subprocess: argument list, no shell, own session; on timeout the whole process group is killed.
- Outputs: `<model>.3mf`, `plate_1.gcode`, `slice.log`, `result.json` (slicer's), `slice_result.json` (SDK summary).
- Parsed: estimated print time, filament mass (g) and length (mm) from the G-code header, support detection from the G-code feature types (`support_detected`), the effective settings that were actually used.
- `support=True/False` writes a modified copy of the process profile into the job directory (the source profile is untouched).
- `slice_many(models, profiles, output_root)` slices sequentially, continues after a failed model, one directory per model.

## Effective build volume (not the nominal 256 mm cube)
`BuildVolume` is built from the machine profile: x/y extent from `printable_area`, height from `printable_height`, and the `bed_exclude_area` rectangles.
For the profile found in `~/printerbot` this gives **256 × 256 × 250 mm** with an excluded rectangle (0,0)–(18,28), so the usable height is 250, not 256.
`BuildVolume.fits(size)` is conservative about the exclusion zone (a footprint ≥ W−18 and ≥ L−28 cannot avoid it). A model that does not fit is rejected before slicing with `exceeds_build_volume`.
Phase A validation still assumes a nominal 256³ envelope by default; template generation can take the real one (`generate_design(..., build_volume=(256, 256, 250))`).

## Error kinds (`SliceResult.extra["error_kind"]`, `SlicerError.kind`)
`cli_not_found`, `unsupported_format`, `invalid_model`, `missing_profile`, `bad_profile`, `exceeds_build_volume`, `timeout`, `slicer_exit`, `incomplete_result`, `unparsable_result`, `slicer_reported_error`.
`slice(..., raise_on_error=False)` (the default for `slice_many`) returns a failed `SliceResult`; with `raise_on_error=True` it raises `SlicerError` (CLI exit 5).
A harmless "OSMesa / GLFW window" error in the log appears on this headless host even for successful slices.

## Limits
- Estimates come from the slicer with the profile that was passed; they are not measured print results.
- Only Bambu Studio 02.08.02.61 on this host has been exercised. OrcaSlicer is not installed or used.
- Support information is a feature-type count in the G-code, not a statement about print quality.
