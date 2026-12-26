# Manual review and manufacturing readiness

`ai_cad.readiness.ReadinessManager(project, ctx, material)` stores an append-only event log in `<project>/readiness/<rev>.json`.

Two separate statuses: **geometry validation status** (from automatic findings) and **manufacturing readiness**:
`DRAFT → GEOMETRY_FAILED | REVIEW_REQUIRED → SLICE_VALIDATED → APPROVED_FOR_TEST_PRINT → PHYSICALLY_VERIFIED`.

Rules enforced in code:
* Reviews never modify the automatic findings; they are recorded next to them (reviewer, time, comment, evidence, residual risk, revision, SHA-256 of the model files).
* A geometry FAIL cannot be accepted or hidden; ACCEPT_RISK requires a residual-risk statement.
* Approval needs SLICE_VALIDATED. It records the design-parameter hash, model SHA-256 values, print config and material; any change makes reviews/approvals STALE.
* PHYSICALLY_VERIFIED requires a real print record (printer, date) with measurements; otherwise `physical_calibration` stays PENDING.

Methods: `record_validation, findings, add_review, approve_for_test_print, record_physical, withdraw, status, events`. CLI: `python -m ai_cad review NAME validate|slice|status|add|approve|withdraw|physical --rev rev_001`.
