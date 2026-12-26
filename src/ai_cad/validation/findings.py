"""Unified validation finding record (Phase C).

Every rule in the engine emits `Finding` objects. The legacy `result.Check` / `result.Report` classes (Phase A/B) stay
available; `from_check` converts them so old and new results can be merged in one report.
"""
from __future__ import annotations

from dataclasses import asdict, dataclass, field
from enum import Enum
from typing import Any, Optional

from .result import FAIL, PASS, REVIEW, SKIPPED, STATUSES, WARNING, Check

CATEGORIES = ("Geometry", "Mesh", "Dimension", "WallThickness", "Assembly", "Printability", "Slicer", "Material", "ManualReview")


class Method(str, Enum):
    EXACT = "EXACT"                    # B-rep / topology / arithmetic
    MEASURED = "MEASURED"              # sampled numeric measurement on a tessellation (resolution-limited)
    SLICER_DERIVED = "SLICER_DERIVED"  # taken from real slicer output
    HEURISTIC = "HEURISTIC"            # prediction by rule of thumb; may over- or under-report
    MANUAL = "MANUAL"                  # cannot be decided automatically


# a heuristic can never be more certain than this
HEURISTIC_MAX_CONFIDENCE = 0.7
_DEFAULT_CONF = {Method.EXACT: 1.0, Method.MEASURED: 0.85, Method.SLICER_DERIVED: 0.9, Method.HEURISTIC: 0.5, Method.MANUAL: 0.0}
_SEVERITY = {FAIL: "critical", WARNING: "major", REVIEW: "minor", PASS: "info", SKIPPED: "info"}
_SEV_RANK = {FAIL: 4, WARNING: 3, REVIEW: 2, PASS: 1, SKIPPED: 0}


@dataclass
class Finding:
    rule_id: str
    category: str
    status: str
    message: str
    method: Method = Method.EXACT
    severity: str = ""
    part_id: str = ""
    location: Optional[dict[str, Any]] = None
    expected_value: Any = None
    actual_value: Any = None
    unit: str = ""
    confidence: Optional[float] = None
    evidence: dict[str, Any] = field(default_factory=dict)
    suggested_fix: str = ""

    def __post_init__(self) -> None:
        if self.status not in STATUSES:
            raise ValueError(f"bad status {self.status!r}")
        if self.category not in CATEGORIES:
            raise ValueError(f"bad category {self.category!r}")
        self.method = Method(self.method)
        # a manual item can never be auto-passed
        if self.method is Method.MANUAL and self.status == PASS:
            self.status = REVIEW
            self.message += " [auto-PASS not allowed for MANUAL rules]"
        if self.confidence is None:
            self.confidence = _DEFAULT_CONF[self.method]
        if self.method is Method.HEURISTIC:
            self.confidence = min(self.confidence, HEURISTIC_MAX_CONFIDENCE)
        if not self.severity:
            self.severity = _SEVERITY[self.status]

    def to_dict(self) -> dict[str, Any]:
        d = asdict(self)
        d["method"] = self.method.value
        return d

    @property
    def rank(self) -> int:
        return _SEV_RANK[self.status]


_KIND = {"exact": Method.EXACT, "measured": Method.MEASURED, "heuristic": Method.HEURISTIC, "manual": Method.MANUAL}
_CAT = {"brep": "Geometry", "mesh": "Mesh", "walls": "WallThickness", "assembly": "Assembly", "print": "Printability", "dimensions": "Dimension"}


def from_check(c: Check, part_id: str = "") -> Finding:
    """Legacy Check -> Finding (nothing is upgraded: a heuristic stays heuristic)."""
    val = c.value if not isinstance(c.value, (dict, list)) else None
    return Finding(rule_id=c.id, category=_CAT.get(c.category, "Geometry"), status=c.status, message=c.message, method=_KIND.get(c.kind, Method.EXACT),
                   part_id=part_id, expected_value=c.target or None, actual_value=val,
                   evidence={"legacy_value": c.value} if isinstance(c.value, (dict, list)) else {})


def worst_status(findings) -> str:
    fs = list(findings)
    return max((f.status for f in fs), key=lambda s: _SEV_RANK[s]) if fs else SKIPPED


def counts(findings) -> dict[str, int]:
    d = {s: 0 for s in STATUSES}
    for f in findings:
        d[f.status] += 1
    return d
