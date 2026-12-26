"""Print orientation analysis and recommendation (Phase C5).

Stage 1 - fast geometric screening of every candidate (face-normal statistics, build-volume fit, height, first-layer contact).
Stage 1b - layer-outline printability analysis (fdm.py) of each candidate (cheap: well under a second per candidate on this host).
Stage 2 - optional real offline slicing of the best `slice_top` candidates (default 3) with the Bambu Studio SDK.

The original part / assembly coordinates are never modified: each candidate carries a 4x4 transform from part coordinates to print
coordinates, and the oriented model is exported as a separate print-pose file.
"""
from __future__ import annotations

import tempfile
import time
from dataclasses import dataclass, field
from pathlib import Path
from typing import Any, Optional, Sequence

import numpy as np
import trimesh

from ..core.geometry import Geometry
from ..core.types import Part
from ..errors import GeometryError, ParameterError
from ..materials.db import MaterialProfile
from ..slicer.profiles import PrinterProfile as MachineProfile
from ..slicer.profiles import ProfileSet
from .context import ValidationContext
from .fdm import PrintabilityResult, analyze_printability, orient_mesh, rotation_down

AXES = ("-Z", "+Z", "-X", "+X", "-Y", "+Y")   # direction (part coordinates) that points to the bed; "-Z" = as modelled
DEFAULT_WEIGHTS = {"support": 3.0, "overhang": 1.0, "height": 0.5, "contact": 1.0, "island": 2.0, "bridge": 0.5, "critical": 2.0, "load": 1.5}


@dataclass
class Candidate:
    name: str
    rotation: list[list[float]]
    transform: list[list[float]]
    scores: dict[str, float] = field(default_factory=dict)
    cost: float = float("inf")
    feasible: bool = True
    rank: int = 0
    notes: list[str] = field(default_factory=list)
    printability: Optional[dict[str, Any]] = None
    slice: Optional[dict[str, Any]] = None
    files: dict[str, str] = field(default_factory=dict)

    def to_dict(self) -> dict[str, Any]:
        return self.__dict__.copy()


@dataclass
class OrientationResult:
    candidates: list[Candidate]
    recommended: Optional[Candidate]
    reason: str = ""
    weights: dict[str, float] = field(default_factory=dict)
    seconds: float = 0.0
    sliced: bool = False
    nominal_context: bool = True
    disclaimer: str = ("ranking is a heuristic score from CAD geometry (and real slices for the top candidates if enabled); it is not a guarantee of print quality or strength; "
                       "original design/assembly coordinates were not modified")

    def to_dict(self) -> dict[str, Any]:
        return {"recommended": self.recommended.name if self.recommended else None, "reason": self.reason, "weights": self.weights, "seconds": round(self.seconds, 3),
                "sliced": self.sliced, "nominal_context": self.nominal_context, "disclaimer": self.disclaimer, "candidates": [c.to_dict() for c in self.candidates]}


def geometry_to_mesh(g: Geometry | Part | trimesh.Trimesh, tolerance: float = 0.02) -> trimesh.Trimesh:
    if isinstance(g, trimesh.Trimesh):
        return g
    from ..exporters.io import export_stl
    geom = g.geometry if isinstance(g, Part) else g
    with tempfile.TemporaryDirectory(prefix="aicad_mesh_") as td:
        p = export_stl(geom.native, Path(td) / "m.stl", tolerance=tolerance, drop_degenerate=True)
        return trimesh.load(str(p), force="mesh")


def _context(printer_profile: Any, material: Optional[MaterialProfile]) -> tuple[ValidationContext, Optional[ProfileSet]]:
    if printer_profile is None:
        return ValidationContext.nominal_context(material), None
    if isinstance(printer_profile, ValidationContext):
        return printer_profile, None
    if isinstance(printer_profile, ProfileSet):
        return ValidationContext.from_profiles(printer_profile, material), printer_profile
    if isinstance(printer_profile, MachineProfile):
        raise ParameterError("pass a ProfileSet (printer+process+filament) or a ValidationContext; a machine profile alone lacks layer/line settings")
    raise ParameterError(f"unsupported printer_profile type {type(printer_profile).__name__}")


def _tilted(base_name: str, R0: np.ndarray, axis: int, deg: float) -> tuple[str, np.ndarray]:
    a = np.radians(deg)
    c, s = np.cos(a), np.sin(a)
    Rt = np.array([[1, 0, 0], [0, c, -s], [0, s, c]]) if axis == 0 else np.array([[c, 0, s], [0, 1, 0], [-s, 0, c]])
    return f"{base_name} tilt {'XY'[axis]}{deg:+g}", Rt @ R0


