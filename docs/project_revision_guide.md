# Project & revision guide

A project is a directory that records every design revision: the parameters, the generated models, validation, previews and (optionally) a slice result, plus file hashes and tool versions.

```
projects/example_enclosure/
├── project.yaml                # name, template, created time, description
├── history.json                # one entry per revision attempt (ok/failed), action, note, parameter changes
└── revisions/
    ├── rev_001/
    │   ├── design.yaml         # full design config of this revision
    │   ├── manifest.json       # SHA-256 of every file, environment/engine versions, metrics, validation, slice record
    │   ├── models/             # STEP / STL / assembly / design_resolved.json
    │   ├── previews/           # PNG preview(s)
    │   └── validation/         # validation.json / validation.md
    └── rev_002/
```
A real example (enclosure with mock PCB, software test only) is committed in `projects/example_enclosure/` (rev_001 default, rev_002 width 60→64 mm with a recorded offline slice).

## CLI
```bash
python -m ai_cad project create example_enclosure [--template electronic_enclosure] [--config cfg.yaml] [--set key=value] [--note "…"] [--no-previews]
python -m ai_cad project revise example_enclosure --set enclosure.width_mm=64 --note "widen" [--base rev_001]
python -m ai_cad project history example_enclosure
python -m ai_cad project diff example_enclosure --from rev_001 --to rev_002
python -m ai_cad project rollback example_enclosure --to rev_001      # creates a NEW revision with rev_001's parameters
python -m ai_cad project verify example_enclosure --rev rev_002       # re-hash all files against the manifest
python -m ai_cad project list
```
Global option: `--root projects` (default). Exit code 6 means a project error (unknown project/revision, duplicate name, invalid name `[A-Za-z0-9_-]+`); a failed generation returns the config/geometry code and is recorded as a failed revision.

## Guarantees
- **No overwriting.** A revision is built in `revisions/.tmp_rev_NNN_<pid>` and published with one `rename`. A crash leaves only a `.tmp_*` directory, never a half-written revision.
- **Failed revisions are recorded** in `history.json` (status `failed`, error text); their numbers are not reused. A failed `create` removes the empty project directory.
- **Rollback is a new revision**; old revisions stay untouched.
- **Traceability.** `manifest.json` holds per-file SHA-256, Python/cadquery/OCP/trimesh/numpy/pydantic/Bambu Studio versions, geometric metrics (volume, bounding box, solid count from the STEP files), the validation summary and, when recorded, the slice summary (`Project.record_slice`, once per revision).
- **Reproducibility.** The same parameters in the same environment give geometrically equivalent models (volume/bbox/solid count are compared in the tests). STEP files differ byte-wise because of header timestamps, so SHA-256 is an integrity check of a given revision, not a cross-run equality test.
- `diff` reports changed/added/removed parameters, per-file same/different, and metric deltas such as volume.

## Python
```python
from ai_cad.projects import ProjectStore
store = ProjectStore("projects")
p = store.create("demo", "mounting_plate", previews=False)
rev2 = p.revise({"thickness": 6}, note="thicker")
print(p.diff("rev_001", rev2)["metrics"])
print(p.verify(rev2)["ok"])
```
