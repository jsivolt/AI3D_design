"""Policy: how findings roll up into a status, and rules that prevent unreliable PASS results (Phase C1)."""
from __future__ import annotations

from dataclasses import dataclass
from typing import Iterable

from .findings import Finding, Method, counts, worst_status
from .result import FAIL, PASS, REVIEW, SKIPPED, WARNING

# heuristic/measured findings may only report PASS up to this confidence; below it they are downgraded to REVIEW
MIN_PASS_CONFIDENCE = 0.3


@dataclass(frozen=True)
class Policy:
    """Tunable roll-up policy. Defaults are conservative."""

    min_pass_confidence: float = MIN_PASS_CONFIDENCE
    nominal_profile_status: str = WARNING        # status of the "no PrinterProfile supplied" finding
    review_blocks_ready: bool = True


DEFAULT_POLICY = Policy()


def enforce(findings: Iterable[Finding], policy: Policy = DEFAULT_POLICY) -> list[Finding]:
    """Apply the no-unreliable-PASS rule. Returns the (mutated) list.

    * MANUAL findings can never be PASS (enforced in `Finding`).
    * A PASS with confidence below the policy minimum becomes REVIEW.
    """
    out = []
    for f in findings:
        if f.status == PASS and (f.confidence or 0.0) < policy.min_pass_confidence and f.method is not Method.EXACT:
            f.status = REVIEW
            f.severity = "minor"
            f.message += f" [PASS withheld: confidence {f.confidence:.2f} < {policy.min_pass_confidence}]"
        out.append(f)
    return out


def overall(findings: Iterable[Finding]) -> str:
    """Geometry-validation roll-up: worst status. An all-SKIPPED set is SKIPPED."""
    return worst_status(findings)


def by_method(findings: Iterable[Finding]) -> dict[str, dict[str, int]]:
    out: dict[str, dict[str, int]] = {}
    for f in findings:
        d = out.setdefault(f.method.value, {})
        d[f.status] = d.get(f.status, 0) + 1
    return out


def blocking(findings: Iterable[Finding]) -> list[Finding]:
    return [f for f in findings if f.status == FAIL]


def open_items(findings: Iterable[Finding]) -> list[Finding]:
    """Items that still need a human or a fix: FAIL, WARNING, REVIEW."""
    return [f for f in findings if f.status in (FAIL, WARNING, REVIEW)]


__all__ = ["Policy", "DEFAULT_POLICY", "enforce", "overall", "by_method", "blocking", "open_items", "counts", "SKIPPED"]