def screen(mesh: trimesh.Trimesh, R: np.ndarray, ctx: ValidationContext) -> dict[str, float]:
    """Stage 1: cheap face-normal metrics for rotation R (part -> print coordinates before the drop to the bed)."""
    n = mesh.face_normals @ R.T
    v = mesh.vertices @ R.T
    zmin = v[:, 2].min()
    zc = (mesh.triangles_center @ R.T)[:, 2]
    area = mesh.area_faces
    lim = np.sin(np.radians(ctx.rules["overhang_deg"]))
    down = n[:, 2] < -lim
    on_bed = (zc - zmin) < 0.05
    over = down & ~on_bed
    ext = v.max(0) - v.min(0)
    contact = float(area[(n[:, 2] < -0.999) & on_bed].sum())
    return {"overhang_area": float(area[over].sum()), "contact_area": contact, "height": float(ext[2]), "extent_x": float(ext[0]), "extent_y": float(ext[1]),
            "total_area": float(area.sum())}


def _cost(m: dict[str, float], pr: Optional[PrintabilityResult], w: dict[str, float], hmin: float, critical: Sequence[np.ndarray], load: Optional[np.ndarray],
          mesh: trimesh.Trimesh, R: np.ndarray, ctx: ValidationContext) -> dict[str, float]:
    s: dict[str, float] = {}
    s["overhang"] = m["overhang_area"] / max(m["total_area"], 1e-9)
    s["height"] = m["height"] / max(hmin, 1e-9) - 1.0
    s["contact"] = -min(m["contact_area"] / max(m["extent_x"] * m["extent_y"], 1e-9), 1.0)
    if pr is not None and pr.n_layers:
        s["support"] = min(pr.support_ratio, 1.5)
        s["island"] = float(len([r for r in pr.risks if r.kind == "island"]))
        s["bridge"] = min(pr.bridge_max_span / max(ctx.rules["bridge_max_mm"], 1e-9), 2.0)
    else:
        s["support"] = s["overhang"]
        s["island"] = 0.0
        s["bridge"] = 0.0
    nrm = mesh.face_normals @ R.T
    crit = 0.0
    for cn in critical:
        cn = np.asarray(cn, float) / np.linalg.norm(cn)
        sel = (mesh.face_normals @ cn) > 0.98
        if sel.any():
            crit += float(mesh.area_faces[sel][nrm[sel, 2] < -0.5].sum() / mesh.area_faces[sel].sum())
    s["critical"] = crit / max(len(critical), 1) if critical else 0.0
    s["load"] = abs(float((R @ (np.asarray(load, float) / np.linalg.norm(load)))[2])) if load is not None else 0.0
    s["total"] = sum(w[k] * s[k] for k in w if k in s)
    return s


