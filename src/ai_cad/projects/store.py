"""Design project workspace with immutable, numbered revisions.

projects/<name>/project.yaml, history.json, revisions/rev_NNN/{design.yaml, manifest.json, models/, previews/, validation/}
Revisions are built in a hidden temp directory and published with one atomic rename; existing revisions are never overwritten.
"""
from __future__ import annotations

import hashlib
import json
import os
import platform
import re
import shutil
import sys
import time
from datetime import datetime, timezone
from pathlib import Path
from typing import Any, Optional

import yaml

from ..errors import AiCadError, ConfigError, ProjectError
from ..schemas.params import apply_overrides, load_raw
from .lock import project_lock

NAME_RE = re.compile(r"^[A-Za-z0-9][A-Za-z0-9_-]{0,63}$")
REV_RE = re.compile(r"^rev_(\d{3,})$")
MODEL_SUFFIXES = (".step", ".stp", ".stl", ".3mf")


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def environment_versions() -> dict[str, str]:
    from importlib import metadata
    v = {"python": platform.python_version(), "platform": platform.platform()}
    for pkg in ("ai_cad", "ai-cad", "cadquery", "cadquery-ocp", "trimesh", "numpy", "pydantic", "PyYAML"):
        try:
            v[pkg] = metadata.version(pkg)
        except metadata.PackageNotFoundError:
            pass
    return v


def _now() -> str:
    return datetime.now(timezone.utc).isoformat(timespec="seconds")


def _flat(d: Any, prefix: str = "") -> dict[str, Any]:
    out: dict[str, Any] = {}
    if isinstance(d, dict):
        for k, v in d.items():
            out.update(_flat(v, f"{prefix}{k}."))
    else:
        out[prefix.rstrip(".")] = d
    return out


def diff_params(a: dict[str, Any], b: dict[str, Any]) -> dict[str, Any]:
    fa, fb = _flat(a), _flat(b)
    keys = sorted(set(fa) | set(fb))
    return {"changed": {k: {"from": fa[k], "to": fb[k]} for k in keys if k in fa and k in fb and fa[k] != fb[k]},
            "added": {k: fb[k] for k in keys if k not in fa}, "removed": {k: fa[k] for k in keys if k not in fb}}


