"""FDM printability analysis by layer cross-sections (Phase C4).

The model is sliced at layer-height steps and consecutive layer outlines are compared (shapely). From that we derive overhang / bridge /
unsupported-island candidates, a vertical-projection estimate of support volume, first-layer footprint, thin features, narrow gaps and
tall slender columns.

Everything here is a PREDICTION from CAD geometry. The slicer's own support/bridge logic, tree supports, speeds and real print quality are
not modelled; results are HEURISTIC (confidence capped) unless they are pure geometry (build volume, first-layer area).
"""
from __future__ import annotations

from dataclasses import dataclass, field
from typing import Any, Optional

import numpy as np
import shapely
import trimesh
from shapely.geometry import MultiPolygon, Polygon
from shapely.ops import unary_union
from shapely.strtree import STRtree

from .context import ValidationContext
from .findings import Finding, Method
from .result import FAIL, PASS, REVIEW, SKIPPED, WARNING

MAX_LAYERS = 600


@dataclass
class Risk:
    kind: str                       # overhang | bridge | island | thin_feature | narrow_gap | slender | small_contact
    z: float                        # height above bed (mm)
    centroid: tuple[float, float]
    area_mm2: float
    detail: dict[str, Any] = field(default_factory=dict)
    geom: Any = None

    def to_dict(self) -> dict[str, Any]:
        return {"kind": self.kind, "z_mm": round(self.z, 3), "xy_mm": [round(c, 2) for c in self.centroid], "area_mm2": round(self.area_mm2, 3), **self.detail}


@dataclass
class PrintabilityResult:
    orientation: str = "as modelled"
    transform: Optional[list[list[float]]] = None
    extents: tuple[float, float, float] = (0, 0, 0)
    n_layers: int = 0
    layer_height: float = 0.0
    first_layer_area: float = 0.0
    first_layer_ratio: float = 0.0   # footprint area / bbox plan area
    part_volume: float = 0.0
    overhang_area: float = 0.0
    bridge_area: float = 0.0
    island_area: float = 0.0
    bridge_max_span: float = 0.0
    support_volume_est: float = 0.0
    support_ratio: float = 0.0
    risks: list[Risk] = field(default_factory=list)
    risk_rating: str = "NONE"
    build_ok: Optional[bool] = None
    build_notes: list[str] = field(default_factory=list)
    limitations: list[str] = field(default_factory=list)
    _need_geoms: list = field(default_factory=list)

    def counts(self) -> dict[str, int]:
        c: dict[str, int] = {}
        for r in self.risks:
            c[r.kind] = c.get(r.kind, 0) + 1
        return c

    def to_dict(self) -> dict[str, Any]:
        d = {k: getattr(self, k) for k in ("orientation", "extents", "n_layers", "layer_height", "first_layer_area", "first_layer_ratio", "part_volume", "overhang_area",
                                           "bridge_area", "island_area", "bridge_max_span", "support_volume_est", "support_ratio", "risk_rating", "build_ok", "build_notes",
                                           "limitations", "transform")}
        d["risk_counts"] = self.counts()
        d["risks"] = [r.to_dict() for r in self.risks[:200]]
        d["extents"] = list(self.extents)
        return d


def orient_mesh(mesh: trimesh.Trimesh, R: Optional[np.ndarray] = None) -> tuple[trimesh.Trimesh, np.ndarray]:
    """Apply rotation R (3x3), then drop the part onto z=0 and centre it in XY. Returns (copy, 4x4 transform from input coordinates)."""
    T = np.eye(4)
    if R is not None:
        T[:3, :3] = R
    m = mesh.copy()
    m.apply_transform(T)
    lo, hi = m.bounds
    shift = np.array([-(lo[0] + hi[0]) / 2, -(lo[1] + hi[1]) / 2, -lo[2]])
    S = np.eye(4)
    S[:3, 3] = shift
    m.apply_transform(S)
    return m, S @ T


