# Phase C8 – Manual review & manufacturing readiness

`ai_cad.readiness.ReadinessManager` (`docs/manufacturing_readiness.md`). Append-only events in `<project>/readiness/<rev>.json`; reviews and approvals are bound to the design revision, parameter hash, SHA-256 of every model file, print-config hash and material.

States: DRAFT, GEOMETRY_FAILED, REVIEW_REQUIRED, SLICE_VALIDATED, APPROVED_FOR_TEST_PRINT, PHYSICALLY_VERIFIED. Geometry validation status is stored separately from readiness.

Rules verified by `tests/test_c8_readiness.py` (9) and the C11 tests:
* no validation → DRAFT; a geometry FAIL → GEOMETRY_FAILED and it cannot be accepted, hidden by a successful slice, or approved;
* ACCEPT_RISK needs a reviewer, comment and residual-risk statement; reviews never alter the automatic findings (they are read back unchanged);
* approval requires SLICE_VALIDATED; any change to parameters, model files, print config or material makes reviews/approvals STALE; a new revision starts as DRAFT;
* PHYSICALLY_VERIFIED requires a recorded real print (printer, date) and measurements; `physical_calibration` stays PENDING otherwise (it is PENDING now: no print was made);
* `withdraw` revokes an event with a reason; the event history is kept.

Structured, JSON-serialisable API for a future dashboard/MCP; CLI `review NAME validate|slice|status|add|approve|withdraw|physical`.

Test note: the unit tests use a hand-written slice record (documented in the file); the C11 end-to-end test uses a real offline slice.
Not verified: any real-world approval flow – no real printing, no identity check of approvers (names are free text).
