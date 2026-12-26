# Phase A8 – CLI & Automated Testing

## CLI (`python -m ai_cad`)
`generate --config`, `validate --input`, `calibration`, `info --input`; global `-v`, `--log-file`; `--set key=value` overrides. Exit codes: 0 ok, 1 unexpected, 2 config/parameter error, 3 geometry/file error, 4 validation FAIL. Logging via `ai_cad.*` loggers.

## Tests: 42 across 6 files
test_cad_basics (4: volume/bbox, union/cut, holes/fillet/chamfer/shell, assembly fit & interference), test_params (13, parametrised), test_enclosure (7: export, dimensions, STEP round-trip, clearances, parameter change, features off, interference), test_validation (9: mesh integrity, open mesh, inverted normals, components, invalid B-rep, empty shape, heuristics, directory outputs, corrupt files), test_calibration (4), test_cli (5: generate/validate/info, override, error exit codes, FAIL exit code, calibration).

## Three consecutive full runs (`reports/data/test_runs.txt`, `test_run_N.log`)
| Run | Result | pytest time | Wall time |
|---|---|---|---|
| 1 | 42 passed, rc 0 | 75.59 s | 77.99 s |
| 2 | 42 passed, rc 0 | 75.23 s | 77.37 s |
| 3 | 42 passed, rc 0 | 75.78 s | 77.92 s |

Pass rate 126/126 = 100 %; timing spread < 0.6 s → stable. Slowest: `test_calibration_cli` 19 s, calibration fixture setup 15 s.
