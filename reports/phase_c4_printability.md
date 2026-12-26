# Phase C4 – FDM printability analysis

Module `validation/fdm.py` (`docs/printability_analysis.md`). Layer cross-sections (shapely) at the profile layer height (0.2 mm), compared with the previous layer expanded by the overhang reach (45° rule, ASSUMED generic rule); inputs: nozzle 0.4, line width 0.42, orientation, material rules, effective build volume.

Detects: overhang, bridge (span = distance between anchored edges), unsupported island, thin feature, narrow gap, small contact, first-layer footprint, tall slender column, potential support region + volume estimate, build-volume fit, body gaps. All findings are HEURISTIC (confidence ≤ 0.7) except the build-volume/footprint geometry; `print.real_print_quality` is always REVIEW (MANUAL).

## Verification on constructed solids (`reports/data/c12_printability_cases.json`, previews `outputs/phase_c/previews/c4_*_risk.png`)
| Case | Result |
|---|---|
| bridge (20 mm gap between two posts, 10 mm wide deck) | 1 bridge, HIGH; after a fix, span = 20 mm (anchor distance). The first implementation used the short side (10 mm) and under-reported; found during C12 and fixed with a regression test |
| T-shaped overhang | 1 overhang, HIGH |
| pillar with a hanging block | 1 unsupported island, HIGH |
| 1.5 mm radius, 30 mm column on a plate | slender-column warning (a column rising from a plate was initially missed; fixed) |
| 256×240×10 mm box | `build_ok = False` (cannot be placed around the plate exclusion zone) |
Unit tests: `tests/test_c2_c4_c5_analysis.py` (positive and negative: clean box has no island/bridge).

## Findings on templates
l_bracket: overhang WARNING (2 regions, 1.4 mm², supports may be needed); adjustable_support: slender post (11:1) WARNING; cable_clip: thin features at the clip tips.

## Limits
CAD-only prediction. Real supports/bridge paths come from the slicer (C6 compares them); print quality is unverified until a real print. Curved overhangs depend on layer discretisation; no material-specific cooling/bridging data exist yet.
