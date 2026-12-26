from __future__ import annotations

from dataclasses import asdict, dataclass, field
from typing import Any

PASS, WARNING, FAIL, REVIEW, SKIPPED = "PASS", "WARNING", "FAIL", "REVIEW", "SKIPPED"
STATUSES = (PASS, WARNING, FAIL, REVIEW, SKIPPED)
_SEVERITY = {FAIL: 4, WARNING: 3, REVIEW: 2, PASS: 1, SKIPPED: 0}

EXACT = "exact"          # computed from B-rep / exact queries / mesh topology
MEASURED = "measured"    # numeric measurement from tessellated mesh (tolerance-limited)
HEURISTIC = "heuristic"  # rule of thumb; may miss or over-report
MANUAL = "manual"        # cannot be decided automatically


@dataclass
class Check:
    id: str
    category: str
    kind: str
    status: str
    message: str
    value: Any = None
    target: str = ""

    def to_dict(self):
        return asdict(self)


@dataclass
class Report:
    subject: str
    checks: list[Check] = field(default_factory=list)

    def add(self, *a, **k) -> Check:
        c = Check(*a, **k)
        self.checks.append(c)
        return c

    @property
    def status(self) -> str:
        if not self.checks:
            return SKIPPED
        return max((c.status for c in self.checks), key=lambda s: _SEVERITY[s])

    def counts(self) -> dict[str, int]:
        d = {s: 0 for s in STATUSES}
        for c in self.checks:
            d[c.status] += 1
        return d

    def to_dict(self):
        return {"subject": self.subject, "status": self.status, "counts": self.counts(), "checks": [c.to_dict() for c in self.checks]}


def worst(statuses) -> str:
    statuses = list(statuses)
    return max(statuses, key=lambda s: _SEVERITY[s]) if statuses else SKIPPED
