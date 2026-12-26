"""Structured design-correction suggestions (Phase C9). Nothing here modifies a design.

A Suggestion carries a `patch` (dotted parameter -> value) only when the finding can be traced to a template parameter in
`params.TEMPLATE_PARAMS` and the change is computed from a numeric requirement; otherwise it is advice for a human.
"""
from __future__ import annotations

import math
from dataclasses import asdict, dataclass, field
from typing import Any, Iterable, Optional

from ..validation.context import ValidationContext
from ..validation.findings import Finding
from .params import TEMPLATE_PARAMS, get_path


@dataclass
class Suggestion:
    issue_id: str
    affected_part: str
    affected_feature: str
    current_parameter: Optional[dict[str, Any]]
    recommended_parameter: Optional[dict[str, Any]]
    reason: str
    expected_effect: str
    confidence: float
    requires_user_review: bool = True
    kind: str = "advice"
    patch: Optional[dict[str, float]] = None            # only when traceable to template parameters
    source: dict[str, Any] = field(default_factory=dict)

    def to_dict(self) -> dict[str, Any]:
        return asdict(self)


def _ceil_to(x: float, step: float = 0.05) -> float:
    return round(math.ceil(x / step - 1e-9) * step, 4)


def _num(x) -> Optional[float]:
    return float(x) if isinstance(x, (int, float)) and not isinstance(x, bool) and math.isfinite(x) else None


def suggest(findings: Iterable[Finding], template: Optional[str], params: Optional[dict[str, Any]], ctx: Optional[ValidationContext] = None,
            orientation: Any = None) -> list[Suggestion]:
    """`params` is the design's parameter dict; with template/params None every suggestion is advisory."""
    ctx = ctx or ValidationContext.nominal_context()
    tmap = TEMPLATE_PARAMS.get(template or "", {}) if params is not None else {}
    min_wall = ctx.rules["min_wall_mm"]
    lw = ctx.rules["line_width_mm"]
    out: list[Suggestion] = []

    def cur(path):
        try:
            return _num(get_path(params, path))
        except (KeyError, TypeError):
            return None

    for f in findings:
        if f.status not in ("FAIL", "WARNING"):
            continue
        iid = f"{f.rule_id}@{f.part_id or '-'}"
        src = {"rule_id": f.rule_id, "status": f.status, "method": f.method.value, "message": f.message}
        rid = f.rule_id
        if rid.startswith(("wall.", "print.thin_feature")):
            need = _ceil_to(math.ceil(min_wall / lw - 1e-9) * lw, 0.01)
            low = {p: cur(p) for p in tmap.get("wall", []) if cur(p) is not None and cur(p) < need}
            if low:
                out.append(Suggestion(iid, f.part_id, "wall thickness", low, {p: need for p in low},
                                      f"measured thin region below the {min_wall:g} mm minimum ({ctx.rules.get('min_wall_mm').status.value} rule); these parameters are below {need:g} mm",
                                      f"raises the traced wall parameters to {need:g} mm = {round(need / lw)} x {lw:g} mm line width; re-run validation to confirm",
                                      0.7, True, "increase_wall_thickness", {p: need for p in low}, src))
            else:
                names = tmap.get("wall", [])
                out.append(Suggestion(iid, f.part_id, "local thin region", {p: cur(p) for p in names} or None, None,
                                      "thin region is local (feature interaction such as a boss clearance cut or sharp edge); the global wall parameters already meet the minimum"
                                      if names else "no template wall parameter can be traced to this region",
                                      "needs a geometry change at the reported location (move/resize the neighbouring feature); no automatic patch is offered", 0.4, True,
                                      "increase_wall_thickness", None, {**src, "location": f.location}))
        elif rid.startswith(("asm.pair", "asm.fit.radial", "asm.path", "asm.connector_opening")):
            av, ev = _num(f.actual_value), f.evidence or {}
            need = _num(ev.get("required_diametral_mm")) if "fit" in rid else _num((ev.get("rule") or {}).get("required_clearance_mm") if isinstance(ev.get("rule"), dict) else None)
            group = "hole" if "fit" in rid else "clearance"
            paths = tmap.get(group, [])
            if paths and need is not None and av is not None and av < need:
                deficit = round(need - av, 4)
                p = paths[0]
                c = cur(p)
                if c is not None:
                    new = _ceil_to(c + (deficit / 2 if group == "clearance" else deficit))
                    out.append(Suggestion(iid, f.part_id, p, {p: c}, {p: new}, f"{f.message}; deficit {deficit:g} mm",
                                          f"adds the missing {deficit:g} mm of clearance", 0.6, True, "increase_clearance" if group == "clearance" else "adjust_hole_diameter", {p: new}, src))
                    continue
            out.append(Suggestion(iid, f.part_id, "assembly", None, None, f.message, "move or resize the interfering feature, or add assembly clearance; no traceable template parameter",
                                  0.4, True, "assembly_fix", None, src))
        elif rid.endswith("print.build_volume"):
            out.append(Suggestion(iid, f.part_id, "overall size", None, None, f.message, "reduce size, re-orient (diagonal), or split the model into parts that fit the effective volume",
                                  0.6, True, "split_or_reorient", None, src))
        elif rid.endswith(("print.unsupported_island", "print.overhang", "print.support_risk", "print.bridge")):
            rec = getattr(getattr(orientation, "recommended", None), "name", None)
            extra = f"; the orientation search recommends '{rec}'" if rec else ""
            out.append(Suggestion(iid, f.part_id, "print orientation / overhangs", None, {"orientation": rec} if rec else None,
                                  f.message + extra, "change the print orientation, add a chamfer/fillet instead of a flat overhang, or enable supports in the slicer profile",
                                  0.5, True, "reduce_overhang", None, src))
        elif rid.endswith(("print.first_layer", "print.small_contact")):
            out.append(Suggestion(iid, f.part_id, "bed contact", None, None, f.message, "enlarge the bottom contact area (flange/brim) or pick a different orientation",
                                  0.5, True, "increase_base_area", None, src))
        elif rid.endswith("print.slender"):
            out.append(Suggestion(iid, f.part_id, "slender column", None, None, f.message, "thicken the column, add a rib, or print it laid down", 0.5, True, "reduce_slenderness", None, src))
    return out
