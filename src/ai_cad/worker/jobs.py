"""Job handlers. They run inside the job subprocess (see runjob.py) so a crash, leak or timeout cannot touch the worker."""
from __future__ import annotations

import os
import time
from pathlib import Path
from typing import Any, Callable

from ..errors import ConfigError

Handler = Callable[[dict[str, Any], Path], dict[str, Any]]


def _generate(p: dict[str, Any], work: Path) -> dict[str, Any]:
    from ..templates import generate_design
    out = Path(p.get("out_dir") or work / "out")
    res = generate_design(p["config"], out, overrides=p.get("overrides"), validate=p.get("validate", True))
    return {"template": res.template, "files": sorted(res.export.files), "out_dir": str(out),
            "validation": res.validation.overall if res.validation else None, "ok": res.ok}


def _validate(p: dict[str, Any], work: Path) -> dict[str, Any]:
    from ..validation.context import ValidationContext
    from ..validation.engine import ValidationEngine
    ctx = ValidationContext.from_printerbot() if p.get("profile", "printerbot") == "printerbot" else ValidationContext.nominal_context()
    eng = ValidationEngine(ctx, mode=p.get("mode", "quick"))
    rep = eng.validate_directory(p["input"])
    out = Path(p.get("out_dir") or work / "report")
    paths = rep.write(out)
    return {"overall": rep.overall, "counts": rep.counts(), "report": {k: str(v) for k, v in paths.items()} if isinstance(paths, dict) else str(paths), "mode": rep.mode}


def _pipeline(p: dict[str, Any], work: Path) -> dict[str, Any]:
    g = _generate({**p, "out_dir": str(work / "out")}, work)
    v = _validate({"input": g["out_dir"], "mode": p.get("mode", "full"), "out_dir": str(work / "report")}, work)
    return {"generate": g, "validate": v}


def _sleep(p, work):
    time.sleep(float(p.get("seconds", 1)))
    return {"slept": p.get("seconds", 1)}


def _crash(p, work):
    os._exit(int(p.get("code", 139)))


def _alloc(p, work):
    buf = bytearray(int(p.get("mib", 100)) * 1024 * 1024)
    for i in range(0, len(buf), 4096):
        buf[i] = 1                                   # touch pages so they count towards RSS
    time.sleep(float(p.get("hold_seconds", 1)))
    return {"allocated_mib": p.get("mib", 100)}


def _tempfile(p, work):
    (work / "scratch.bin").write_bytes(b"x" * 1024)
    return {"wrote": str(work / "scratch.bin")}


HANDLERS: dict[str, Handler] = {"generate": _generate, "validate": _validate, "pipeline": _pipeline,
                                "selftest.sleep": _sleep, "selftest.crash": _crash, "selftest.alloc": _alloc, "selftest.tempfile": _tempfile}


def run(kind: str, params: dict[str, Any], work: Path) -> dict[str, Any]:
    if kind not in HANDLERS:
        raise ConfigError(f"unknown job kind {kind!r}; known: {sorted(HANDLERS)}")
    return HANDLERS[kind](params, work)
