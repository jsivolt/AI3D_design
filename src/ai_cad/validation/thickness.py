"""Advanced wall-thickness analysis (Phase C2).

Combination of
  1. exact B-rep measurement: opposing parallel planar faces and coaxial concentric cylinders (EXACT),
  2. surface-normal ray casting on the tessellated model (MEASURED, resolution limited),
  3. adaptive local refinement around every thin candidate,
  4. spatial indexing (cKDTree for neighbourhoods / clustering, trimesh ray BVH),
  5. artefact filtering: grazing hits, hits next to sharp edges and unconfirmed single samples are *not* counted as thin walls,
     they are reported separately (REVIEW) so nothing is silently dropped.

The result keeps the global minimum AND the thin regions (location, size), because percentiles alone can hide a small defect.
"""
from __future__ import annotations

from dataclasses import dataclass, field
from typing import Any, Optional

import numpy as np
import trimesh
from scipy.sparse import coo_matrix
from scipy.sparse.csgraph import connected_components
from scipy.spatial import cKDTree

from .context import ValidationContext
from .findings import Finding, Method
from .result import FAIL, PASS, REVIEW, WARNING

GRAZING_COS = 0.3          # hit-surface alignment below this = grazing ray (not a wall)
EDGE_ANGLE_DEG = 35.0      # dihedral angle that counts as a sharp edge
EDGE_MARGIN_MM = 0.12      # samples closer than this to a sharp edge are not trusted on their own


@dataclass
class ThinRegion:
    id: int
    centroid: tuple[float, float, float]
    bbox_min: tuple[float, float, float]
    bbox_max: tuple[float, float, float]
    min_thickness: float
    mean_thickness: float
    n_samples: int
    area_estimate_mm2: float
    kind: str
    confirmed: bool = True

    def to_dict(self) -> dict[str, Any]:
        return {k: (list(v) if isinstance(v, tuple) else v) for k, v in self.__dict__.items()}


@dataclass
class ThicknessResult:
    n_samples: int = 0
    n_valid: int = 0
    n_no_hit: int = 0
    n_grazing: int = 0
    n_edge_unconfirmed: int = 0
    spacing_mm: float = 0.0
    limit_mm: float = 0.0
    min_mm: Optional[float] = None
    mean_mm: Optional[float] = None
    p01_mm: Optional[float] = None
    p05_mm: Optional[float] = None
    p50_mm: Optional[float] = None
    regions: list[ThinRegion] = field(default_factory=list)
    unconfirmed: list[dict[str, Any]] = field(default_factory=list)
    brep: list[dict[str, Any]] = field(default_factory=list)
    brep_min_mm: Optional[float] = None
    limitations: list[str] = field(default_factory=list)
    points: Optional[np.ndarray] = None       # valid samples (n,3)
    values: Optional[np.ndarray] = None       # their thickness
    face_index: Optional[np.ndarray] = None

    def summary(self) -> dict[str, Any]:
        d = {k: getattr(self, k) for k in ("n_samples", "n_valid", "n_no_hit", "n_grazing", "n_edge_unconfirmed", "spacing_mm", "limit_mm", "min_mm",
                                           "mean_mm", "p01_mm", "p05_mm", "p50_mm", "brep_min_mm", "limitations")}
        d["regions"] = [r.to_dict() for r in self.regions]
        d["unconfirmed"] = self.unconfirmed
        d["brep_pairs"] = self.brep
        return d