def optimize_orientation(part: Geometry | Part | trimesh.Trimesh, printer_profile: Any = None, material_profile: Optional[MaterialProfile] = None, max_candidates: int = 6,
                         user_orientations: Sequence[str] = (), angle_search: bool = False, critical_normals: Sequence[Sequence[float]] = (), load_direction: Optional[Sequence[float]] = None,
                         weights: Optional[dict[str, float]] = None, slicer: Any = None, slice_top: int = 3, output_dir: str | Path | None = None,
                         slice_timeout_s: float = 120.0) -> OrientationResult:
    """Rank print orientations. `printer_profile`: ProfileSet | ValidationContext | None (None -> nominal profile, flagged).
    `user_orientations`: extra candidates from AXES (e.g. ['+X']). `angle_search`: add +-15/30 deg tilts of the best axis candidate (stage 1 only).
    Slicing (stage 2) runs only when `slicer`, a ProfileSet and `output_dir` are supplied; at most `slice_top` (<=3 recommended) candidates are sliced."""
    t0 = time.perf_counter()
    ctx, profiles = _context(printer_profile, material_profile)
    mesh = geometry_to_mesh(part)
    if len(mesh.faces) == 0 or not mesh.is_watertight:
        raise GeometryError("orientation analysis needs a watertight mesh")
    if max_candidates < 1:
        raise ParameterError("max_candidates must be >= 1")
    W = {**DEFAULT_WEIGHTS, **(weights or {})}
    names = list(dict.fromkeys(list(AXES) + list(user_orientations)))
    for nme in names:
        if nme not in AXES:
            raise ParameterError(f"orientation {nme!r} must be one of {AXES}")
    cands_R: list[tuple[str, np.ndarray]] = [(f"bottom={n}" + (" (as modelled)" if n == "-Z" else ""), rotation_down(n)) for n in names]
    # stage 1
    scr = {nm: screen(mesh, R, ctx) for nm, R in cands_R}
    if angle_search:
        order = sorted(cands_R, key=lambda c: scr[c[0]]["overhang_area"])[:2]
        for nm, R in order:
            for ax in (0, 1):
                for deg in (-30, -15, 15, 30):
                    n2, R2 = _tilted(nm, R, ax, deg)
                    cands_R.append((n2, R2))
                    scr[n2] = screen(mesh, R2, ctx)
    keep = sorted(cands_R, key=lambda c: scr[c[0]]["overhang_area"] / max(scr[c[0]]["total_area"], 1e-9) + 0.05 * scr[c[0]]["height"] / 100)
    mandatory = [c for c in cands_R if c[0].split(" ")[0].replace("bottom=", "") in user_orientations]
    sel = keep[:max_candidates]
    for c in mandatory:
        if c not in sel:
            sel.append(c)
    hmin = min(scr[nm]["height"] for nm, _ in sel)
    out: list[Candidate] = []
    for nm, R in sel:
        _, T = orient_mesh(mesh, R)
        cand = Candidate(nm, np.round(R, 9).tolist(), np.round(T, 6).tolist())
        m = scr[nm]
        pr = analyze_printability(mesh, ctx, R, nm)
        cand.feasible = bool(pr.build_ok)
        if not pr.build_ok:
            cand.notes += pr.build_notes
        cand.printability = {k: v for k, v in pr.to_dict().items() if k not in ("risks", "limitations", "transform")}
        s = _cost(m, pr, W, hmin, [np.asarray(c, float) for c in critical_normals], np.asarray(load_direction, float) if load_direction is not None else None, mesh, R, ctx)
        cand.scores = {**{k: round(v, 4) for k, v in s.items()}, "height_mm": round(m["height"], 2), "contact_area_mm2": round(m["contact_area"], 2), "overhang_area_mm2": round(m["overhang_area"], 2),
                       "support_volume_mm3": round(pr.support_volume_est, 1), "first_layer_area_mm2": round(pr.first_layer_area, 2)}
        cand.cost = s["total"] if cand.feasible else float("inf")
        out.append(cand)
    out.sort(key=lambda c: c.cost)
    for i, c in enumerate(out, 1):
        c.rank = i
    res = OrientationResult(out, None, weights=W, nominal_context=ctx.nominal)
    feas = [c for c in out if c.feasible]
    if feas:
        res.recommended = feas[0]
    # stage 2: real slices
    if slicer is not None and profiles is not None and output_dir and feas:
        root = Path(output_dir)
        for c in feas[:max(0, min(slice_top, len(feas)))]:
            R = np.asarray(c.rotation)
            m2, _ = orient_mesh(mesh, R)
            slug = "".join(ch if ch.isalnum() else "_" for ch in c.name).strip("_")
            d = root / slug
            d.mkdir(parents=True, exist_ok=True)
            stl = d / f"{slug}.stl"
            m2.export(str(stl))
            c.files["stl"] = str(stl)
            sr = slicer.slice(stl, profiles.printer, profiles.process, profiles.filament, d / "slice", timeout_s=slice_timeout_s)
            c.slice = {"ok": sr.ok, "time_s": sr.time_s, "filament_g": sr.filament_g, "support_detected": sr.support_detected, "wall_seconds": sr.wall_seconds,
                       "errors": sr.errors, "gcode": str(sr.gcode) if sr.gcode else None, "support_override": None}
        res.sliced = any(c.slice for c in out)
        sl = [c for c in feas if c.slice and c.slice["ok"]]
        if sl:
            # real slice results re-rank the sliced candidates: no-support first, then print time, then filament
            best = min(sl, key=lambda c: (bool(c.slice["support_detected"]), c.slice["time_s"] or 1e18, c.slice["filament_g"] or 1e18))
            res.recommended = best
    if res.recommended:
        c = res.recommended
        sc = c.scores
        why = [f"lowest combined score ({sc['total']:.3f}) among {len(feas)} feasible candidates" if not (c.slice and res.sliced) else "best real offline slice among the sliced top candidates (no support preferred, then time, then filament)",
               f"print height {sc['height_mm']} mm, first-layer area {sc['first_layer_area_mm2']} mm^2, est. support {sc['support_volume_mm3']} mm^3, overhang {sc['overhang_area_mm2']} mm^2"]
        if c.slice and c.slice["ok"]:
            why.append(f"slice: {c.slice['time_s']:.0f} s, {c.slice['filament_g']} g, support in G-code: {c.slice['support_detected']}")
        if ctx.nominal:
            why.append("NOMINAL printer context used (no profile supplied)")
        res.reason = "; ".join(why)
    else:
        res.reason = "no candidate fits the effective print volume: " + "; ".join(n for c in out for n in c.notes[:1])
    res.seconds = time.perf_counter() - t0
    return res


def export_oriented(part: Geometry | Part, cand: Candidate, out_dir: str | Path, name: str = "oriented") -> dict[str, Path]:
    """Write the print-pose model (STEP + STL) for a candidate. The input geometry is not modified."""
    import cadquery as cq
    from ..exporters.io import export_step, export_stl
    geom = part.geometry if isinstance(part, Part) else part
    T = np.asarray(cand.transform)
    from OCP.gp import gp_Trsf
    tr = gp_Trsf()
    tr.SetValues(*[float(v) for r in T[:3] for v in r])
    shape = geom.shape.moved(cq.Location(tr))
    g = Geometry(shape)
    out = Path(out_dir)
    return {"step": export_step(g.native, out / f"{name}.step"), "stl": export_stl(g.native, out / f"{name}.stl")}
