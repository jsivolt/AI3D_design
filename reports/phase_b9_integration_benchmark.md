# Phase B9 – Integration & low-power host benchmark

Host: AI-05, Intel N97 (4C/4T), 15.7 GiB RAM, 4 GiB swap (3868 MiB already used by other users' processes before the tests and untouched), no GPU, Ubuntu 22.04, Python 3.10.12, CadQuery 2.7.0, Bambu Studio 02.08.02.61.
Raw data: `reports/data/` (`phase_b_*`, `b9_*`, `b_examples.json`); runner `scripts/b9_benchmark.py`, `scripts/b9_tests_3x.sh`. Other services were only observed passively (`b9_host_top_rss.txt`); no P1S MCP / printerbot process was found; nothing was stopped, cleaned or contacted.

## 1. Regression and automated tests
| Check | Result |
|---|---|
| Phase B baseline before changes (Phase A code, HEAD `5c725b9`) | 42 passed, 1:22, peak RSS 646 MB |
| Phase A's original 42 tests after all Phase B changes (`phase_b_phaseA_regression.log`) | **42 passed**, 74.8 s, peak RSS 639 824 KiB – no regression |
| Full suite, 180 tests (42 Phase A + 138 Phase B), run 1 / 2 / 3 | **180 passed** / **180 passed** / **180 passed** |
| wall time 1 / 2 / 3 | 115.1 s / 111.3 s / 113.1 s |
| peak RSS 1 / 2 / 3 | 902 656 / 885 088 / 891 272 KiB (≈ 0.86 GiB) |

Logs: `phase_b_test_run_{1,2,3}.log`, `phase_b_test_time_{1,2,3}.log`, `phase_b_test_runs.txt`. The loops overlapped with some interactive work on the same host, so timings are slightly noisy. Tests per file: B2 35, B3 32, B4 11, B5 18, B6 17, B7 8, B8 10, B9 7 (138) + Phase A 42.

## 2. Functional integration (`tests/test_b9_integration.py`)
Config → template registry → SDK → assembly → validation → STEP/STL → (slicer) → revision.
| Case | Config | Parts | Result |
|---|---|---|---|
| parametric electronic enclosure | `configs/templates/electronic_enclosure.yaml` | base, lid, mock PCB | ok, validation WARNING, assembly checks without FAIL |
| mechanical mounting plate | `configs/mounting_plate.yaml` | 1 | ok, REVIEW |
| L-bracket | `configs/l_bracket.yaml` | 1 | ok, WARNING |
| PCB holder | `configs/pcb_holder.yaml` | tray + mock PCB | ok, REVIEW, no assembly FAIL |
| multi-part structure | `configs/adjustable_support.yaml` | base + slider | ok, REVIEW, no assembly FAIL |
| **full flow config → offline slice → revision** | project `flow` from the mounting_plate template | | project created; real Bambu Studio slice of the revision's STL ok; slice recorded in the manifest; hashes verified; `revise(thickness=6)` produces rev_002 with a larger volume |

Every exported STEP reloads as a valid solid. The example project `projects/example_enclosure` (config → revisions → slice recorded) and the examples run by `scripts/b_examples.py` (33 examples, no problems, 13.4 s) provide additional evidence.
No template ends with an unqualified PASS; overall WARNING/REVIEW stems from the intentionally conservative heuristic checks (never PASS when undecidable), not from geometry errors (no FAIL).

## 3. Performance (single worker, `b9_w1_trim_*`)
Per job: build + STEP/STL export + full geometry validation (B-rep and mesh, print checks) against the effective 256×256×250 volume.
| Metric | Value | Target | |
|---|---|---|---|
| Electronic enclosure build+export+validate (median/max) | 3.27 / 3.6 s (build 0.56, export 0.86, validate 1.84) | < 5 s generation | met |
| Validation of the heaviest model (enclosure) | 1.84 s median, 1.90 s max overall | < 10 s | met |
| Slice, single part (`b9_slice_summary.json`) | 0.45 s (mounting plate), 2.3 s (enclosure base) | < 15 s | met |
| Worker peak RSS (VmHWM) | 785 MiB (996 MiB without trimming) | ≤ 2 GiB | met |
| Valid-job success | 99/99 | 100 % | met |
| Latency per job p50 / p95 / max | 0.442 / 3.27 / 3.36 s | | |
| Throughput | 60.4 jobs/min (mixed 9 templates) | | |
| CPU utilisation (host mean) | 40 % (load1 max 1.96) | | |
| Slice wall p50 / p95 / max (10 slices) | 1.36 / 2.32 / 2.37 s | | |
| Disk | / 38 % used (278 GB free); repo outputs 29 MB, projects 3.7 MB | | |

Per-template median wall time (s): enclosure 3.27, ventilation_panel 1.64 (the most complex besides the enclosure: slot grid Booleans), pcb_holder 0.73, spacer 0.47, adjustable_support 0.44, cable_clip 0.43, u_bracket 0.30, mounting_plate 0.29, l_bracket 0.25. The cost is dominated by validation (exact interference/wall-thickness checks and mesh checks) and the Booleans in the enclosure and the ventilation grid; no template is near a target limit, so no optimisation was made. CPU temperature was readable: peak 88–92 °C during the runs (minimum sampled 66 °C) – the N97 host runs hot; nothing was throttled by us, but sustained use deserves attention.

## 4. Stability (100 consecutive jobs per run)
Each 100-job run is 99 valid jobs (9 templates, round robin) plus one injected invalid-parameter job (job 50, expected `ConfigError`), to test recovery after an error.
| | w1 (no trim) | w1_trim (default recommendation) | w2_trim (2 workers) |
|---|---|---|---|
| wall | 92.0 s | 99.4 s | 62.1 s |
| valid success | 99/99 = 100 % | 99/99 = 100 % | 99/99 = 100 % |
| injected failure rejected | yes | yes | yes |
| jobs after the failure OK | 49/49 | 49/49 | 49/49 |
| latency p50 / p95 / max | 0.449 / 3.28 / 3.44 | 0.442 / 3.27 / 3.36 | 0.584 / 3.93 / 4.02 |
| mean latency first / second half | 0.905 / 0.919 | 0.901 / 0.907 | 1.10 / 1.12 |
| worker RSS first-10 → last-10 mean | 578 → 860 MiB | 554 → 614 MiB | – |
| RSS slope | 2.76 MiB/job | 0.55 MiB/job | – |
| worker peak HWM | 996 MiB | 785 MiB | 768 MiB per worker |
| threads max / fds max | 10 / 13 | 10 / 13 | 10 / 15 |
| temp-dir residue after | 0 | 0 | 0 |
| MemAvailable minimum | 5567 MiB | 5704 MiB | 5411 MiB |
| swap in / out (pages, system-wide) | 0 / 0 | 17 / 0 | 7 / 156 |
| peak CPU temp | 88 °C | 92 °C | 89 °C |
| CPU utilisation | 41.5 % | 40.4 % | 67.1 % |
| pauses for resource shortage | 0 | 0 | 0 |

Findings:
- **No process/thread/fd leak and no temp-file residue**; latency does not drift (<2 % between halves); the worker recovered from the injected failure every time.
- **RSS growth is allocator retention, not a Python-object leak.** Without intervention RSS rose ~2.8 MiB/job. A separate diagnostic showed RSS plateauing at ~618 MiB after `gc.collect()` + `malloc_trim(0)` (`ai_cad.utils.memory.release_memory`) while plain runs climbed 605 → 748 MiB over the same jobs. Even untrimmed, 2 GiB would only be reached after ~500 jobs (extrapolation, not measured). Recommendation: call `release_memory()` after each job (cost ≈ 8 % throughput in these runs) or recycle workers periodically.
- **2 workers** were run because MemAvailable stayed ≈ 5.4 GiB: throughput rose 60 → 97 jobs/min (+60 %) at the price of +30 % p50 and +20 % p95 latency and a higher load (3.3 on 4 cores). The 156 swap-out pages were system-wide and cannot be attributed to this benchmark (other users' processes hold 3.9 GiB of the 4 GiB swap; swap used did not change). Because swap is almost full and the host is shared, **the default remains 1 worker**; 2 workers are acceptable for batch jobs when nothing latency-sensitive runs.
- The harness aborts/pauses if MemAvailable falls below a threshold (`--min-avail-mib`); it never triggered. Swap was never touched or cleaned.

## 5. Targets
| Target | Result |
|---|---|
| enclosure generation < 5 s | met (3.3 s incl. export and validation) |
| validation < 10 s | met (≤ 2 s) |
| single-part slice < 15 s | met (≤ 2.4 s) |
| single-worker peak < 2 GiB | met (≤ 0.97 GiB) |
| 100 consecutive valid jobs 100 % | met (3 runs × 99 valid) |
| full test suite 3× passing | met (180/180 ×3) |
No validation was skipped and no geometric precision reduced to reach these.

## 6. Not covered
Long soak beyond 100 jobs per run; models far more complex than the nine templates; concurrency beyond 2 workers; real hardware timing noise from other users' processes; no comparison of slicer estimates with real prints.