# ----------------------------------------------------------------------------------------------- B-rep (exact)
def brep_wall_measurements(shape, probe_max: float, max_pairs: int = 800) -> list[dict[str, Any]]:
    """Exact wall thickness for opposing parallel planes and concentric cylinders (tube walls, hole-to-boss walls). Limited to those two
    surface pairings; other surface pairs (wedges, free-form) are only covered by the mesh method."""
    out: list[dict[str, Any]] = []
    faces = list(shape.Faces())
    if len(faces) > 600:
        return [{"note": f"B-rep pairing skipped: {len(faces)} faces"}]
    planes, cyls = [], []
    for f in faces:
        gt = f.geomType()
        try:
            if gt == "PLANE":
                c, n = f.Center(), f.normalAt()
                planes.append((f, np.array([c.x, c.y, c.z]), np.array([n.x, n.y, n.z])))
            elif gt == "CYLINDER":
                ad = f._geomAdaptor().Cylinder()
                loc, ax = ad.Location(), ad.Axis().Direction()
                c = f.positionAt(0.5, 0.5)
                n = f.normalAt(c)
                p0 = np.array([loc.X(), loc.Y(), loc.Z()])
                a = np.array([ax.X(), ax.Y(), ax.Z()])
                rad = np.array([c.x, c.y, c.z]) - p0
                rad -= a * rad.dot(a)
                convex = float(np.array([n.x, n.y, n.z]).dot(rad)) > 0
                cyls.append((f, p0, a, float(ad.Radius()), convex))
        except Exception:
            continue
    checked = 0
    for i in range(len(planes)):
        for j in range(i + 1, len(planes)):
            fi, ci, ni = planes[i]
            fj, cj, nj = planes[j]
            if ni.dot(nj) > -0.9999:
                continue
            d = float((cj - ci).dot(-ni))
            if d <= 1e-6 or d > probe_max:
                continue
            checked += 1
            if checked > max_pairs:
                break
            dist = fi.distance(fj)
            if abs(dist - d) < 1e-4:
                c = fi.Center()
                out.append({"kind": "planar", "thickness_mm": round(d, 5), "location": [round(c.x, 3), round(c.y, 3), round(c.z, 3)],
                            "area_mm2": round(min(fi.Area(), fj.Area()), 3)})
    for i in range(len(cyls)):
        for j in range(len(cyls)):
            fi, pi, ai, ri, vi = cyls[i]
            fj, pj, aj, rj, vj = cyls[j]
            if not (vi and not vj) or abs(abs(ai.dot(aj)) - 1) > 1e-6 or ri <= rj:
                continue
            off = pj - pi
            off -= ai * off.dot(ai)
            if np.linalg.norm(off) > 1e-4 or (ri - rj) > probe_max:
                continue
            if abs(fi.distance(fj) - (ri - rj)) < 1e-4:
                c = fi.Center()
                out.append({"kind": "cylindrical", "thickness_mm": round(ri - rj, 5), "r_outer": round(ri, 4), "r_inner": round(rj, 4),
                            "location": [round(c.x, 3), round(c.y, 3), round(c.z, 3)], "area_mm2": round(min(fi.Area(), fj.Area()), 3)})
    return out


def hole_axes(shape) -> list[tuple[np.ndarray, np.ndarray, float]]:
    """(point on axis, axis direction, radius) of every concave cylindrical face (holes, bores)."""
    res = []
    for f in shape.Faces():
        try:
            if f.geomType() != "CYLINDER":
                continue
            ad = f._geomAdaptor().Cylinder()
            loc, ax = ad.Location(), ad.Axis().Direction()
            c = f.positionAt(0.5, 0.5)
            n = f.normalAt(c)
            p0 = np.array([loc.X(), loc.Y(), loc.Z()])
            a = np.array([ax.X(), ax.Y(), ax.Z()])
            rad = np.array([c.x, c.y, c.z]) - p0
            rad -= a * rad.dot(a)
            if float(np.array([n.x, n.y, n.z]).dot(rad)) < 0:
                res.append((p0, a, float(ad.Radius())))
        except Exception:
            continue
    return res


# ----------------------------------------------------------------------------------------------- mesh sampling
def _feature_edge_points(mesh: trimesh.Trimesh, angle_deg: float) -> np.ndarray:
    adj = mesh.face_adjacency
    ang = np.degrees(mesh.face_adjacency_angles)
    sharp = adj[ang > angle_deg]
    if len(sharp) == 0:
        return np.zeros((0, 3))
    edges = mesh.face_adjacency_edges[ang > angle_deg]
    seg = mesh.vertices[edges]  # (m,2,3)
    ln = np.linalg.norm(seg[:, 1] - seg[:, 0], axis=1)
    pts = []
    for t in (0.0, 0.25, 0.5, 0.75, 1.0):
        pts.append(seg[:, 0] * (1 - t) + seg[:, 1] * t)
    # long edges: add finer points so the distance query has sub-mm resolution
    long_idx = np.where(ln > 1.0)[0]
    for k in long_idx[:4000]:
        n = int(min(ln[k] / 0.5, 200))
        tt = np.linspace(0, 1, n + 1)[:, None]
        pts.append(seg[k, 0] * (1 - tt) + seg[k, 1] * tt)
    return np.vstack(pts)


