"""Correction example: a 1.0 mm mounting plate judged against a stricter (assumed) 1.5 mm wall rule -> suggestion -> confirmed patch -> new revision.
Writes reports/data/c12_correction_example.json. Original revision stays untouched."""
import json
import shutil
import sys
from pathlib import Path

import yaml

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))
from ai_cad.correction import apply_patch, suggest  # noqa: E402
from ai_cad.correction.patch import patch_from_suggestions  # noqa: E402
from ai_cad.materials.db import DataStatus  # noqa: E402
from ai_cad.projects.store import ProjectStore  # noqa: E402
from ai_cad.validation.context import ValidationContext  # noqa: E402
from ai_cad.validation.engine import ValidationEngine  # noqa: E402
from ai_cad.validation.material_rules import RuleValue  # noqa: E402

work = ROOT / "outputs" / "phase_c" / "projects"
shutil.rmtree(work / "plate_demo", ignore_errors=True)
d = yaml.safe_load((ROOT / "configs" / "mounting_plate.yaml").read_text())
d["parameters"]["thickness"] = 1.0
cfg = work / "plate_demo.yaml"
work.mkdir(parents=True, exist_ok=True)
cfg.write_text(yaml.safe_dump(d))
ctx = ValidationContext.nominal_context()
ctx.rules.values["min_wall_mm"] = RuleValue(1.5, DataStatus.ASSUMED, "demo: stricter assumed wall rule")
p = ProjectStore(work).create("plate_demo", config=cfg, previews=False)
rep = ValidationEngine(ctx, mode="quick").validate_directory(p.root / "revisions/rev_001/models")
sug = suggest(rep.findings, "mounting_plate", p.design("rev_001")["parameters"], ctx)
patch = patch_from_suggestions(sug, "mounting_plate", "rev_001")
res = apply_patch(p, patch, "demo-user", ctx, mode="quick")
out = {"before_overall": rep.overall, "suggestions": [s.to_dict() for s in sug if s.kind == "increase_wall_thickness"][:1], "patch": patch.to_dict(),
       "apply_result": res, "revisions": [h.get("rev") if isinstance(h, dict) else h for h in p.history()] if hasattr(p, "history") else None,
       "rev_001_unchanged": p.verify("rev_001") is not None}
(ROOT / "reports" / "data" / "c12_correction_example.json").write_text(json.dumps(out, indent=2, default=str))
print(json.dumps({k: out[k] for k in ("before_overall", "patch", "revisions", "rev_001_unchanged")}, indent=1, default=str))
print({k: res.get(k) for k in ("overall", "new_rev", "rev")})
