# Benchmark guide

How the Phase B performance and stability numbers were produced, and how to reproduce them. Full results: `reports/phase_b9_integration_benchmark.md`; raw data: `reports/data/b9_*`.

## Tools
```bash
.venv/bin/python scripts/b9_benchmark.py --jobs 100 --workers 1 --label w1_trim --trim      # stability + latency
.venv/bin/python scripts/b9_benchmark.py --jobs 100 --workers 2 --label w2_trim --trim      # 2-worker evaluation
.venv/bin/python scripts/b9_benchmark.py --slice --label slice                               # real offline slices (needs Bambu Studio)
scripts/b9_tests_3x.sh                                                                       # full test suite 3x with /usr/bin/time
```
A job = template config → generate → STEP/STL export → full geometry validation (effective volume 256×256×250), in a fresh temp directory that is deleted afterwards (residue is counted). Nine templates run round-robin; job 50 is an intentionally invalid configuration to check error recovery.
The runner samples `/proc` (CPU, MemAvailable, swap, worker RSS/threads/fds), `/proc/vmstat` (swap in/out pages) and `/sys` thermal zones at ~1 s intervals. It is passive: it never signals other processes and pauses (recording the reason) if MemAvailable falls below `--min-avail-mib` (default 1500). It never touches swap.

## Output files (`reports/data/`)
`b9_<label>_jobs.csv` (one row per job: phases, wall, RSS, HWM, threads, fds, status), `b9_<label>_samples.csv` (time series), `b9_<label>_summary.json` (p50/p95/max, trends, resource minima/maxima), `b9_<label>_stdout.txt`, `b9_slice_summary.json`, `b9_host_top_rss.txt` (passive process listing), `phase_b_test_run_N.log`/`phase_b_test_time_N.log`/`phase_b_test_runs.txt` (test loops).

## Results in short (this host: Intel N97, 4 cores, 15.7 GiB, no GPU)
| | 1 worker | 1 worker + `release_memory` | 2 workers + `release_memory` |
|---|---|---|---|
| 100 jobs wall | 92.0 s | 99.4 s | 62.1 s |
| valid success | 100 % | 100 % | 100 % |
| latency p50 / p95 / max | 0.45 / 3.28 / 3.44 s | 0.44 / 3.27 / 3.36 s | 0.58 / 3.93 / 4.02 s |
| worker peak RSS (HWM) | 996 MiB | 785 MiB | 768 MiB |
| RSS slope | 2.76 MiB/job | 0.55 MiB/job | – |
Enclosure generation + export + validation ≈ 3.3 s; slices 0.45–2.4 s; test suite 180 tests ≈ 111–115 s, peak RSS ≈ 0.9 GiB.

## Guidance
- Default to one worker; call `ai_cad.utils.memory.release_memory()` after each job in long-running processes (RSS growth is glibc heap retention, not a leak).
- Two workers give ≈ +60 % throughput but higher latency and load; the host swap is nearly full from other users, so use them only when nothing latency-sensitive is running.
- Reported peak CPU temperature was 88–92 °C under load.
- Do not compare numbers across hosts; re-run on the target machine.
- Swap activity in the reports is system-wide (`/proc/vmstat`) and not attributable to the benchmark alone.