class Project:
    def __init__(self, root: Path):
        self.root = root

    # --- paths ---------------------------------------------------------------------------------
    @property
    def name(self) -> str:
        return self.root.name

    @property
    def rev_dir(self) -> Path:
        return self.root / "revisions"

    def revisions(self) -> list[str]:
        if not self.rev_dir.is_dir():
            return []
        return sorted(p.name for p in self.rev_dir.iterdir() if REV_RE.match(p.name) and p.is_dir())

    def _history(self) -> list[dict[str, Any]]:
        p = self.root / "history.json"
        return json.loads(p.read_text()) if p.exists() else []

    def _write_history(self, h: list[dict[str, Any]]) -> None:
        tmp = self.root / f"history.json.tmp.{os.getpid()}"
        tmp.write_text(json.dumps(h, indent=2))
        os.replace(tmp, self.root / "history.json")

    def history(self) -> list[dict[str, Any]]:
        return self._history()

    def _next_number(self) -> int:
        nums = [int(REV_RE.match(r).group(1)) for r in self.revisions()]  # type: ignore[union-attr]
        for e in self._history():
            m = REV_RE.match(e.get("rev", ""))
            if m:
                nums.append(int(m.group(1)))
        return (max(nums) if nums else 0) + 1

    def _check_rev(self, rev: str) -> Path:
        if not REV_RE.match(rev):
            raise ProjectError(f"bad revision id {rev!r}")
        p = self.rev_dir / rev
        if not p.is_dir():
            raise ProjectError(f"revision {rev} does not exist in project {self.name}; have {self.revisions()}")
        return p

    def design(self, rev: str) -> dict[str, Any]:
        return load_raw(self._check_rev(rev) / "design.yaml")

    def manifest(self, rev: str) -> dict[str, Any]:
        return json.loads((self._check_rev(rev) / "manifest.json").read_text())

    def latest(self) -> Optional[str]:
        ok = [e["rev"] for e in self._history() if e.get("status") == "ok" and e["rev"] in self.revisions()]
        return ok[-1] if ok else None

    def lock(self, timeout_s: float = 600.0):
        """Cross-process write lock; every mutating operation takes it."""
        return project_lock(self.root, timeout_s)

    # --- building a revision --------------------------------------------------------------------
    def _build_revision(self, design: dict[str, Any], action: str, note: str, parent: Optional[str], changes: dict[str, Any], previews: bool) -> str:
        with self.lock():
            return self._build_revision_locked(design, action, note, parent, changes, previews)

    def _build_revision_locked(self, design: dict[str, Any], action: str, note: str, parent: Optional[str], changes: dict[str, Any], previews: bool) -> str:
        from ..templates.base import generate_design
        n = self._next_number()
        rev = f"rev_{n:03d}"
        final = self.rev_dir / rev
        self.rev_dir.mkdir(parents=True, exist_ok=True)
        tmp = self.rev_dir / f".tmp_{rev}_{os.getpid()}"
        shutil.rmtree(tmp, ignore_errors=True)
        entry = {"rev": rev, "parent": parent, "action": action, "note": note, "created": _now(), "param_changes": changes}
        t0 = time.perf_counter()
        try:
            (tmp / "models").mkdir(parents=True)
            (tmp / "validation").mkdir()
            (tmp / "previews").mkdir()
            (tmp / "design.yaml").write_text(yaml.safe_dump(design, sort_keys=False))
            res = generate_design(design, tmp / "models", validate=True)
            gen_dir = tmp / "models"
            for fn in ("validation.json", "validation.md"):
                if (gen_dir / fn).exists():
                    shutil.move(str(gen_dir / fn), tmp / "validation" / fn)
            if previews:
                self._previews(gen_dir, tmp / "previews")
            files = {}
            for p in sorted(tmp.rglob("*")):
                if p.is_file() and p.name != "manifest.json":
                    files[str(p.relative_to(tmp))] = {"sha256": sha256_file(p), "bytes": p.stat().st_size}
            vj = json.loads((tmp / "validation" / "validation.json").read_text()) if (tmp / "validation" / "validation.json").exists() else {}
            metrics = {}
            for fn, r in (vj.get("files") or {}).items():
                if not fn.endswith((".step", ".stp")):
                    continue
                ids = {c["id"]: c.get("value") for c in r.get("checks", [])}
                metrics[fn] = {"volume_mm3": ids.get("volume"), "bbox_mm": (ids.get("bbox") or {}).get("dims"), "solids": ids.get("solid_count")}
            manifest = {"schema_version": 1, "project": self.name, "rev": rev, "parent": parent, "created": entry["created"], "status": "ok",
                        "template": res.template, "parameters": res.params, "environment": environment_versions(),
                        "validation": {"overall": res.validation.overall if res.validation else None, "counts": res.validation.counts if res.validation else {}},
                        "slice": None, "timings_s": res.timings, "files": files, "metrics": metrics,
                        "note": "STEP files carry timestamps; compare geometry (volume/bbox), not bytes."}
            (tmp / "manifest.json").write_text(json.dumps(manifest, indent=2, default=str))
            if final.exists():
                raise ProjectError(f"{rev} already exists; refusing to overwrite")
            os.rename(tmp, final)  # atomic publication
        except BaseException as exc:
            shutil.rmtree(tmp, ignore_errors=True)
            entry.update(status="failed", error=f"{type(exc).__name__}: {exc}", duration_s=round(time.perf_counter() - t0, 3))
            h = self._history()
            h.append(entry)
            self._write_history(h)
            if isinstance(exc, AiCadError):
                raise
            raise ProjectError(f"revision {rev} failed: {exc}") from exc
        entry.update(status="ok", validation=manifest["validation"]["overall"], duration_s=round(time.perf_counter() - t0, 3))
        h = self._history()
        h.append(entry)
        self._write_history(h)
        return rev

    @staticmethod
    def _previews(models: Path, out: Path) -> None:
        from ..utils.preview import render_stl_files
        stls = sorted(p for p in models.glob("*.stl") if "mock" not in p.name)
        if stls:
            render_stl_files(stls, out, "parts", views=((28, -55, "iso"),))

    # --- public operations ------------------------------------------------------------------------
    def revise(self, overrides: Optional[dict[str, Any]] = None, note: str = "", base_rev: Optional[str] = None, previews: bool = True) -> str:
        base = base_rev or self.latest()
        if base is None:
            raise ProjectError("project has no successful revision to base on")
        old = self.design(base)
        new = apply_overrides(old, overrides or {}, ) if overrides else dict(old)
        return self._build_revision(new, "revise", note, base, diff_params(old.get("parameters", {}), new.get("parameters", {})), previews)

    def rollback(self, to_rev: str, note: str = "", previews: bool = True) -> str:
        """Never rewrites history: creates a NEW revision whose design is a copy of `to_rev`."""
        old = self.design(to_rev)
        cur = self.latest()
        cur_design = self.design(cur) if cur else {}
        return self._build_revision(old, "rollback", note or f"rollback to {to_rev}", cur,
                                    diff_params(cur_design.get("parameters", {}), old.get("parameters", {})), previews)

    def diff(self, rev_from: str, rev_to: str) -> dict[str, Any]:
        a, b = self.manifest(rev_from), self.manifest(rev_to)
        pd = diff_params(a["parameters"], b["parameters"])
        files = {}
        for k in sorted(set(a["files"]) | set(b["files"])):
            if not k.startswith("models/"):
                continue
            ha = a["files"].get(k, {}).get("sha256")
            hb = b["files"].get(k, {}).get("sha256")
            files[k] = "same" if ha == hb else ("added" if ha is None else "removed" if hb is None else "different")
        metrics = {}
        for k in sorted(set(a["metrics"]) | set(b["metrics"])):
            ma, mb = a["metrics"].get(k, {}), b["metrics"].get(k, {})
            va, vb = ma.get("volume_mm3"), mb.get("volume_mm3")
            metrics[k] = {"volume_from": va, "volume_to": vb, "volume_delta": (vb - va) if va is not None and vb is not None else None,
                          "bbox_from": ma.get("bbox_mm"), "bbox_to": mb.get("bbox_mm")}
        return {"from": rev_from, "to": rev_to, "parameters": pd, "files": files, "metrics": metrics,
                "validation": {"from": a["validation"]["overall"], "to": b["validation"]["overall"]},
                "template_changed": a["template"] != b["template"]}

    def verify(self, rev: str) -> dict[str, Any]:
        """Re-hash every file of a revision and compare with its manifest."""
        p = self._check_rev(rev)
        m = self.manifest(rev)
        bad = []
        for rel, info in m["files"].items():
            f = p / rel
            if not f.is_file():
                bad.append({"file": rel, "problem": "missing"})
            elif sha256_file(f) != info["sha256"]:
                bad.append({"file": rel, "problem": "hash mismatch"})
        return {"rev": rev, "ok": not bad, "checked": len(m["files"]), "problems": bad}

    def record_slice(self, rev: str, slice_result: dict[str, Any]) -> None:
        """Attach a slice result to the revision. The manifest is updated by atomic replace; slice outputs go to slice/ (new files only)."""
        with self.lock():
            self._record_slice_locked(rev, slice_result)

    def _record_slice_locked(self, rev: str, slice_result: dict[str, Any]) -> None:
        p = self._check_rev(rev)
        m = self.manifest(rev)
        if m.get("slice"):
            raise ProjectError(f"{rev} already has a slice record; create a new revision instead of overwriting")
        keep = {k: slice_result.get(k) for k in ("ok", "model", "time_s", "filament_g", "filament_mm", "support_detected", "slicer_version",
                                                  "profiles", "errors", "warnings", "wall_seconds")}
        keep["recorded"] = _now()
        m["slice"] = keep
        tmp = p / "manifest.json.tmp"
        tmp.write_text(json.dumps(m, indent=2, default=str))
        os.replace(tmp, p / "manifest.json")