def _cast(mesh: trimesh.Trimesh, pts: np.ndarray, nrm: np.ndarray):
    """Inward ray from each surface point. Returns (thickness, exit_alignment) arrays, NaN when no hit."""
    n = len(pts)
    thick = np.full(n, np.nan)
    align = np.full(n, np.nan)
    if n == 0:
        return thick, align
    org = pts - nrm * 1e-4
    loc, ri, ti = mesh.ray.intersects_location(org, -nrm, multiple_hits=False)
    if len(ri):
        thick[ri] = np.linalg.norm(loc - org[ri], axis=1) + 1e-4
        align[ri] = np.einsum("ij,ij->i", mesh.face_normals[ti], -nrm[ri])  # >0: ray exits through that surface
    return thick, align


def _sample(mesh: trimesh.Trimesh, spacing: float, max_samples: int, seed: int):
    """Face centroids (every face gets at least one sample) + area-weighted random points at the requested spacing."""
    n_face = len(mesh.faces)
    cen_idx = np.arange(n_face) if n_face <= max_samples // 2 else np.random.default_rng(seed).choice(n_face, max_samples // 2, replace=False)
    pts = [mesh.triangles_center[cen_idx]]
    fid = [cen_idx]
    n_rand = int(min(max_samples - len(cen_idx), mesh.area / max(spacing, 1e-6) ** 2))
    if n_rand > 0:
        p, f = trimesh.sample.sample_surface(mesh, n_rand, seed=seed)
        pts.append(p)
        fid.append(f)
    P, F = np.vstack(pts), np.concatenate(fid)
    return P, F