def rotation_down(axis: str) -> np.ndarray:
    """Rotation that makes the given axis direction (e.g. '-X') point towards the bed (-Z)."""
    sign = -1.0 if axis.startswith("-") else 1.0
    a = {"X": 0, "Y": 1, "Z": 2}[axis[-1].upper()]
    v = np.zeros(3)
    v[a] = sign          # the face whose normal is v must face down
    return _rot_between(v, np.array([0, 0, -1.0]))


def _rot_between(a: np.ndarray, b: np.ndarray) -> np.ndarray:
    a, b = a / np.linalg.norm(a), b / np.linalg.norm(b)
    v = np.cross(a, b)
    c = float(a.dot(b))
    if np.linalg.norm(v) < 1e-12:
        if c > 0:
            return np.eye(3)
        perp = np.array([1.0, 0, 0]) if abs(a[0]) < 0.9 else np.array([0, 1.0, 0])
        ax = np.cross(a, perp)
        ax /= np.linalg.norm(ax)
        return 2 * np.outer(ax, ax) - np.eye(3)
    k = np.array([[0, -v[2], v[1]], [v[2], 0, -v[0]], [-v[1], v[0], 0]])
    return np.eye(3) + k + k @ k * (1 / (1 + c))


def _layer_polys(mesh: trimesh.Trimesh, heights: np.ndarray) -> list:
    zs = mesh.bounds[0][2] + heights
    sections = mesh.section_multiplane(plane_origin=[0, 0, 0], plane_normal=[0, 0, 1], heights=zs - 0.0)
    out = []
    for s in sections:
        if s is None:
            out.append(None)
            continue
        try:
            polys = s.polygons_full
        except Exception:
            polys = []
        g = unary_union([p.buffer(0) for p in polys]) if polys else None
        out.append(g if g is not None and not g.is_empty else None)
    return out


def _parts(g) -> list:
    if g is None or g.is_empty:
        return []
    if isinstance(g, Polygon):
        return [g]
    return [x for x in getattr(g, "geoms", []) if isinstance(x, Polygon) and not x.is_empty]


