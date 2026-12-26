# Phase B8 – Design project & revision management

Code: `src/ai_cad/projects/store.py`; guide `docs/project_revision_guide.md`; tests `tests/test_b8_projects.py` (10); example `projects/example_enclosure/` (rev_001 default, rev_002 with `enclosure.width_mm=64`, note "widen enclosure").

## Layout
```
projects/<name>/project.yaml  history.json
projects/<name>/revisions/rev_NNN/{design.yaml, manifest.json, models/, previews/, validation/}
```
Per revision: resolved design, STEP/STL models, preview PNG, validation JSON/MD, and `manifest.json` containing the parameters, parent, status, SHA-256 and size of every file, per-model metrics (volume, bbox), validation summary, environment versions (python, platform, ai-cad, cadquery, cadquery-ocp, trimesh, numpy, pydantic, PyYAML) and, when recorded, the slice result.

## Behaviour
- `create`, `revise` (parameter overrides on top of the latest or a chosen base revision, with note), `history`, `diff` (parameter changes added/changed/removed plus per-file volume/bbox deltas), `verify` (re-hash files, reports problems), `rollback` (creates a **new** revision from an old design – history is never rewritten), `record_slice` (once per revision).
- **Atomic delivery:** a revision is built in a hidden `.tmp_rev_NNN_<pid>` directory and published with one rename; `history.json` is written via temp file + `os.replace`. A failed generation leaves no partial revision directory, is recorded in history as `status: failed` with the error, and its number is not reused; failed entries are never "latest". A failed `create` leaves no project.
- **No overwriting:** old revisions are never modified (test hashes every file of rev_001 before and after a revise); project names and revision ids are validated against path traversal.
- **Equivalence:** same parameters + environment give the same volume and bbox (rollback test, relative 1e-9); STEP bytes are not required to match (timestamps).

## CLI
`python -m ai_cad project [--root DIR] create NAME [--template T|--config F] [--set k=v]`, `revise NAME --set k=v [--note]`, `history NAME`, `diff NAME --from rev_001 --to rev_002`, `verify NAME --rev R`, `rollback NAME --to R`; `--no-previews` skips preview images. Exit codes: 0 ok, 2 config error, 6 project error.

## Example project result
- rev_001: status ok, validation WARNING, 5.8 s; rev_002: ok, WARNING, 5.6 s (includes validation and previews).
- Diff rev_001→rev_002: `enclosure.width_mm 60 → 64`.
- A real offline slice of rev_002's `base.stl` was recorded in the manifest: Bambu Studio 02.08.02.61, 29.50 g, 2668.8 s estimated, no support; `verify` returns no problems.

## Tests (10)
Layout and manifest (hashes match, environment recorded, no temp residue); revise/diff/history without touching rev_001; rollback equivalence; failed revision recorded, no residue, number not reused; tamper detection (appended byte → "hash mismatch", restored → ok); slice recorded once; invalid/duplicate/unknown names and path traversal; failed create leaves nothing; parameter diff helper; CLI flow incl. exit codes 2 and 6.

## Limits
Single-writer assumption (no cross-process locking beyond the pid-specific temp dir; concurrent revisions on the same project could race for the same number); the history timestamps use the host clock.
