"""Unified validation engine (Phase C1).

One entry point that merges the legacy B-rep / mesh checks (Phase A), the advanced wall-thickness analysis (C2), the assembly analysis (C3), the layer-based
printability analysis (C4) and slicer feedback (C6) into one list of `Finding`s.

Two modes:
  * ``quick`` - B-rep validity, mesh integrity, build volume, coarse wall-thickness sampling.
  * ``full``  - everything above at full resolution plus printability layers, body gaps, material provenance and manual-review items.

The printer comes from a `ValidationContext` (effective volume from the slicer profile). Without one, a *nominal* context is used and every report says so.
"""
from __future__ import annotations

import json
import time
from pathlib import Path
from typing import Any, Optional, Sequence

import numpy as np
import trimesh

from ..errors import GeometryError
from ..exporters.enclosure_export import PARAMS_FILE
from ..exporters.io import step_shape
from ..params import config_from_dict
from ..utils.log import get_logger
from . import brep as brepmod
from . import mesh as meshmod
from .material_validation import material_findings
from .context import ValidationContext
from .fdm import analyze_printability, body_gap_findings, orient_mesh, printability_findings
from .findings import Finding, Method, from_check
from .policy import DEFAULT_POLICY, Policy, enforce
from .report import UnifiedReport
from .result import FAIL, PASS, REVIEW, SKIPPED, WARNING, Report
from .thickness import analyze_thickness, thickness_findings

log = get_logger("validation.engine")

EXPECTED_SOLIDS = {"base": 1, "lid": 1, "lid_assembly_pose": 1, "pcb_mock": 1, "assembly": 3}
NOT_PRINTED = {"pcb_mock"}
QUICK_THICKNESS_SAMPLES = 6000
FULL_THICKNESS_SAMPLES = 20000


def _legacy(rep: Report, part_id: str) -> list[Finding]:
    return [from_check(c, part_id) for c in rep.checks]


def context_findings(ctx: ValidationContext) -> list[Finding]:
    """Findings about the *basis* of the validation: which printer volume and which material data were used."""
    out = []
    if ctx.nominal:
        out.append(Finding("ctx.printer_profile", "Printability", DEFAULT_POLICY.nominal_profile_status,
                           "no PrinterProfile supplied: the NOMINAL 256x256x256 mm envelope was used instead of the slicer's effective build volume and exclusion zones",
                           Method.EXACT, expected_value="PrinterProfile", actual_value="nominal", evidence=ctx.to_dict(),
                           suggested_fix="pass ValidationContext.from_printerbot() / from_profiles() to use the slicer profile"))
    else:
        out.append(Finding("ctx.printer_profile", "Printability", PASS, f"effective build volume from slicer machine profile '{ctx.printer_name}': {ctx.build_volume.size} mm, exclusion zones {list(ctx.build_volume.exclude)}",
                           Method.EXACT, actual_value=list(ctx.build_volume.size), unit="mm", evidence=ctx.to_dict()))
    out += material_findings(ctx)
    return out