def analyze_thickness(mesh: trimesh.Trimesh, ctx: Optional[ValidationContext] = None, shape=None, limit_mm: Optional[float] = None,
                      spacing_mm: Optional[float] = None, max_samples: int = 30000, refine: bool = True, seed: int = 0) -> ThicknessResult:
    ctx = ctx or ValidationContext()
    limit = float(limit_mm if limit_mm else ctx.rules["min_wall_mm"])
    res = ThicknessResult(limit_mm=limit)
    if len(mesh.faces) == 0 or not mesh.is_watertight:
        res.limitations.append("mesh empty or not watertight: thickness not measured")
        return res
    spacing = spacing_mm or float(max(0.4, np.sqrt(mesh.area / max_samples * 1.5)))
    res.spacing_mm = round(spacing, 3)
    P, F = _sample(mesh, spacing, max_samples, seed)
    N = mesh.face_normals[F]
    res.n_samples = len(P)
    T, A = _cast(mesh, P, N)
    nohit = np.isnan(T)
    graz = ~nohit & (A < GRAZING_COS)
    res.n_no_hit = int(nohit.sum())
    res.n_grazing = int(graz.sum())
    valid = ~nohit & ~graz

    # --- sharp edge proximity ---
    edge_pts = _feature_edge_points(mesh, EDGE_ANGLE_DEG)
    near_edge = np.zeros(len(P), bool)
    d_edge = np.full(len(P), np.inf)
    if len(edge_pts):
        d_edge, _ = cKDTree(edge_pts).query(P)
        near_edge = d_edge < EDGE_MARGIN_MM
    thin = valid & (T < limit * 1.25)

    # --- adaptive refinement: re-sample the neighbourhood of every thin candidate on the same surface ---
    confirmed = np.zeros(len(P), bool)
    if thin.any():
        all_cand = np.where(thin)[0]
        cand = all_cand if len(all_cand) <= 2500 else np.random.default_rng(seed).choice(all_cand, 2500, replace=False)
        # dense secondary sample pool, kept only near thin candidates (spatial index query), then cast once
        Pd, Fd = trimesh.sample.sample_surface(mesh, int(min(max(mesh.area / (0.35 * spacing) ** 2, 2000), 4 * max_samples)), seed=seed + 1)
        Rc = np.maximum(2.0 * spacing, 4.0 * T[cand])
        Rc = np.maximum(Rc, 1.0)
        dtree = cKDTree(Pd)
        keep = np.unique(np.concatenate([np.asarray(x, int) for x in dtree.query_ball_point(P[cand], r=Rc)])) if len(cand) else np.array([], int)
        if len(keep) > 3 * max_samples:
            keep = np.random.default_rng(seed).choice(keep, 3 * max_samples, replace=False)
        Td, Ad = _cast(mesh, Pd[keep], mesh.face_normals[Fd[keep]])
        okd = ~np.isnan(Td) & (Ad >= GRAZING_COS)
        refine_pts, refine_thin = Pd[keep][okd], Td[okd] < limit * 1.25
        if len(refine_pts):
            rtree = cKDTree(refine_pts)
            neigh = rtree.query_ball_point(P[cand], r=Rc)
            for ci_, nb in zip(cand, neigh):
                if len(nb) < 4:      # too few refinement samples to decide
                    confirmed[ci_] = not near_edge[ci_]
                    continue
                frac = float(refine_thin[nb].mean())
                confirmed[ci_] = frac >= 0.4 or (not near_edge[ci_] and frac >= 0.2)
        else:
            confirmed[cand] = ~near_edge[cand]
        if len(cand) < len(all_cand):   # candidates beyond the refinement cap inherit the decision of their nearest refined candidate
            rest = np.setdiff1d(all_cand, cand)
            _, nn = cKDTree(P[cand]).query(P[rest])
            confirmed[rest] = confirmed[cand][nn] & ~near_edge[rest]
    unconf = thin & ~confirmed
    res.n_edge_unconfirmed = int(unconf.sum())
    res.n_valid = int(valid.sum())
    vals = T[valid & ~unconf]
    if len(vals):
        res.min_mm = float(vals.min())
        res.mean_mm = float(vals.mean())
        res.p01_mm, res.p05_mm, res.p50_mm = (float(x) for x in np.percentile(vals, [1, 5, 50]))
    res.points, res.values, res.face_index = P[valid], T[valid], F[valid]

    # --- regions of confirmed thin samples (spatial index + connected components) ---
    ci = np.where(confirmed)[0]
    holes = hole_axes(shape) if shape is not None else []
    if len(ci):
        pts = P[ci]
        rad = max(3.0 * spacing, 1.2)
        pairs = cKDTree(pts).query_pairs(rad, output_type="ndarray")
        if len(pairs):   # different thickness levels are different regions
            tv = T[ci]
            pairs = pairs[np.abs(tv[pairs[:, 0]] - tv[pairs[:, 1]]) <= np.maximum(0.12, 0.25 * np.minimum(tv[pairs[:, 0]], tv[pairs[:, 1]]))]
        g = coo_matrix((np.ones(len(pairs)), (pairs[:, 0], pairs[:, 1])), shape=(len(ci), len(ci))) if len(pairs) else coo_matrix((len(ci), len(ci)))
        ncomp, lab = connected_components(g, directed=False)
        for k in range(ncomp):
            m = ci[lab == k]
            pp, tt = P[m], T[m]
            res.regions.append(ThinRegion(0, tuple(np.round(pp.mean(0), 3)), tuple(np.round(pp.min(0), 3)), tuple(np.round(pp.max(0), 3)),
                                          float(tt.min()), float(tt.mean()), int(len(m)), round(len(m) * spacing ** 2, 2),
                                          _kind(pp, N[m], d_edge[m], holes, limit)))
        res.regions.sort(key=lambda r: r.min_thickness)
        for i, r in enumerate(res.regions, 1):
            r.id = i
    ui = np.where(unconf)[0]
    if len(ui):
        for i in ui[:25]:
            res.unconfirmed.append({"location": [round(float(x), 3) for x in P[i]], "thickness_mm": round(float(T[i]), 4), "dist_to_sharp_edge_mm": round(float(d_edge[i]), 3)})

    # --- exact B-rep measurements ---
    if shape is not None:
        try:
            res.brep = brep_wall_measurements(shape, probe_max=max(limit * 6, 6.0))
            ex = [b["thickness_mm"] for b in res.brep if "thickness_mm" in b]
            res.brep_min_mm = min(ex) if ex else None
        except Exception as exc:  # exact pairing is an add-on; never fail the analysis because of it
            res.limitations.append(f"B-rep pairing failed: {exc!r}")
    res.limitations += [
        f"mesh sampling: {res.n_samples} points, ~{spacing:.2f} mm spacing; every face centroid is sampled, random points fill the rest. A feature narrower than the spacing that lies inside one large triangle is not guaranteed to be hit.",
        "thickness = first-hit distance along the inward surface normal; for sloped (wedge) walls this is longer than the perpendicular distance between the faces (over-estimate by 1/cos of the slope).",
        f"hits with surface alignment cos < {GRAZING_COS} are treated as grazing and excluded ({res.n_grazing} samples).",
        f"thin candidates within {EDGE_MARGIN_MM} mm of an edge sharper than {EDGE_ANGLE_DEG:.0f} deg need confirmation by neighbours; unconfirmed ones are reported as REVIEW, not counted.",
        "B-rep exact pairing covers parallel planar pairs and concentric cylinders only.",
    ]
    return res


