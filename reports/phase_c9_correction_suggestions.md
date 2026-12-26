# Phase C9 – Design correction suggestions

`ai_cad.correction` (`docs/design_correction.md`). Suggestions contain all required fields plus `kind`, `patch`, `source` (the originating finding). Kinds: wall thickness, hole diameter, assembly clearance, standoff size, hole position, print orientation, overhang reduction, contact area, splitting oversize models, connector opening.

Parameter patches exist only for allow-listed template parameters (`params.py`), are validated (finite numbers, 1/5× to 5× range, full Pydantic schema), applied only with `--confirm-by`, produce a **new** revision, and are re-validated with the engine. Patch files are YAML `safe_load`ed data – no code execution. Nothing is applied automatically.

## Real examples
1. **Local issue → no patch** (`reports/data/c12_suggestions_cable_clip.json`): the cable clip's sharp-tip thin regions come from the opening cut while the global `wall` already meets the minimum. The module returns `recommended_parameter: null`, `patch: null`, confidence 0.4, `requires_user_review: true` instead of inventing a parameter change.
2. **Traceable patch** (`reports/data/c12_correction_example.json`, `scripts/c12_correction_demo.py`): a 1.0 mm mounting plate judged against a stricter assumed 1.5 mm wall rule → suggestion `thickness: 1.68` (4 × 0.42 mm line width) → confirmed patch → `rev_002` created, `rev_001` unchanged and still verifies, `rev_002` re-validated (overall WARNING, from assumed material rules / manual review items). Templates forbid walls below 1.0 mm, so a global thin wall can only be demonstrated with a stricter rule; this is stated openly.
3. **Phase A enclosure**: thin regions at the boss clearance cuts (0.335 mm base, lid-lip slivers) are local features and surface as advisory suggestions only.

Tests: `tests/test_c9_correction.py` (16): required fields, traceable patch, new revision plus revalidation, confirmation and base revision required, unsafe patches (unknown key, out of range, NaN, bool, code-like values) rejected before anything is created, no patch for non-template causes, advisory-only print issues, clearance deficit traced to the enclosure parameter.