class ValidationEngine:
    def __init__(self, ctx: Optional[ValidationContext] = None, policy: Policy = DEFAULT_POLICY, mode: str = "full"):
        if mode not in ("quick", "full"):
            raise ValueError("mode must be 'quick' or 'full'")
        self.ctx = ctx or ValidationContext.nominal_context()
        self.policy = policy
        self.mode = mode
        self.timings: dict[str, float] = {}

    def _t(self, key: str, t0: float) -> None:
        self.timings[key] = round(self.timings.get(key, 0.0) + time.perf_counter() - t0, 4)

    # ------------------------------------------------------------------------------------------------ one part
    def validate_part(self, name: str, mesh: Optional[trimesh.Trimesh] = None, shape: Any = None, expected_solids: Optional[int] = 1, printed: bool = True,
                      rotation: Optional[np.ndarray] = None, expected_bbox: Any = None, expected_volume: Optional[float] = None) -> list[Finding]:
        F: list[Finding] = []
        if shape is not None:
            t0 = time.perf_counter()
            rep = Report(name)
            brepmod.check_shape(rep, shape, expect_solids=expected_solids, expect_bbox=expected_bbox, expect_volume=expected_volume)
            F += _legacy(rep, name)
            self._t("brep", t0)
        if mesh is not None:
            t0 = time.perf_counter()
            rep = Report(name)
            bb = [h - l for l, h in zip(*brepmod.tight_bbox(shape))] if shape is not None else None
            meshmod.check_mesh(rep, mesh, brep_bbox=bb, brep_volume=shape.Volume() if shape is not None else None)
            F += _legacy(rep, name)
            self._t("mesh", t0)
            if not printed:
                F.append(Finding("print.skipped", "Printability", SKIPPED, "part is not printed (mock / reference part)", Method.EXACT, name))
                return F
            F += self._print_checks(name, mesh, shape, rotation)
        return F

    def _print_checks(self, name: str, mesh: trimesh.Trimesh, shape: Any, rotation: Optional[np.ndarray]) -> list[Finding]:
        ctx = self.ctx
        F: list[Finding] = []
        if len(mesh.faces) == 0:
            return [Finding("print.skipped", "Printability", SKIPPED, "mesh is empty: print analysis not possible", Method.EXACT, name)]
        t0 = time.perf_counter()
        th = analyze_thickness(mesh, ctx, shape=shape, max_samples=QUICK_THICKNESS_SAMPLES if self.mode == "quick" else FULL_THICKNESS_SAMPLES, refine=self.mode == "full")
        F += thickness_findings(th, ctx, name)
        self._t("thickness", t0)
        t0 = time.perf_counter()
        if self.mode == "quick":
            m, _ = orient_mesh(mesh, rotation)
            ok, notes = ctx.build_volume.fits(tuple(float(x) for x in m.extents))
            F.append(Finding("print.build_volume", "Printability", (PASS if not ctx.nominal else WARNING) if ok else FAIL,
                             ("fits" if ok else "; ".join(notes)) + f" the {'nominal' if ctx.nominal else 'effective'} print volume {ctx.build_volume.size}", Method.EXACT, name,
                             expected_value=list(ctx.build_volume.size), actual_value=[round(float(x), 2) for x in m.extents], unit="mm",
                             evidence={"nominal_profile": ctx.nominal, "printer": ctx.printer_name}))
            F.append(Finding("print.layers", "Printability", SKIPPED, "layer-outline printability analysis is part of full validation (quick mode)", Method.HEURISTIC, name))
        else:
            pr = analyze_printability(mesh, ctx, rotation)
            F += printability_findings(pr, ctx, name)
            F += body_gap_findings(mesh, ctx, name)
        self._t("printability", t0)
        return F

    # ------------------------------------------------------------------------------------------------ directory (legacy-compatible entry)
    def validate_directory(self, input_dir: str | Path, expected_solids: Optional[dict[str, int]] = None, not_printed: Optional[set[str]] = None) -> UnifiedReport:
        t_all = time.perf_counter()
        self.timings = {}
        inp = Path(input_dir)
        if not inp.is_dir():
            raise GeometryError(f"input directory not found: {inp}")
        steps, stls = sorted(inp.glob("*.step")), sorted(inp.glob("*.stl"))
        if not steps and not stls:
            raise GeometryError(f"no .step or .stl files in {inp}")
        # the built-in expectations (e.g. assembly = 3 solids) describe the Phase A enclosure output only
        exp = {**(EXPECTED_SOLIDS if (inp / PARAMS_FILE).is_file() else {}), **(expected_solids or {})}
        npr = NOT_PRINTED | set(not_printed or ())
        shapes: dict[str, Any] = {}
        meshes: dict[str, trimesh.Trimesh] = {}
        F: list[Finding] = context_findings(self.ctx)
        for f in steps:
            try:
                shapes[f.stem] = step_shape(f)
            except Exception as exc:
                F.append(Finding("step_import", "Geometry", FAIL, f"cannot import {f.name}: {exc}", Method.EXACT, f.stem))
        for f in stls:
            try:
                meshes[f.stem] = meshmod.load_mesh(f)
            except Exception as exc:
                F.append(Finding("stl_import", "Mesh", FAIL, f"cannot import {f.name}: {exc}", Method.EXACT, f.stem))
        for name in sorted(set(shapes) | set(meshes)):
            F += self.validate_part(name, meshes.get(name), shapes.get(name), exp.get(name), printed=name not in npr)
        pj = inp / PARAMS_FILE
        if pj.is_file() and all(k in shapes for k in ("base", "lid_assembly_pose", "pcb_mock")):
            t0 = time.perf_counter()
            rep = Report("enclosure")
            try:
                cfg = config_from_dict(json.loads(pj.read_text(encoding="utf-8")))
                brepmod.check_enclosure(rep, cfg, shapes["base"], shapes["lid_assembly_pose"], shapes["pcb_mock"])
            except Exception as exc:
                rep.add("enclosure_checks", "assembly", "exact", FAIL, f"enclosure checks failed to run: {exc}")
            F += _legacy(rep, "enclosure_assembly")
            self._t("assembly", t0)
        F.append(Finding("review.physical_fit", "ManualReview", REVIEW, "fit against real hardware, printer behaviour and material are not verified by this software", Method.MANUAL))
        rep_out = UnifiedReport(str(inp), enforce(F, self.policy), self.ctx.to_dict(), self.mode)
        self.timings["total"] = round(time.perf_counter() - t_all, 4)
        rep_out.timings_s = dict(self.timings)
        return rep_out


def validate_directory_engine(input_dir: str | Path, out_dir: str | Path | None = None, ctx: Optional[ValidationContext] = None, mode: str = "full", **kw: Any) -> UnifiedReport:
    eng = ValidationEngine(ctx, mode=mode)
    rep = eng.validate_directory(input_dir, **kw)
    out = Path(out_dir) if out_dir else Path(input_dir)
    rep.write(out)
    return rep


def validate_mesh_file(path: str | Path, ctx: Optional[ValidationContext] = None, mode: str = "full", part_id: Optional[str] = None) -> UnifiedReport:
    p = Path(path)
    eng = ValidationEngine(ctx, mode=mode)
    t0 = time.perf_counter()
    m = meshmod.load_mesh(p)
    F = context_findings(eng.ctx) + eng.validate_part(part_id or p.stem, m)
    r = UnifiedReport(str(p), enforce(F), eng.ctx.to_dict(), mode)
    r.timings_s = {**eng.timings, "total": round(time.perf_counter() - t0, 4)}
    return r


def merge(reports: Sequence[UnifiedReport], subject: str) -> UnifiedReport:
    out = UnifiedReport(subject, [f for r in reports for f in r.findings], reports[0].context if reports else {}, reports[0].mode if reports else "full")
    for r in reports:
        for k, v in r.timings_s.items():
            out.timings_s[k] = round(out.timings_s.get(k, 0.0) + v, 4)
    return out