class ProjectStore:
    def __init__(self, root: str | Path = "projects"):
        self.root = Path(root)

    def _path(self, name: str) -> Path:
        if not NAME_RE.match(name):
            raise ProjectError(f"invalid project name {name!r}: use letters, digits, '_' or '-'")
        return self.root / name

    def list(self) -> list[str]:
        return sorted(p.name for p in self.root.iterdir() if (p / "project.yaml").is_file()) if self.root.is_dir() else []

    def open(self, name: str) -> Project:
        p = self._path(name)
        if not (p / "project.yaml").is_file():
            raise ProjectError(f"project {name!r} not found under {self.root}")
        return Project(p)

    def create(self, name: str, template: str = "electronic_enclosure", config: Optional[str | Path] = None, overrides: Optional[dict[str, Any]] = None,
               description: str = "", previews: bool = True) -> Project:
        from ..templates.base import get_template
        p = self._path(name)
        if p.exists():
            raise ProjectError(f"project {name!r} already exists; not overwriting")
        design = load_raw(config) if config else get_template(template).default_config()
        if overrides:
            design = apply_overrides(design, overrides)
        self.root.mkdir(parents=True, exist_ok=True)
        try:
            p.mkdir()
        except FileExistsError:
            raise ProjectError(f"project {name!r} already exists; not overwriting") from None
        pr = Project(p)
        try:
            (p / "project.yaml").write_text(yaml.safe_dump({"schema_version": 1, "name": name, "template": design.get("template"), "description": description,
                                                            "created": _now(), "units": "mm"}, sort_keys=False))
            (p / "history.json").write_text("[]")
            pr._build_revision(design, "create", "initial revision", None, {}, previews)
        except BaseException:
            if not pr.revisions():  # nothing was published: drop the half-made project directory (only the one we just created)
                shutil.rmtree(p, ignore_errors=True)
            raise
        return pr