def _kind(pts: np.ndarray, nrm: np.ndarray, d_edge: np.ndarray, holes, limit: float) -> str:
    for p0, a, r in holes:
        v = pts - p0
        radial = np.linalg.norm(v - np.outer(v.dot(a), a), axis=1)
        if np.median(np.abs(radial - r)) < max(1.5 * limit, 1.0) and np.median(radial) > 0:
            return "hole_or_bore_wall"
    if len(pts) >= 3 and np.median(d_edge) < 0.6:
        return "sharp_edge_or_knife_edge"
    ref = nrm[0]
    planar = float((np.abs(nrm @ ref) > 0.98).mean()) > 0.9
    return "planar_wall" if planar else "curved_wall"


# ----------------------------------------------------------------------------------------------- findings
def thickness_findings(res: ThicknessResult, ctx: ValidationContext, part_id: str = "", prefix: str = "") -> list[Finding]:
    out: list[Finding] = []
    lim = res.limit_mm
    fail_below = 0.9 * ctx.line_width
    ev = {"samples": res.n_samples, "spacing_mm": res.spacing_mm, "limitations": res.limitations, "rule_source": ctx.rules.get("min_wall_mm").to_dict()}
    if res.min_mm is None:
        return [Finding(f"{prefix}wall.thickness", "WallThickness", REVIEW, "wall thickness could not be measured (mesh empty / not watertight / no ray hits)",
                        Method.MEASURED, part_id=part_id, evidence=ev, suggested_fix="repair the mesh, then re-run")]
    ev.update(summary={k: v for k, v in res.summary().items() if k not in ("regions", "unconfirmed", "brep_pairs", "limitations")})
    thin = [r for r in res.regions]
    worst = min((r.min_thickness for r in thin), default=None)
    if thin:
        st = FAIL if worst < fail_below else WARNING
        for r in thin[:20]:
            rs = FAIL if r.min_thickness < fail_below else WARNING
            out.append(Finding(f"{prefix}wall.thin_region", "WallThickness", rs,
                               f"thin {r.kind.replace('_', ' ')} #{r.id}: min {r.min_thickness:.3f} mm (< {lim:.2f} mm), ~{r.area_estimate_mm2:.1f} mm^2 around {tuple(round(float(x), 1) for x in r.centroid)}",
                               Method.MEASURED, part_id=part_id, location={"centroid": [float(x) for x in r.centroid], "bbox_min": [float(x) for x in r.bbox_min], "bbox_max": [float(x) for x in r.bbox_max], "region_id": r.id},
                               expected_value=f">= {lim:.2f}", actual_value=round(r.min_thickness, 4), unit="mm", evidence={"kind": r.kind, "samples": r.n_samples, "mean_mm": round(r.mean_thickness, 4)},
                               suggested_fix=f"increase local wall to >= {lim:.2f} mm (preferably a multiple of the {ctx.line_width:.2f} mm line width)"))
        out.insert(0, Finding(f"{prefix}wall.min", "WallThickness", st, f"{len(thin)} thin region(s); global minimum {res.min_mm:.3f} mm; percentiles P01 {res.p01_mm:.2f} / P05 {res.p05_mm:.2f} / P50 {res.p50_mm:.2f} mm - "
                                                                    "percentiles do not replace the region list",
                              Method.MEASURED, part_id=part_id, expected_value=f">= {lim:.2f}", actual_value=round(res.min_mm, 4), unit="mm", evidence=ev))
    else:
        coarse = res.spacing_mm > 3 * lim
        nohit_frac = res.n_no_hit / max(res.n_samples, 1)
        if coarse or nohit_frac > 0.02:
            out.append(Finding(f"{prefix}wall.min", "WallThickness", REVIEW,
                               f"no thin region found (min {res.min_mm:.3f} mm) but sampling is coarse ({res.spacing_mm:.2f} mm) or {nohit_frac * 100:.1f}% of rays had no hit",
                               Method.MEASURED, part_id=part_id, expected_value=f">= {lim:.2f}", actual_value=round(res.min_mm, 4), unit="mm", evidence=ev))
        else:
            out.append(Finding(f"{prefix}wall.min", "WallThickness", PASS, f"min sampled thickness {res.min_mm:.3f} mm >= {lim:.2f} mm (P01 {res.p01_mm:.2f}, P05 {res.p05_mm:.2f}, P50 {res.p50_mm:.2f}); sampled, not exhaustive",
                               Method.MEASURED, part_id=part_id, expected_value=f">= {lim:.2f}", actual_value=round(res.min_mm, 4), unit="mm", evidence=ev, confidence=0.8))
    if res.unconfirmed:
        out.append(Finding(f"{prefix}wall.unconfirmed_samples", "WallThickness", REVIEW,
                           f"{res.n_edge_unconfirmed} thin sample(s) next to sharp edges were not confirmed by neighbouring samples (likely sampling artefacts); listed in evidence",
                           Method.MEASURED, part_id=part_id, evidence={"samples": res.unconfirmed}, confidence=0.4,
                           suggested_fix="inspect the listed locations in the slicer preview if the part has knife edges"))
    ex = [b for b in res.brep if "thickness_mm" in b]
    if ex:
        m = min(ex, key=lambda b: b["thickness_mm"])
        s = FAIL if m["thickness_mm"] < fail_below else (WARNING if m["thickness_mm"] < lim else PASS)
        out.append(Finding(f"{prefix}wall.brep_exact", "WallThickness", s, f"exact B-rep wall pairs: {len(ex)} found, minimum {m['thickness_mm']:.3f} mm ({m['kind']})", Method.EXACT, part_id=part_id,
                           location={"point": m["location"]}, expected_value=f">= {lim:.2f}", actual_value=m["thickness_mm"], unit="mm",
                           evidence={"pairs": ex[:30], "scope": "parallel planes and concentric cylinders only; absence of a pair does not mean absence of thin walls"}))
    return out


