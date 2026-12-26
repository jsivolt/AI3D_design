# Phase C6 – Slicer feedback & toolpath validation

Module `validation/toolpath.py` (`docs/slicer_feedback.md`), reusing `BambuSlicer`/`SliceResult` (B6). Offline only; the printer is never contacted.

G-code parser handles G90/G91, M82/M83, G92, G0/G1/G2/G3 (arcs sampled), retraction/travel/print state, `; FEATURE:` blocks, `; Z_HEIGHT`, layers, and the printer start/end sections. Start/end code and Custom/Skirt/Flush features are excluded from the model extents, so homing, wipe and purge moves are not reported as the part leaving the build volume (tested). Cross-checks: slice size vs CAD size (units), effective build volume incl. exclusion zone, empty layers, support/bridge/floating-shell markers vs the CAD predictions, slicer warnings, 3MF/G-code integrity (truncated G-code and broken 3MF detected), failed slice → FAIL, unknown markers → REVIEW.

Tests: `tests/test_c6_toolpath.py` (12 real parser/slice tests) and the C11 end-to-end test (spacer → real slice → feedback → readiness).

## Real example: L-bracket (`reports/data/c12_slicer_feedback_l_bracket.json`)
Slice OK (est. print time 1207.7 s, filament 4.41 g). 9 of 11 feedback findings PASS (status, G-code and 3MF integrity, toolpath within the effective volume, size consistency, no empty layers, first layer, no support markers, no slicer warnings). Two are not PASS:
* `slicer.bridge_markers` REVIEW: the slicer marked 1945 mm of bridge and 9 mm of overhang-wall extrusion although the CAD analysis predicted only two small overhang regions (1.4 mm²). Bambu Studio also uses bridge extrusion over sparse infill, so the two cannot be reconciled automatically – hence REVIEW, not a verdict.
* `slicer.floating_shell` WARNING: 679 mm of 'Floating vertical shell' extrusion reported by the slicer; the cause (e.g. a genuinely thin/overhanging region of the bracket) has not been investigated further.
This is a real disagreement between the CAD prediction and the slicer output; it is reported, not smoothed over. Slicer-derived values are estimates; nothing was printed.

## Limits
Thin walls “lost by the slicer” are inferred from layer/perimeter markers and are REVIEW-level; only Bambu Studio 02.08.02.61 output formats are known to parse; other slicers are untested.
