# Design correction suggestions

`ai_cad.correction.suggest.suggest(findings, template, parameters, ctx)` returns structured `Suggestion` objects (`issue_id, affected_part, affected_feature, current_parameter, recommended_parameter, reason, expected_effect, confidence, requires_user_review`). Nothing is changed automatically.

A suggestion carries a parameter `patch` only when the issue maps to an allow-listed parameter of the template (`correction/params.py`). Others (orientation, splitting, hole moves) are advice only.

Patch application (`correction/patch.py`):
1. `load_patch` reads YAML with `safe_load`; unknown keys rejected (no code execution).
2. `validate_patch`: allow-list, finite numbers, range 1/5× to 5× of the current value, and a full template-schema parse.
3. `apply_patch` requires `confirmed_by`, creates a **new** revision (old ones untouched), re-validates with the engine and records the result.

CLI: `python -m ai_cad suggest NAME --rev rev_001 [--write-patch p.yaml]` (read-only), `python -m ai_cad patch NAME --patch p.yaml --confirm-by alice`.
