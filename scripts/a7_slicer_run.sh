#!/usr/bin/env bash
# Offline slicing with Bambu Studio CLI. Slices only; never contacts a printer.
set -euo pipefail
cd "$(dirname "$0")/.."
P=${PROFILE_DIR:-$HOME/printerbot/profiles/generated}   # read-only reuse of existing P1S/PLA/0.20mm profiles
M="$P/machine/Bambu_Lab_P1S_0.4_nozzle.json"; PR="$P/process/0.20mm_Standard_@BBL_X1C.json"; F="$P/filament/Bambu_PLA_Basic_@BBL_P1S_0.4_nozzle.json"
mkdir -p outputs/slicer/_datadir
python3 - "$PR" outputs/slicer/process_support_on.json <<'PY'
import json, sys
d = json.load(open(sys.argv[1])); d["enable_support"] = "1"; d["name"] = "0.20mm Standard @BBL X1C (support on)"
json.dump(d, open(sys.argv[2], "w"), indent=2)
PY
slice() { # name stl process
  mkdir -p outputs/slicer/$1; ( cd outputs/slicer/$1; bambu-studio --debug 2 --datadir ../_datadir --slice 0 --outputdir . --export-3mf $1.3mf --load-settings "$ROOT$M;$3" --load-filaments "$F" "$2" > slice.log 2>&1 ); echo "$1 rc=$?"; }
ROOT=""
slice base "$PWD/outputs/base.stl" "$PR"
slice lid "$PWD/outputs/lid.stl" "$PR"
slice base_support "$PWD/outputs/base.stl" "$PWD/outputs/slicer/process_support_on.json"