# ----------------------------------------------------------------------------------------------- preview
def thickness_colors(mesh: trimesh.Trimesh, res: ThicknessResult, vmax: float) -> np.ndarray:
    """Per-face RGB from the nearest valid thickness samples (grey where unknown)."""
    import matplotlib
    cm = matplotlib.colormaps["turbo_r"]
    cols = np.full((len(mesh.faces), 3), 0.7)
    if res.points is None or len(res.points) == 0:
        return cols
    tree = cKDTree(res.points)
    d, i = tree.query(mesh.triangles_center, k=1)
    t = np.where(d < max(2 * res.spacing_mm, 1.0), res.values[i], np.nan)
    ok = ~np.isnan(t)
    cols[ok] = cm(np.clip(t[ok] / vmax, 0, 1))[:, :3]
    return cols


def render_thickness_png(mesh: trimesh.Trimesh, res: ThicknessResult, path, vmax: Optional[float] = None, title: str = "wall thickness", views=((28, -55),)):
    from ..utils.preview import render_png
    vmax = vmax or max(res.limit_mm * 4, 2.0)
    cols = thickness_colors(mesh, res, vmax)
    outs = []
    for k, (e, a) in enumerate(views):
        p = str(path) if len(views) == 1 else str(path).replace(".png", f"_{k}.png")
        outs.append(render_png([(mesh, cols, 1.0)], p, e, a, f"{title} (limit {res.limit_mm:.2f} mm)", 700, colorbar=(0, vmax, "turbo_r", "thickness (mm)")))
    return outs
