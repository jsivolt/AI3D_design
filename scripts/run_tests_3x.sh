#!/usr/bin/env bash
# Runs the full pytest suite three consecutive times and records result + wall time per run.
cd "$(dirname "$0")/.."
mkdir -p reports/data
: > reports/data/test_runs.txt
for i in 1 2 3; do
  start=$(date +%s.%N)
  PYTHONWARNINGS=ignore .venv/bin/python -m pytest -p no:cacheprovider --durations=8 > reports/data/test_run_$i.log 2>&1
  rc=$?
  end=$(date +%s.%N)
  echo "run=$i rc=$rc wall_s=$(echo "$end - $start" | bc) summary=$(tail -1 reports/data/test_run_$i.log)" | tee -a reports/data/test_runs.txt
done
