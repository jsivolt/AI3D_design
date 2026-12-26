# Phase C benchmark

Full results and raw data: `reports/phase_c11_integration_benchmark.md`, `reports/data/c11_*`.

Reproduce:
```
scripts/c11_tests_3x.sh                                    # 3 full test runs (310 tests)
.venv/bin/python scripts/c11_benchmark.py templates --repeats 5 --slice
.venv/bin/python scripts/c11_benchmark.py stability        # 500 mixed jobs incl. injected failures
```
Summary (AI-05, N97): quick validation P95 3.77 s, full validation P95 9.72 s over the 9 templates; 310/310 tests ×3 (~212 s each); 500-job stability: 417/417 valid jobs completed, 83/83 injected failures recovered, RSS plateau ~1.25 GiB, no fd/thread/temp leaks. A single in-process run over all templates peaked at 2.58 GiB RSS; use the queue worker (subprocess per job). CPU temperature reached 85–90 °C under load. Slice times and print-time estimates are Bambu Studio outputs, not physical measurements.
