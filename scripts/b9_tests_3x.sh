#!/usr/bin/env bash
# Phase B: runs the complete suite (Phase A + Phase B tests) three consecutive times; logs go to reports/data/phase_b_test_run_N.log.
# Phase A logs (test_run_*.log) are left untouched.
cd "$(dirname "$0")/.."
mkdir -p reports/data
: > reports/data/phase_b_test_runs.txt
for i in 1 2 3; do
  start=$(date +%s.%N)
  PYTHONWARNINGS=ignore /usr/bin/time -v -o reports/data/phase_b_test_time_$i.log \
    .venv/bin/python -m pytest -p no:cacheprovider --durations=10 > reports/data/phase_b_test_run_$i.log 2>&1
  rc=$?
  end=$(date +%s.%N)
  rss=$(grep "Maximum resident" reports/data/phase_b_test_time_$i.log | awk '{print $NF}')
  echo "run=$i rc=$rc wall_s=$(echo "$end - $start" | bc) max_rss_kib=$rss summary=$(tail -1 reports/data/phase_b_test_run_$i.log)" | tee -a reports/data/phase_b_test_runs.txt
done
