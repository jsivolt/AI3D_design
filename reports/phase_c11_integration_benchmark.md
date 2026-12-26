# Phase C11 – Integration & performance validation

Host: AI-05, Intel N97 4C/4T, 15.7 GiB, no GPU; Python 3.10.12, CadQuery 2.7.0, Bambu Studio 02.08.02.61 (offline CLI only, no printer contact).
Raw data: `reports/data/c11_templates.json`, `c11_stability.csv`, `c11_stability_summary.json`, `phase_c_test_run_{1,2,3}.log`, `phase_c_test_time_N.log`, `phase_c_test_runs.txt`.

## 1. Automated tests (3 consecutive full runs)
| run | result | wall | max RSS |
|---|---|---|---|
| 1 | 310 passed | 212.5 s | 1.26 GiB |
| 2 | 310 passed | 210.4 s | 1.27 GiB |
| 3 | 310 passed | 218.5 s | 1.27 GiB |

310 = 180 original (A 42 + B 138, no regression) + 130 new (C1 14, C2/C4/C5 24, C3 13, C6 12, C7 7, C8 9, C9 16, C10 14, C11 integration 17, CLI 4). The baseline run before Phase C (C0) also passed 180/180.

## 2. Integration cases (`tests/test_c11_integration.py`)
* All 9 templates run through quick validation (parametrised) – none crashes; verdicts below.
* Electronic enclosure with a local thin wall → detected (thickness stage, location reported).
* PCB inside enclosure: overlap at z=8 → FAIL interference; at z=30 → PASS clearance.
* 256×240×10 box → FAIL `print.build_volume` against the real P1S profile (exclusion zone).
* L-bracket orientations produce different scores; overhang/bridge fixtures rated HIGH risk.
* End-to-end spacer: config → project → full engine → orientation → **real offline slice** → slicer feedback → slice record → readiness → revision record.
* New revision invalidates the previous approval (stale); regression test for pcb_holder solid count.

## 3. Per-template performance (5 repeats, 1 real slice each)
Seconds; validation counts are PASS/WARNING/FAIL/REVIEW/SKIPPED (full mode).
| template | gen p50 | quick p50 / p95 | full verdict (counts) | full p50 / p95 | orient p50 | slice | est. print time / filament |
|---|---|---|---|---|---|---|---|
| enclosure | 1.59 | 3.64 / 3.77 | FAIL (76/4/16/10/1) | 9.55 / 9.72 | 10.38 | 2.28 | 2603 s / 28.32 g |
| mounting_plate | 0.10 | 0.61 / 0.66 | WARNING (24/1/0/3/0) | 1.30 / 1.32 | 5.95 | 0.44 | 1876 s / 21.04 g |
| l_bracket | 0.06 | 0.32 / 0.32 | WARNING (22/2/0/5/0) | 1.27 / 1.42 | 3.21 | 0.34 | 1208 s / 4.41 g |
| pcb_holder | 0.36 | 0.97 / 1.04 | WARNING (42/1/0/3/1) | 2.31 / 2.34 | 5.30 | 0.80 | 1511 s / 13.36 g |
| adjustable_support | 0.13 | 0.44 / 0.50 | WARNING (51/2/0/4/0) | 1.78 / 1.91 | 3.78 | 0.29 | 1036 s / 7.79 g |
| u_bracket | 0.06 | 0.46 / 0.47 | WARNING (23/1/0/6/0) | 1.81 / 1.84 | 3.92 | 0.45 | 1281 s / 5.43 g |
| spacer | 0.02 | 0.49 / 0.51 | WARNING (24/1/0/3/0) | 0.85 / 0.85 | 1.26 | 0.89 | 611 s / 0.59 g |
| cable_clip | 0.10 | 1.21 / 1.28 | FAIL (22/3/4/4/0) | 2.47 / 2.53 | 2.21 | 0.94 | 652 s / 0.98 g |
| ventilation_panel | 0.97 | 2.62 / 2.76 | WARNING (24/1/0/3/0) | 6.63 / 6.74 | 9.49 | 1.01 | 1500 s / 10.35 g |

All 9 offline slices succeeded. Print time/filament are Bambu Studio estimates, not measurements.
Targets: Quick P95 over templates 3.77 s (target < 5) – met; Full P95 9.72 s (target < 30) – met. No precision was reduced and no checks were skipped to get there.

Verdict explanations (real findings, not hidden):
* **enclosure FAIL** – thin regions (~0.335 mm) around corner screw bosses and the lid-lip relief slivers in the Phase A enclosure design; genuine geometry features of that design, not tool errors.
* **cable_clip FAIL** – sharp wedge tips (0.011 mm) left by the opening cut; genuine.
* Other templates are WARNING/REVIEW because of assumed (uncalibrated) material rules, heuristic items and manual-review items; none can reach PASS without calibration/review by design.
* An earlier benchmark run reported pcb_holder/adjustable_support FAIL; this was a defect (Phase A solid-count expectation applied to template outputs), fixed and regression-tested; the table above is from the re-run.

Memory: the cumulative single-process script reached 1.45 GiB for the first 8 templates and **2.58 GiB (2636 MiB) after ventilation_panel** – above the 2 GiB preference when everything runs in one process. The queue worker runs each job in its own subprocess (and recycles), whose RSS in the stability test stayed far lower (below). Temperature during this run 73 → 85 °C; swap-out 0.

## 4. Stability (`scripts/c11_benchmark.py stability`)
500 mixed jobs in 10.9 min (the "500 jobs or 30 min" option), single worker:
* 417 valid jobs: 334 completed with a non-FAIL verdict, 83 completed with a geometry FAIL verdict (all cable_clip – a deterministic real verdict; the job itself succeeded). **Counting "success" as tool completion: 417/417; counting only non-FAIL designs: 334/417 (80 %).** Both are stated so the 100 % target is not overstated.
* 83 injected failures (21 crash, 21 timeout, 20 invalid params, 21 corrupt input): all detected, isolated, worker kept running (83/83 recovered).
* Valid-job latency p50 0.70 s, p95 5.22 s, max 5.44 s; first-fifth p50 0.711 vs last-fifth 0.695 (no drift).
* Parent RSS 552 → 1247 MiB (max 1275), plateau after ~job 300; threads 10→10; fds 5→5; no temp residue.
* Max CPU temp 90 °C (pause threshold in this run was 90; not triggered). MemAvailable ~9.1–9.6 GiB; swap-out delta 0 (swap-in +120 pages).
* The RSS growth (552→1247 MiB) is real; it is bounded within this run but the 2 GiB per-worker target held only for the observed range. `recycle_after_jobs` bounds it in production.

## 5. Not done / limits
* Temperatures of 85–90 °C were reached under load; the temperature pause logic is tested but did not need to engage. Thresholds were not tuned further.
* No physical print; all print times, supports and tolerances are software predictions.
* Two-worker mode was not benchmarked in Phase C (default single worker retained).
