"""Parameter patches: data only (never code), schema-validated, allow-listed and applied only as a NEW revision after explicit confirmation."""
from __future__ import annotations

import json
import math
from dataclasses import asdict, dataclass, field
from pathlib import Path
from typing import Any, Optional

import yaml

from ..errors import ConfigError, ProjectError
from .params import allowed, get_path

PATCH_SCHEMA = "ai_cad.patch/1"
MAX_FACTOR = 5.0                 # a single patch may not scale a value beyond 5x (or below 0 / 1/5x)


@dataclass
class Patch:
    template: str
    base_rev: str
    set: dict[str, float]
    issues: list[str] = field(default_factory=list)
    schema: str = PATCH_SCHEMA
    note: str = ""

    def to_dict(self) -> dict[str, Any]:
        return asdict(self)


def load_patch(path: str | Path) -> Patch:
    """Safe YAML/JSON load; unknown keys are rejected."""
    try:
        d = yaml.safe_load(Path(path).read_text())
    except (OSError, yaml.YAMLError) as e:
        raise ConfigError(f"cannot read patch {path}: {e}") from e
    return patch_from_dict(d)


def patch_from_dict(d: Any) -> Patch:
    if not isinstance(d, dict):
        raise ConfigError("patch must be a mapping")
    bad = set(d) - {"template", "base_rev", "set", "issues", "schema", "note"}
    if bad:
        raise ConfigError(f"unknown patch key(s): {sorted(bad)}")
    if d.get("schema", PATCH_SCHEMA) != PATCH_SCHEMA:
        raise ConfigError(f"unsupported patch schema {d.get('schema')!r}")
    if not isinstance(d.get("template"), str) or not isinstance(d.get("base_rev"), str) or not isinstance(d.get("set"), dict) or not d["set"]:
        raise ConfigError("patch needs 'template', 'base_rev' and a non-empty 'set' mapping")
    return Patch(d["template"], d["base_rev"], dict(d["set"]), list(d.get("issues", [])), note=str(d.get("note", "")))


def patch_from_suggestions(suggestions, template: str, base_rev: str) -> Optional[Patch]:
    s: dict[str, float] = {}
    ids = []
    for g in suggestions:
        if g.patch:
            s.update(g.patch)
            ids.append(g.issue_id)
    return Patch(template, base_rev, s, ids) if s else None


def validate_patch(patch: Patch, design: dict[str, Any]) -> dict[str, Any]:
    """Raises ConfigError unless every change is allow-listed, numeric, bounded and the resulting design passes the template schema.
    Returns the new design dict (not written anywhere)."""
    from ..schemas.params import apply_overrides
    from ..templates.base import get_template
    if design.get("template") != patch.template:
        raise ConfigError(f"patch is for template {patch.template!r} but the design uses {design.get('template')!r}")
    ok = allowed(patch.template)
    if not ok:
        raise ConfigError(f"template {patch.template!r} has no patchable parameters")
    for k, v in patch.set.items():
        if k not in ok:
            raise ConfigError(f"parameter {k!r} is not on the patch allow-list for {patch.template}: {sorted(ok)}")
        if isinstance(v, bool) or not isinstance(v, (int, float)) or not math.isfinite(v):
            raise ConfigError(f"patch value for {k!r} must be a finite number, got {v!r}")
        try:
            old = float(get_path(design.get("parameters", {}), k))
        except (KeyError, TypeError, ValueError):
            raise ConfigError(f"parameter {k!r} does not exist in the design") from None
        if v <= 0 or (old > 0 and (v > old * MAX_FACTOR or v < old / MAX_FACTOR)):
            raise ConfigError(f"patch value {v} for {k!r} is outside the allowed range ({old / MAX_FACTOR:g}..{old * MAX_FACTOR:g}, > 0)")
    new = apply_overrides(design, patch.set)
    get_template(patch.template).parse(new["parameters"])        # full pydantic schema + cross-field validation
    return new


def apply_patch(project, patch: Patch, confirmed_by: str, ctx=None, mode: str = "full", previews: bool = False) -> dict[str, Any]:
    """Creates a new revision from `patch.base_rev` (never overwrites), then re-validates it with the engine and records the result."""
    from ..readiness import ReadinessManager
    from ..validation.engine import ValidationEngine
    if not isinstance(confirmed_by, str) or not confirmed_by.strip():
        raise ConfigError("applying a patch requires an explicit confirmation (confirmed_by)")
    if patch.base_rev not in project.revisions():
        raise ProjectError(f"base revision {patch.base_rev} not found; have {project.revisions()}")
    validate_patch(patch, project.design(patch.base_rev))        # fail before creating anything
    rev = project.revise(patch.set, note=f"patch by {confirmed_by.strip()}: {', '.join(patch.issues) or 'manual'}", base_rev=patch.base_rev, previews=previews)
    models = project.root / "revisions" / rev / "models"
    rep = ValidationEngine(ctx, mode=mode).validate_directory(models) if ctx else ValidationEngine(mode=mode).validate_directory(models)
    rm = ReadinessManager(project, ctx)
    rm.record_validation(rev, rep)
    return {"new_rev": rev, "base_rev": patch.base_rev, "applied": patch.set, "confirmed_by": confirmed_by.strip(), "overall": rep.overall,
            "counts": rep.counts(), "readiness": rm.status(rev).readiness}