def analyze_printability(mesh: trimesh.Trimesh, ctx: Optional[ValidationContext] = None, rotation: Optional[np.ndarray] = None, label: str = "as modelled",
                         max_layers: int = MAX_LAYERS, slender_ratio: float = 8.0, check_thin: bool = True) -> PrintabilityResult:
    ctx = ctx or ValidationContext()
    m, T = orient_mesh(mesh, rotation)
    res = PrintabilityResult(orientation=label, transform=np.round(T, 6).tolist(), extents=tuple(float(x) for x in m.extents), part_volume=float(abs(m.volume)))
    res.build_ok, res.build_notes = ctx.build_volume.fits(res.extents)  # type: ignore[arg-type]
    if len(m.faces) == 0 or not m.is_watertight:
        res.limitations.append("mesh empty or not watertight: layer analysis skipped")
        return res
    h0 = min(ctx.initial_layer_height_mm, max(ctx.layer_height, 0.05))
    h = ctx.layer_height
    H = res.extents[2]
    n = max(1, int(np.ceil((H - h0) / h)) + 1)
    if n > max_layers:
        h = (H - h0) / (max_layers - 1)
        n = max_layers
        res.limitations.append(f"{int(np.ceil((H - h0) / ctx.layer_height)) + 1} layers requested; analysed at coarser {h:.3f} mm steps (max {max_layers} layers)")
    heights = np.array([h0 / 2] + [min(h0 + (k - 0.5) * h, H - 1e-4) for k in range(1, n)])
    res.n_layers, res.layer_height = n, h
    layers = _layer_polys(m, heights)
    lw = ctx.line_width
    ang = np.radians(ctx.rules["overhang_deg"])
    reach = max(h * np.tan(ang), 0.05)       # how far a layer may extend beyond the one below
    bridge_max = ctx.rules["bridge_max_mm"]
    thin_w = ctx.rules["min_feature_mm"]
    gap_w = lw
    min_piece = max(lw * lw, 0.3)

    if layers[0] is not None:
        res.first_layer_area = float(layers[0].area)
        res.first_layer_ratio = res.first_layer_area / max(res.extents[0] * res.extents[1], 1e-9)

    needs: list = [None] * n
    for k in range(1, n):
        cur, prv = layers[k], layers[k - 1]
        if cur is None:
            continue
        z = float(heights[k])
        S = Polygon() if prv is None else prv.buffer(reach)
        U = cur.difference(S)
        for u in _parts(U):
            if u.area < min_piece or u.buffer(-lw / 4).is_empty:
                continue
            contact = u.boundary.intersection(S.buffer(1e-3)) if not S.is_empty else None
            parts = []
            if contact is not None and not contact.is_empty:
                cg = list(contact.geoms) if hasattr(contact, "geoms") else [contact]
                parts = [p for p in cg if p.length > lw]
            c = u.centroid
            rect = u.minimum_rotated_rectangle
            xs, ys = rect.exterior.coords.xy
            e = sorted([float(np.hypot(xs[i + 1] - xs[i], ys[i + 1] - ys[i])) for i in range(2)])
            if not parts:
                res.risks.append(Risk("island", z, (c.x, c.y), u.area, {"width_mm": round(e[0], 2), "length_mm": round(e[1], 2), "layer": k}, u))
                res.island_area += u.area
            elif len(parts) >= 2 and e[0] > 2 * lw:
                gaps = [parts[i].distance(parts[j]) for i in range(len(parts)) for j in range(i + 1, len(parts))]
                span = max(gaps) if gaps and max(gaps) > e[0] * 0.5 else e[0]      # distance between the anchored edges, else the short side
                res.risks.append(Risk("bridge", z, (c.x, c.y), u.area, {"span_mm": round(span, 2), "length_mm": round(e[1], 2), "exceeds_material_limit": bool(span > bridge_max), "layer": k}, u))
                res.bridge_area += u.area
                res.bridge_max_span = max(res.bridge_max_span, span)
            else:
                res.risks.append(Risk("overhang", z, (c.x, c.y), u.area, {"layer": k}, u))
                res.overhang_area += u.area
            needs[k] = u if needs[k] is None else needs[k].union(u)
    # support projection: S_{k-1} = (needs_k  U  S_k) - part_{k-1}   (vertical columns down to the bed)
    vol = 0.0
    S_k = None
    for k in range(n - 1, 0, -1):
        region = needs[k] if S_k is None else (S_k if needs[k] is None else S_k.union(needs[k]))
        if region is None or region.is_empty:
            S_k = None
            continue
        below = layers[k - 1]
        S_k = region.difference(below) if below is not None else region
        if S_k.is_empty:
            S_k = None
        else:
            vol += float(S_k.area) * h
    res.support_volume_est = vol
    res.support_ratio = vol / max(res.part_volume, 1e-9)

    # ---- in-plane thin features / narrow gaps / slender columns ----
    if check_thin:
        step = max(1, n // 120)
        seen_thin: list = []
        seen_gap: list = []
        for k in range(0, n, step):
            g = layers[k]
            if g is None:
                continue
            z = float(heights[k])
            opened = g.buffer(-thin_w / 2).buffer(thin_w / 2)
            thin = g.difference(opened.buffer(0.01))
            for t in _parts(thin):
                if t.area > min_piece and t.buffer(-0.02).area > 0 and t.length * (thin_w / 2) > t.area * 0.5 - 1:
                    seen_thin.append((k, z, t))
            closed = g.buffer(gap_w / 2).buffer(-gap_w / 2)
            gap = closed.difference(g.buffer(0.01))
            for t in _parts(gap):
                if t.area > min_piece:
                    seen_gap.append((k, z, t))
        for tag, lst in (("thin_feature", seen_thin), ("narrow_gap", seen_gap)):
            for k, z, t in _merge_vertical(lst):
                c = t.centroid
                res.risks.append(Risk(tag, z, (c.x, c.y), t.area, {"layer": k, "limit_mm": thin_w if tag == "thin_feature" else gap_w}, t))
    # slender columns
    res.risks += _slender(layers, heights, h, slender_ratio, lw)
    # small first-layer contact
    if layers[0] is not None and (res.first_layer_area < 25.0 or res.first_layer_ratio < 0.05):
        c = layers[0].centroid
        res.risks.append(Risk("small_contact", float(heights[0]), (c.x, c.y), res.first_layer_area, {"ratio_of_plan_bbox": round(res.first_layer_ratio, 4)}, layers[0]))
    res.risk_rating = _rating(res)
    res.limitations += [
        "layer-outline comparison is a prediction: the slicer's support, bridge and overhang algorithms (incl. tree support) are not reproduced",
        f"unsupported test: a layer may overhang the layer below by up to {reach:.2f} mm ({ctx.rules['overhang_deg']:.0f} deg rule, ASSUMED); support volume = vertical projection (upper bound for linear support)",
        "bridges are classified by outline contact on >= 2 sides; span is the largest distance between the anchored outline edges (short side of the minimum rotated rectangle when the anchors are adjacent)",
    ]
    res._need_geoms = [(float(heights[k]), needs[k]) for k in range(n) if needs[k] is not None]
    return res


def _merge_vertical(items: list) -> list:
    """Keep one representative per vertically stacked group of similar features (same XY footprint on consecutive sampled layers)."""
    out: list = []
    last: list = []
    for k, z, g in items:
        dup = False
        for lk, lg in last:
            if abs(k - lk) <= 6 and lg.centroid.distance(g.centroid) < 1.0:
                dup = True
                break
        if not dup:
            out.append((k, z, g))
        last = [(k, g)] + [(a, b) for a, b in last if k - a <= 6][:10]
    return out


def _slender(layers, heights, h, ratio, lw) -> list[Risk]:
    risks: list[Risk] = []
    cols: dict[int, dict] = {}
    prev: list[tuple[Polygon, int]] = []
    nid = 0
    for k, g in enumerate(layers):
        cur = _parts(g)
        new_prev = []
        for p in cur:
            match = [cid for q, cid in prev if q.intersects(p)]
            if len(match) == 1 and sum(1 for pp in cur if pp.intersects(next(q for q, c in prev if c == match[0]))) == 1:
                cid = match[0]
            else:
                cid = nid
                nid += 1
                cols[cid] = {"k0": k, "w": [], "pts": p.centroid}
            rect = p.minimum_rotated_rectangle
            xs, ys = rect.exterior.coords.xy
            w = min(float(np.hypot(xs[i + 1] - xs[i], ys[i + 1] - ys[i])) for i in range(2))
            cols[cid]["w"].append(w)
            cols[cid]["k1"] = k
            cols[cid]["last"] = p
            new_prev.append((p, cid))
        prev = new_prev
    for cid, c in cols.items():
        hgt = (c["k1"] - c["k0"] + 1) * h
        w = float(np.median(c["w"])) if c["w"] else 0
        if w > 0 and hgt / w >= ratio and hgt >= 15 and w < 8:
            p = c["last"]
            ct = p.centroid
            risks.append(Risk("slender", float(heights[min(c["k1"], len(heights) - 1)]), (ct.x, ct.y), p.area, {"height_mm": round(hgt, 1), "width_mm": round(w, 2), "aspect": round(hgt / w, 1)}, p))
    return risks


def _rating(r: PrintabilityResult) -> str:
    if r.island_area > 0 or r.support_ratio > 0.3:
        return "HIGH"
    if r.support_ratio > 0.05 or r.overhang_area > 20 or r.bridge_max_span > 0:
        return "MEDIUM"
    if r.risks and any(k.kind in ("overhang", "bridge") for k in r.risks):
        return "LOW"
    return "NONE"


# --------------------------------------------------------------------------------------------- findings
def printability_findings(res: PrintabilityResult, ctx: ValidationContext, part_id: str = "", prefix: str = "") -> list[Finding]:
    F: list[Finding] = []
    p = prefix
    E = res.extents
    bv = ctx.build_volume
    ev_bv = {"extents_mm": [round(x, 3) for x in E], "effective_volume": bv.to_dict(), "printer": ctx.printer_name, "nominal_profile": ctx.nominal, "notes": res.build_notes}
    if res.build_ok:
        msg = f"fits the {'NOMINAL (no PrinterProfile given)' if ctx.nominal else 'effective'} print volume {bv.size[0]:g}x{bv.size[1]:g}x{bv.size[2]:g} mm (exclusion zones respected)"
        F.append(Finding(f"{p}print.build_volume", "Printability", PASS if not ctx.nominal else WARNING, msg + ("; nominal envelope is not the slicer volume" if ctx.nominal else ""),
                         Method.EXACT, part_id, expected_value=list(bv.size), actual_value=[round(x, 2) for x in E], unit="mm", evidence=ev_bv))
    else:
        F.append(Finding(f"{p}print.build_volume", "Printability", FAIL, "; ".join(res.build_notes), Method.EXACT, part_id, expected_value=list(bv.size),
                         actual_value=[round(x, 2) for x in E], unit="mm", evidence=ev_bv, suggested_fix="reduce size, change orientation or split the part"))
    if res.n_layers == 0:
        F.append(Finding(f"{p}print.layers", "Printability", SKIPPED, "layer analysis skipped (mesh empty or not watertight)", Method.HEURISTIC, part_id))
        return F
    support_off = ctx.support_enabled_in_profile is False
    # first layer
    if res.first_layer_area < 25.0 or res.first_layer_ratio < 0.05:
        F.append(Finding(f"{p}print.first_layer", "Printability", WARNING, f"small first-layer footprint {res.first_layer_area:.1f} mm^2 ({res.first_layer_ratio * 100:.1f}% of plan bounding box): poor bed adhesion risk",
                         Method.MEASURED, part_id, actual_value=round(res.first_layer_area, 2), expected_value=">= 25 mm^2 and >= 5% of plan box", unit="mm^2",
                         evidence={"orientation": res.orientation}, suggested_fix="rotate the part to a larger flat face or add a brim / mouse ears"))
    else:
        F.append(Finding(f"{p}print.first_layer", "Printability", PASS, f"first-layer footprint {res.first_layer_area:.1f} mm^2 ({res.first_layer_ratio * 100:.0f}% of plan box)", Method.MEASURED, part_id,
                         actual_value=round(res.first_layer_area, 2), unit="mm^2", evidence={"orientation": res.orientation}))
    byk: dict[str, list[Risk]] = {}
    for r in res.risks:
        byk.setdefault(r.kind, []).append(r)
    isl = byk.get("island", [])
    if isl:
        for r in isl[:15]:
            F.append(Finding(f"{p}print.unsupported_island", "Printability", FAIL if support_off else WARNING,
                             f"unsupported island starts at z={r.z:.2f} mm near {tuple(round(c, 1) for c in r.centroid)}, {r.area_mm2:.1f} mm^2: no material below it in the layer outline"
                             + ("; supports are DISABLED in the process profile" if support_off else ""),
                             Method.HEURISTIC, part_id, location={"z_mm": round(r.z, 3), "xy_mm": [round(c, 2) for c in r.centroid]}, actual_value=round(r.area_mm2, 2), unit="mm^2",
                             evidence={**r.detail, "support_enabled_in_profile": ctx.support_enabled_in_profile, "basis": "layer outline comparison"},
                             suggested_fix="enable supports, change orientation or add a bridge/pillar below the feature"))
    else:
        F.append(Finding(f"{p}print.unsupported_island", "Printability", PASS, "no unsupported island found in layer outlines", Method.HEURISTIC, part_id, evidence={"layers": res.n_layers}))
    br = byk.get("bridge", [])
    for r in sorted(br, key=lambda r: -r.detail["span_mm"])[:10]:
        over = r.detail["exceeds_material_limit"]
        F.append(Finding(f"{p}print.bridge", "Printability", WARNING if over else REVIEW,
                         f"bridge span {r.detail['span_mm']:.1f} mm at z={r.z:.2f} mm {'exceeds' if over else 'within'} the {ctx.rules['bridge_max_mm']:.0f} mm rule ({ctx.rules.get('bridge_max_mm').status.value})",
                         Method.HEURISTIC, part_id, location={"z_mm": round(r.z, 3), "xy_mm": [round(c, 2) for c in r.centroid]}, expected_value=f"<= {ctx.rules['bridge_max_mm']:.0f}",
                         actual_value=r.detail["span_mm"], unit="mm", evidence={**r.detail, "rule": ctx.rules.get("bridge_max_mm").to_dict(), "basis": "outline anchored on >=2 sides"},
                         suggested_fix="shorten the span, add a support rib, or enable support; verify in the slicer preview"))
    ov = byk.get("overhang", [])
    if ov:
        F.append(Finding(f"{p}print.overhang", "Printability", WARNING, f"{len(ov)} overhang region(s), {res.overhang_area:.1f} mm^2 projected, beyond the {ctx.rules['overhang_deg']:.0f} deg rule; supports may be required",
                         Method.HEURISTIC, part_id, location={"z_mm": round(ov[0].z, 3), "xy_mm": [round(c, 2) for c in ov[0].centroid]}, actual_value=round(res.overhang_area, 2), unit="mm^2",
                         evidence={"regions": [r.to_dict() for r in ov[:10]], "rule": ctx.rules.get("overhang_deg").to_dict()}, suggested_fix="reorient, add chamfers (<=45 deg), or accept supports"))
    else:
        F.append(Finding(f"{p}print.overhang", "Printability", PASS, f"no overhang beyond the {ctx.rules['overhang_deg']:.0f} deg rule in this orientation (layer outlines)", Method.HEURISTIC, part_id, evidence={"layers": res.n_layers}))
    # support need
    if res.risk_rating == "NONE":
        F.append(Finding(f"{p}print.support_risk", "Printability", PASS, "support risk NONE by layer-outline prediction (the slicer may still add support)", Method.HEURISTIC, part_id, evidence={"rating": "NONE"}))
    else:
        F.append(Finding(f"{p}print.support_risk", "Printability", REVIEW if res.risk_rating in ("LOW", "MEDIUM") else WARNING,
                         f"support risk {res.risk_rating}: estimated support volume {res.support_volume_est:.0f} mm^3 ({res.support_ratio * 100:.1f}% of part volume, vertical-projection upper bound)",
                         Method.HEURISTIC, part_id, actual_value=round(res.support_volume_est, 1), unit="mm^3", evidence={"rating": res.risk_rating, "ratio": round(res.support_ratio, 4), "counts": res.counts()},
                         suggested_fix="compare orientations (optimize_orientation) and confirm with a real offline slice"))
    for kind, rid, lim_name, fix in (("thin_feature", "print.thin_feature", "min_feature_mm", "thicken the feature to >= two line widths"),
                                     ("narrow_gap", "print.narrow_gap", "line_width_mm", "widen the gap or fill it")):
        lst = byk.get(kind, [])
        if lst:
            r = lst[0]
            F.append(Finding(f"{p}{rid}", "Printability", WARNING, f"{len(lst)} {kind.replace('_', ' ')} region(s) in layer outlines (first at z={r.z:.2f} mm, {tuple(round(c, 1) for c in r.centroid)}); limit {ctx.rules[lim_name]:.2f} mm",
                             Method.HEURISTIC, part_id, location={"z_mm": round(r.z, 3), "xy_mm": [round(c, 2) for c in r.centroid]}, expected_value=f">= {ctx.rules[lim_name]:.2f}", unit="mm",
                             evidence={"regions": [x.to_dict() for x in lst[:10]], "rule": ctx.rules.get(lim_name).to_dict(), "basis": "morphological opening/closing of layer outlines at sampled layers"}, suggested_fix=fix))
        else:
            F.append(Finding(f"{p}{rid}", "Printability", PASS, f"no {kind.replace('_', ' ')} detected in sampled layer outlines (sampled, not exhaustive)", Method.HEURISTIC, part_id, evidence={"limit_mm": ctx.rules[lim_name]}))
    sl = byk.get("slender", [])
    if sl:
        F.append(Finding(f"{p}print.slender", "Printability", WARNING, f"{len(sl)} tall slender column(s): up to {max(r.detail['aspect'] for r in sl):.0f}:1 aspect; wobble/breakage risk during printing",
                         Method.HEURISTIC, part_id, location={"z_mm": round(sl[0].z, 3), "xy_mm": [round(c, 2) for c in sl[0].centroid]}, evidence={"columns": [r.to_dict() for r in sl[:10]]},
                         suggested_fix="print the column lying down, thicken it, or add support ribs"))
    else:
        F.append(Finding(f"{p}print.slender", "Printability", PASS, "no tall slender column detected", Method.HEURISTIC, part_id))
    F.append(Finding(f"{p}print.real_print_quality", "Printability", REVIEW, "predicted from CAD geometry only; actual support, bridging, adhesion and quality require slicer preview or a physical test print",
                     Method.MANUAL, part_id, evidence={"limitations": res.limitations}))
    return F


# --------------------------------------------------------------------------------------------- multi-body distance
def body_gap_findings(mesh: trimesh.Trimesh, ctx: ValidationContext, part_id: str = "", min_gap: float = 1.0, n_pts: int = 4000) -> list[Finding]:
    from scipy.spatial import cKDTree
    try:
        bodies = mesh.split(only_watertight=False)
    except Exception:
        return []
    if len(bodies) < 2:
        return []
    pts = [trimesh.sample.sample_surface(b, n_pts, seed=1)[0] if len(b.faces) else b.vertices for b in bodies]
    worst, pair = np.inf, (0, 1)
    for i in range(len(bodies)):
        ti = cKDTree(pts[i])
        for j in range(i + 1, len(bodies)):
            d = float(ti.query(pts[j])[0].min())
            if d < worst:
                worst, pair = d, (i, j)
    st = WARNING if worst < min_gap else PASS
    return [Finding("print.body_gap", "Printability", st, f"{len(bodies)} separate bodies on the plate; smallest sampled gap {worst:.2f} mm (min {min_gap} mm recommended)", Method.MEASURED, part_id,
                    expected_value=f">= {min_gap}", actual_value=round(worst, 3), unit="mm", confidence=0.7,
                    evidence={"pair": list(pair), "method": f"nearest of {n_pts} surface samples per body (over-estimates true min distance)"})]


# --------------------------------------------------------------------------------------------- preview
def risk_face_colors(mesh_oriented: trimesh.Trimesh, res: PrintabilityResult, ctx: ValidationContext) -> tuple[np.ndarray, dict[str, int]]:
    """Per-face colours: grey normal, orange overhang, red island, purple bridge, blue thin features (faces facing down near risk polygons)."""
    cols = np.full((len(mesh_oriented.faces), 3), 0.75)
    cnt = {"overhang": 0, "bridge": 0, "island": 0}
    geoms = [r for r in res.risks if r.kind in ("overhang", "bridge", "island") and r.geom is not None]
    if not geoms:
        return cols, cnt
    tree = STRtree([r.geom.buffer(0.3) for r in geoms])
    C = mesh_oriented.triangles_center
    N = mesh_oriented.face_normals
    down = np.where(N[:, 2] < -0.1)[0]
    palette = {"overhang": (0.95, 0.55, 0.1), "bridge": (0.6, 0.2, 0.8), "island": (0.9, 0.1, 0.1)}
    prio = {"overhang": 1, "bridge": 2, "island": 3}
    best = {}
    for fi in down:
        pt = shapely.Point(C[fi, 0], C[fi, 1])
        for gi in tree.query(pt):
            r = geoms[gi]
            if abs(C[fi, 2] - r.z) < 1.5 * res.layer_height + 0.3 and r.geom.buffer(0.3).contains(pt):
                if prio[r.kind] > prio.get(best.get(fi, ""), 0):
                    best[fi] = r.kind
    for fi, k in best.items():
        cols[fi] = palette[k]
        cnt[k] += 1
    return cols, cnt


def render_risk_png(mesh: trimesh.Trimesh, res: PrintabilityResult, ctx: ValidationContext, path, rotation: Optional[np.ndarray] = None, title: str = "printability risk"):
    from ..utils.preview import render_png
    m, _ = orient_mesh(mesh, rotation)
    cols, cnt = risk_face_colors(m, res, ctx)
    # elevation from below shows underside risks; a second view from above gives context
    p1 = render_png([(m, cols, 1.0)], str(path), -35, -55, f"{title} - underside view (orange=overhang, purple=bridge, red=island) {cnt}", 700)
    return p1
