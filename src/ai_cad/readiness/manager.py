"""Manual review and manufacturing-readiness tracking (Phase C8).

Two separate statuses per design revision:
  * geometry status   - the worst status of the automatic engineering validation (never changed by a human);
  * readiness         - DRAFT, GEOMETRY_FAILED, REVIEW_REQUIRED, SLICE_VALIDATED, APPROVED_FOR_TEST_PRINT, PHYSICALLY_VERIFIED.

Records are append-only (projects/<name>/readiness/<rev>.json event list, written under the project lock). Every review/approval stores a
fingerprint (parameters + model-file SHA-256 + print configuration + material profile); if the live fingerprint differs the record is STALE
and no longer counts. A human decision never edits the automatic findings and cannot accept a FAIL.
"""
from __future__ import annotations

import hashlib
import json
import os
from dataclasses import asdict, dataclass, field
from datetime import datetime, timezone
from pathlib import Path
from typing import Any, Optional

from ..errors import ConfigError, ProjectError
from ..projects.store import Project, sha256_file
from ..validation.context import ValidationContext
from ..validation.findings import Finding
from ..validation.report import UnifiedReport, findings_from_dict

READINESS_STATES = ("DRAFT", "GEOMETRY_FAILED", "REVIEW_REQUIRED", "SLICE_VALIDATED", "APPROVED_FOR_TEST_PRINT", "PHYSICALLY_VERIFIED")
DECISIONS = ("ACCEPT_RISK", "REJECT", "NOTE")
SCHEMA = "ai_cad.readiness/1"


def _now() -> str:
    return datetime.now(timezone.utc).isoformat(timespec="seconds")


def _h(obj: Any) -> str:
    return hashlib.sha256(json.dumps(obj, sort_keys=True, default=str).encode()).hexdigest()


def fingerprint_of(project: Project, rev: str, ctx: Optional[ValidationContext] = None, material: Optional[str] = None) -> dict[str, Any]:
    """Live fingerprint: design parameters, SHA-256 of every model file on disk, print configuration, material id."""
    d = project._check_rev(rev)
    manifest = project.manifest(rev)
    files = {}
    for p in sorted((d / "models").glob("*")):
        if p.is_file():
            files[p.name] = sha256_file(p)
    pc = ctx.to_dict() if ctx else {"printer": None}
    return {"template": manifest.get("template"), "parameters_sha256": _h(manifest.get("parameters")), "model_files": files,
            "print_config_sha256": _h(pc), "print_config_basis": (pc.get("note") or ("nominal" if pc.get("nominal") else "profile")), "material": material}


def _diff_fp(a: dict[str, Any], b: dict[str, Any]) -> list[str]:
    why = []
    if a.get("parameters_sha256") != b.get("parameters_sha256"):
        why.append("design parameters changed")
    if a.get("model_files") != b.get("model_files"):
        changed = sorted({k for k in set(a.get("model_files", {})) | set(b.get("model_files", {})) if a.get("model_files", {}).get(k) != b.get("model_files", {}).get(k)})
        why.append(f"model files changed: {changed}")
    if a.get("print_config_sha256") != b.get("print_config_sha256"):
        why.append("print configuration changed")
    if a.get("material") != b.get("material"):
        why.append("material profile changed")
    return why


@dataclass
class ReadinessStatus:
    rev: str
    geometry_status: str
    readiness: str
    reasons: list[str] = field(default_factory=list)
    open_items: list[dict[str, Any]] = field(default_factory=list)
    reviews: list[dict[str, Any]] = field(default_factory=list)       # each with "valid": bool and "stale_reason"
    approval: Optional[dict[str, Any]] = None
    physical: Optional[dict[str, Any]] = None
    sliced: bool = False
    physical_calibration: str = "PENDING"

    def to_dict(self) -> dict[str, Any]:
        return asdict(self)


