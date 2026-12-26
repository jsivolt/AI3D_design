"""Unified validation report (JSON + Markdown) - Phase C1."""
from __future__ import annotations

import json
import platform
from dataclasses import dataclass, field
from datetime import datetime, timezone
from pathlib import Path
from typing import Any, Optional

from .. import __version__
from .findings import CATEGORIES, Finding, counts
from .policy import by_method, overall

SCHEMA = "ai_cad.validation/2"

STATUS_DEFS = {
    "PASS": "check executed, criterion met (never granted to MANUAL rules)",
    "WARNING": "criterion marginal, or a heuristic indicates a probable problem",
    "FAIL": "criterion violated (blocks use)",
    "REVIEW": "cannot be decided automatically; human review required",
    "SKIPPED": "not applicable / prerequisite missing",
}
METHOD_DEFS = {
    "EXACT": "B-rep / topology / arithmetic - exact up to kernel tolerance",
    "MEASURED": "sampled numeric measurement on a tessellation or on layer outlines (resolution-limited)",
    "SLICER_DERIVED": "taken from real offline slicer output (G-code/3MF/log)",
    "HEURISTIC": "prediction by rule of thumb; may over- or under-report; confidence capped at 0.7",
    "MANUAL": "cannot be decided automatically; never PASS",
}


@dataclass
class UnifiedReport:
    subject: str
    findings: list[Finding] = field(default_factory=list)
    context: dict[str, Any] = field(default_factory=dict)
    mode: str = "full"
    timings_s: dict[str, float] = field(default_factory=dict)
    artifacts: dict[str, str] = field(default_factory=dict)
    extra: dict[str, Any] = field(default_factory=dict)
    generated_utc: str = field(default_factory=lambda: datetime.now(timezone.utc).isoformat(timespec="seconds"))

    @property
    def overall(self) -> str:
        return overall(self.findings)

    def counts(self) -> dict[str, int]:
        return counts(self.findings)

    def by_category(self) -> dict[str, list[Finding]]:
        d: dict[str, list[Finding]] = {c: [] for c in CATEGORIES}
        for f in self.findings:
            d.setdefault(f.category, []).append(f)
        return d

    def get(self, rule_id: str) -> list[Finding]:
        return [f for f in self.findings if f.rule_id == rule_id]

    def to_dict(self) -> dict[str, Any]:
        return {"schema": SCHEMA, "tool": f"ai_cad {__version__}", "generated_utc": self.generated_utc, "platform": platform.platform(), "subject": self.subject, "mode": self.mode,
                "overall": self.overall, "counts": self.counts(), "by_method": by_method(self.findings), "context": self.context, "timings_s": self.timings_s,
                "status_definitions": STATUS_DEFS, "method_definitions": METHOD_DEFS, "artifacts": self.artifacts, "extra": self.extra,
                "findings": [f.to_dict() for f in self.findings]}

    def to_json(self) -> str:
        return json.dumps(self.to_dict(), indent=2, default=_default)

    def to_markdown(self, max_evidence_chars: int = 0) -> str:
        c = self.counts()
        ctx = self.context
        L = [f"# Engineering validation report - {self.subject}", "", f"- Schema: `{SCHEMA}`; tool: ai_cad {__version__}; generated (UTC): {self.generated_utc}; mode: **{self.mode}**",
             f"- **Overall geometry validation status: {self.overall}**  (PASS {c['PASS']}, WARNING {c['WARNING']}, FAIL {c['FAIL']}, REVIEW {c['REVIEW']}, SKIPPED {c['SKIPPED']})"]
        if ctx:
            L.append(f"- Printer: {ctx.get('printer')}; effective build volume {ctx.get('build_volume')}; nominal profile: **{ctx.get('nominal')}**; process: {ctx.get('process')}")
            r = ctx.get("rules", {})
            if r:
                L.append(f"- Material rules: {r.get('material')} - weakest data status **{r.get('weakest_status')}**; physical calibration **{r.get('physical_calibration')}**; supports: {r.get('max_conclusion')}")
        L += ["", "Status definitions: " + "; ".join(f"**{k}** {v}" for k, v in STATUS_DEFS.items()), "", "Methods: " + "; ".join(f"`{k}` {v}" for k, v in METHOD_DEFS.items()), ""]
        if self.timings_s:
            L += ["Timings (s): " + ", ".join(f"{k} {v:.2f}" for k, v in self.timings_s.items()), ""]
        L += ["## Summary by category", "", "| Category | PASS | WARNING | FAIL | REVIEW | SKIPPED |", "|---|---|---|---|---|---|"]
        for cat, fs in self.by_category().items():
            if fs:
                cc = counts(fs)
                L.append(f"| {cat} | {cc['PASS']} | {cc['WARNING']} | {cc['FAIL']} | {cc['REVIEW']} | {cc['SKIPPED']} |")
        for cat, fs in self.by_category().items():
            if not fs:
                continue
            L += ["", f"## {cat}", "", "| Rule | Part | Status | Method | Conf. | Expected | Actual | Message |", "|---|---|---|---|---|---|---|---|"]
            for f in sorted(fs, key=lambda x: -x.rank):
                msg = f.message.replace("|", "/").replace("\n", " ")
                if f.suggested_fix:
                    msg += f" _Fix: {f.suggested_fix}_".replace("|", "/")
                L.append(f"| {f.rule_id} | {f.part_id} | {f.status} | {f.method.value} | {f.confidence:.2f} | {_s(f.expected_value)} | {_s(f.actual_value)}{(' ' + f.unit) if f.unit and f.actual_value is not None else ''} | {msg} |")
        return "\n".join(L) + "\n"

    def write(self, out_dir: str | Path, stem: str = "engineering_validation") -> dict[str, Path]:
        d = Path(out_dir)
        d.mkdir(parents=True, exist_ok=True)
        j, m = d / f"{stem}.json", d / f"{stem}.md"
        j.write_text(self.to_json(), encoding="utf-8")
        m.write_text(self.to_markdown(), encoding="utf-8")
        return {"json": j, "markdown": m}


def _s(v: Any) -> str:
    if v is None:
        return ""
    if isinstance(v, float):
        return f"{v:.4g}"
    return str(v).replace("|", "/")[:60]


def _default(o: Any) -> Any:
    import numpy as np
    if isinstance(o, (np.floating, np.integer)):
        return o.item()
    if isinstance(o, np.ndarray):
        return o.tolist()
    if isinstance(o, Path):
        return str(o)
    if hasattr(o, "value"):
        return o.value
    return str(o)


def load_report(path: str | Path) -> dict[str, Any]:
    return json.loads(Path(path).read_text(encoding="utf-8"))


def findings_from_dict(d: dict[str, Any]) -> list[Finding]:
    out = []
    for x in d.get("findings", []):
        x = dict(x)
        out.append(Finding(**x))
    return out


def _unused(_: Optional[int] = None) -> None:  # pragma: no cover
    return None