class ReadinessManager:
    def __init__(self, project: Project, ctx: Optional[ValidationContext] = None, material: Optional[str] = None):
        self.p, self.ctx, self.material = project, ctx, material

    # -- storage -----------------------------------------------------------------------------
    def _dir(self) -> Path:
        return self.p.root / "readiness"

    def _file(self, rev: str) -> Path:
        self.p._check_rev(rev)
        return self._dir() / f"{rev}.json"

    def _load(self, rev: str) -> dict[str, Any]:
        f = self._file(rev)
        if not f.exists():
            return {"schema": SCHEMA, "rev": rev, "validation": None, "events": []}
        try:
            return json.loads(f.read_text())
        except ValueError as e:
            raise ProjectError(f"readiness record for {rev} is corrupt: {e}") from e

    def _save(self, rev: str, data: dict[str, Any]) -> None:
        self._dir().mkdir(exist_ok=True)
        f = self._file(rev)
        tmp = f.with_suffix(f".tmp{os.getpid()}")
        tmp.write_text(json.dumps(data, indent=1, default=str))
        os.replace(tmp, f)

    def _append(self, rev: str, ev: dict[str, Any]) -> dict[str, Any]:
        with self.p.lock():
            data = self._load(rev)
            ev = {"id": f"e{len(data['events']) + 1:04d}", "time": _now(), **ev}
            data["events"].append(ev)
            self._save(rev, data)
        return ev

    # -- automatic validation (stored verbatim, never edited) ------------------------------------
    def record_validation(self, rev: str, report: UnifiedReport) -> dict[str, Any]:
        with self.p.lock():
            data = self._load(rev)
            if data.get("validation"):
                data.setdefault("superseded_validations", []).append(data["validation"])
            data["validation"] = {"recorded": _now(), "fingerprint": fingerprint_of(self.p, rev, self.ctx, self.material), "overall": report.overall,
                                  "report": report.to_dict()}
            self._save(rev, data)
        return {"overall": report.overall, "counts": report.counts()}

    def findings(self, rev: str) -> list[Finding]:
        v = self._load(rev).get("validation")
        return findings_from_dict(v["report"]) if v else []

    # -- human actions ---------------------------------------------------------------------------
    @staticmethod
    def _need(value: str, what: str) -> str:
        if not isinstance(value, str) or not value.strip():
            raise ConfigError(f"{what} is required")
        return value.strip()

    def add_review(self, rev: str, rule_id: str, decision: str, reviewer: str, comment: str, part_id: Optional[str] = None,
                   evidence: Optional[list[str]] = None, residual_risk: str = "") -> dict[str, Any]:
        reviewer, comment = self._need(reviewer, "reviewer"), self._need(comment, "comment")
        if decision not in DECISIONS:
            raise ConfigError(f"decision must be one of {DECISIONS}")
        data = self._load(rev)
        if not data.get("validation"):
            raise ProjectError(f"{rev} has no recorded validation; run validation first")
        matches = [f for f in self.findings(rev) if f.rule_id == rule_id and (part_id is None or f.part_id == part_id)]
        if not matches:
            raise ConfigError(f"no finding with rule_id={rule_id!r} part_id={part_id!r} in the recorded validation of {rev}")
        if decision == "ACCEPT_RISK":
            if any(f.status == "FAIL" for f in matches):
                raise ProjectError("a FAIL finding cannot be accepted by manual review; fix the design and revalidate")
            if not residual_risk.strip():
                raise ConfigError("ACCEPT_RISK requires a residual_risk statement")
        return self._append(rev, {"type": "review", "rule_id": rule_id, "part_id": part_id, "decision": decision, "reviewer": reviewer,
                                  "comment": comment, "evidence": list(evidence or []), "residual_risk": residual_risk.strip(),
                                  "finding_statuses": sorted({f.status for f in matches}), "fingerprint": fingerprint_of(self.p, rev, self.ctx, self.material)})

    def approve_for_test_print(self, rev: str, approver: str, comment: str, residual_risk: str = "") -> dict[str, Any]:
        approver, comment = self._need(approver, "approver"), self._need(comment, "comment")
        st = self.status(rev)
        if st.readiness != "SLICE_VALIDATED":
            raise ProjectError(f"{rev} is {st.readiness}; approval for test print requires SLICE_VALIDATED. Reasons: {'; '.join(st.reasons) or '-'}")
        return self._append(rev, {"type": "approval", "approver": approver, "comment": comment, "residual_risk": residual_risk.strip(),
                                  "fingerprint": fingerprint_of(self.p, rev, self.ctx, self.material)})

    def record_physical(self, rev: str, recorder: str, print_info: dict[str, Any], measurements: list[dict[str, Any]]) -> dict[str, Any]:
        """Real print + real caliper data only. Requires a valid approval; values are never synthesised."""
        recorder = self._need(recorder, "recorder")
        if not print_info or not print_info.get("printer") or not print_info.get("printed_on"):
            raise ConfigError("print_info needs at least 'printer' and 'printed_on' (date of the real print)")
        if not measurements:
            raise ConfigError("at least one real measurement is required")
        for m in measurements:
            if not {"feature", "nominal_mm", "measured_mm"} <= set(m) or not all(isinstance(m[k], (int, float)) for k in ("nominal_mm", "measured_mm")):
                raise ConfigError(f"bad measurement {m!r}: need feature, nominal_mm, measured_mm (numbers)")
        st = self.status(rev)
        if st.readiness != "APPROVED_FOR_TEST_PRINT":
            raise ProjectError(f"{rev} is {st.readiness}; a physical record needs a valid APPROVED_FOR_TEST_PRINT state first")
        return self._append(rev, {"type": "physical", "recorder": recorder, "print_info": print_info, "measurements": measurements,
                                  "fingerprint": fingerprint_of(self.p, rev, self.ctx, self.material)})

    def withdraw(self, rev: str, event_id: str, by: str, reason: str) -> dict[str, Any]:
        by, reason = self._need(by, "by"), self._need(reason, "reason")
        if not any(e["id"] == event_id and e["type"] in ("review", "approval", "physical") for e in self._load(rev)["events"]):
            raise ConfigError(f"no review/approval/physical event {event_id} in {rev}")
        return self._append(rev, {"type": "withdraw", "target": event_id, "by": by, "reason": reason})

    # -- status ----------------------------------------------------------------------------------
    def status(self, rev: str) -> ReadinessStatus:
        data = self._load(rev)
        v = data.get("validation")
        if not v:
            return ReadinessStatus(rev, "NONE", "DRAFT", ["no automatic validation recorded"])
        live = fingerprint_of(self.p, rev, self.ctx, self.material)
        findings = findings_from_dict(v["report"])
        geometry = v["overall"]
        withdrawn = {e["target"] for e in data["events"] if e["type"] == "withdraw"}
        reviews, approval, physical = [], None, None
        for e in data["events"]:
            if e["type"] not in ("review", "approval", "physical"):
                continue
            stale = _diff_fp(e["fingerprint"], live)
            e2 = dict(e, valid=(not stale and e["id"] not in withdrawn), stale_reason="; ".join(stale) + ("; withdrawn" if e["id"] in withdrawn else "") if (stale or e["id"] in withdrawn) else "")
            if e["type"] == "review":
                reviews.append(e2)
            elif e["type"] == "approval":
                approval = e2
            else:
                physical = e2
        reasons: list[str] = []
        stale_validation = _diff_fp(v["fingerprint"], live)
        if stale_validation:
            reasons.append("recorded validation is stale (" + "; ".join(stale_validation) + "): revalidate")
        fails = [f for f in findings if f.status == "FAIL"]
        accepted = {(r["rule_id"], r.get("part_id")) for r in reviews if r["valid"] and r["decision"] == "ACCEPT_RISK"}
        rejected = {(r["rule_id"], r.get("part_id")) for r in reviews if r["valid"] and r["decision"] == "REJECT"}
        opened = []
        for f in findings:
            if f.status in ("WARNING", "REVIEW"):
                covered = (f.rule_id, f.part_id) in accepted or (f.rule_id, None) in accepted
                if not covered or (f.rule_id, f.part_id) in rejected:
                    opened.append({"rule_id": f.rule_id, "part_id": f.part_id, "status": f.status, "message": f.message, "method": f.method.value})
        sliced = bool((self.p.manifest(rev).get("slice") or {}).get("ok"))
        if fails:
            ready = "GEOMETRY_FAILED"
            reasons.append(f"{len(fails)} FAIL finding(s): " + ", ".join(sorted({f.rule_id for f in fails})))
        elif stale_validation or opened or not sliced:
            ready = "REVIEW_REQUIRED"
            if opened:
                reasons.append(f"{len(opened)} open WARNING/REVIEW item(s) without a valid acceptance")
            if not sliced:
                reasons.append("no successful offline slice recorded for this revision")
        else:
            ready = "SLICE_VALIDATED"
            if approval and approval["valid"]:
                ready = "APPROVED_FOR_TEST_PRINT"
                if physical and physical["valid"]:
                    ready = "PHYSICALLY_VERIFIED"
        if ready != "PHYSICALLY_VERIFIED" and not (physical and physical["valid"]):
            reasons.append("physical calibration PENDING: no real print and measurement record")
        return ReadinessStatus(rev, geometry, ready, reasons, opened, reviews, approval, physical, sliced,
                               "RECORDED" if physical and physical["valid"] else "PENDING")

    def events(self, rev: str) -> list[dict[str, Any]]:
        return self._load(rev)["events"]
