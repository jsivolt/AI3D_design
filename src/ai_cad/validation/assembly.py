"""Advanced assembly and clearance analysis (Phase C3).

Builds on `ai_cad.assembly.Assembly` (assembly coordinates only - print poses are never used here).

Pair states:
  CLEARANCE     positive gap
  TOUCHING      zero-volume contact (gap <= touch tolerance); normal for mated faces and NOT interference
  INTERFERENCE  overlapping volume above tolerance (unless declared as a designed interference fit)
  UNKNOWN       the boolean / distance computation failed; needs review

Linear assembly paths are checked at discrete positions (sampled, see `PathResult.accuracy`) plus a conservative swept-bounding-box test.
Tolerance intervals use the ASSUMED XY deviation from the material rule set unless a measured profile provides one.
"""
from __future__ import annotations

from dataclasses import dataclass, field
from typing import Any, Optional, Sequence

import cadquery as cq
import numpy as np

from ..assembly import Assembly
from ..core.geometry import Geometry
from ..errors import AssemblyError
from .context import ValidationContext
from .findings import Finding as _Finding, Method
from .result import FAIL, PASS, REVIEW, SKIPPED, WARNING

def Finding(rule_id, category, status, message, method=Method.EXACT, part_id="", **kw) -> _Finding:  # noqa: N802
    return _Finding(rule_id, category, status, message, method, part_id=part_id, **kw)


CLEARANCE, TOUCHING, INTERFERENCE, UNKNOWN = "CLEARANCE", "TOUCHING", "INTERFERENCE", "UNKNOWN"
VOL_TOL = 1e-3     # mm^3
TOUCH_TOL = 1e-3   # mm


@dataclass
class PairRule:
    """Intent for one instance pair. Without a rule, interference is a FAIL and touching is accepted."""

    a: str
    b: str
    required_clearance_mm: Optional[float] = None          # minimum gap that must exist (pair must not touch)
    allow_touch: bool = True
    contact_region: Optional[tuple[Sequence[float], Sequence[float]]] = None  # world-space box (lo, hi): the only place contact is legal
    interference_fit_max_mm3: float = 0.0                  # designed press-fit overlap allowed (0 = none)
    note: str = ""

    def key(self) -> frozenset:
        return frozenset((self.a, self.b))


@dataclass
class PairResult:
    a: str
    b: str
    state: str
    volume_mm3: float = 0.0
    distance_mm: Optional[float] = None
    contact_area_mm2: float = 0.0
    regions: list[dict[str, Any]] = field(default_factory=list)
    contact_points: list[list[float]] = field(default_factory=list)
    closest: Optional[dict[str, list[float]]] = None
    error: str = ""

    def to_dict(self) -> dict[str, Any]:
        return self.__dict__.copy()


def _bbox_overlap(ga: Geometry, gb: Geometry, pad: float = 0.0) -> bool:
    la, ha = ga.bbox()
    lb, hb = gb.bbox()
    return all(ha[i] >= lb[i] - pad and hb[i] >= la[i] - pad for i in range(3))


def closest_points(sa: cq.Shape, sb: cq.Shape):
    from OCP.BRepExtrema import BRepExtrema_DistShapeShape
    d = BRepExtrema_DistShapeShape(sa.wrapped, sb.wrapped)
    d.Perform()
    if not d.IsDone() or d.NbSolution() < 1:
        return None
    p1, p2 = d.PointOnShape1(1), d.PointOnShape2(1)
    return float(d.Value()), [p1.X(), p1.Y(), p1.Z()], [p2.X(), p2.Y(), p2.Z()]


def interference_regions(ga: Geometry, gb: Geometry) -> list[dict[str, Any]]:
    """Each connected overlap solid = one local interference region (volume, bbox, centroid)."""
    r = ga.native.intersect(gb.native)
    out = []
    for v in r.vals():
        for s in v.Solids():
            if s.Volume() < VOL_TOL:
                continue
            bb = s.BoundingBox()
            c = s.Center()
            out.append({"volume_mm3": round(float(s.Volume()), 5), "centroid": [round(c.x, 3), round(c.y, 3), round(c.z, 3)],
                        "bbox_min": [round(bb.xmin, 3), round(bb.ymin, 3), round(bb.zmin, 3)], "bbox_max": [round(bb.xmax, 3), round(bb.ymax, 3), round(bb.zmax, 3)],
                        "size": [round(bb.xlen, 3), round(bb.ylen, 3), round(bb.zlen, 3)]})
    return out


def contact_faces(ga: Geometry, gb: Geometry, tol: float = 5e-3, max_faces: int = 400) -> tuple[float, list[list[float]]]:
    """Area (mm^2) of A's faces lying within `tol` of B, and sample points of those faces. Bounded to `max_faces` faces."""
    area, pts = 0.0, []
    faces = ga.shape.Faces()
    if len(faces) > max_faces:
        return float("nan"), []
    bb = gb.shape
    for f in faces:
        try:
            if f.distance(bb) <= tol:
                # only faces that actually lie *on* B (planar faces touching, not edge-grazing): require face centre within 2*tol
                c = f.Center() if f.geomType() == "PLANE" else f.positionAt(0.5, 0.5)
                if bb.distance(cq.Vertex.makeVertex(c.x, c.y, c.z)) <= 2 * tol or f.geomType() != "PLANE":
                    area += f.Area()
                    pts.append([round(c.x, 3), round(c.y, 3), round(c.z, 3)])
        except Exception:
            continue
    return area, pts


def analyze_pair(asm: Assembly, a: str, b: str, rule: Optional[PairRule] = None) -> PairResult:
    ga, gb = asm.world_geometry(a), asm.world_geometry(b)
    res = PairResult(a, b, UNKNOWN)
    try:
        cp = closest_points(ga.shape, gb.shape)
        if cp is None:
            res.error = "distance computation failed"
            return res
        d, p1, p2 = cp
        res.distance_mm = d
        res.closest = {"on_a": [round(x, 3) for x in p1], "on_b": [round(x, 3) for x in p2]}
        vol = 0.0
        if d <= TOUCH_TOL and _bbox_overlap(ga, gb):
            regs = interference_regions(ga, gb)
            vol = sum(r["volume_mm3"] for r in regs)
            res.regions = regs
        res.volume_mm3 = vol
        if vol > VOL_TOL:
            res.state = INTERFERENCE
        elif d <= TOUCH_TOL:
            res.state = TOUCHING
            res.contact_area_mm2, res.contact_points = contact_faces(ga, gb)
        else:
            res.state = CLEARANCE
    except Exception as exc:
        res.error = f"{type(exc).__name__}: {exc}"
        res.state = UNKNOWN
    return res


def _pair_finding(r: PairResult, rule: Optional[PairRule]) -> Finding:
    rid = f"asm.pair.{r.a}.{r.b}"
    pid = f"{r.a}|{r.b}"
    ev = {"state": r.state, "volume_mm3": r.volume_mm3, "distance_mm": r.distance_mm, "contact_area_mm2": r.contact_area_mm2, "closest": r.closest, "rule": rule.__dict__ if rule else None}
    if r.state == UNKNOWN:
        return Finding(rid, "Assembly", REVIEW, f"{r.a} / {r.b}: pair state UNKNOWN ({r.error})", Method.EXACT, pid, evidence=ev, confidence=0.0)
    if r.state == INTERFERENCE:
        allowed = rule.interference_fit_max_mm3 if rule else 0.0
        if allowed and r.volume_mm3 <= allowed:
            return Finding(rid, "Assembly", WARNING, f"{r.a} / {r.b}: designed interference fit, overlap {r.volume_mm3:.4f} mm^3 <= declared {allowed} mm^3 (review fit with real prints)",
                           Method.EXACT, pid, location={"regions": r.regions[:5]}, actual_value=r.volume_mm3, expected_value=f"<= {allowed}", unit="mm^3", evidence=ev)
        return Finding(rid, "Assembly", FAIL, f"{r.a} / {r.b}: INTERFERENCE, overlap {r.volume_mm3:.4f} mm^3 in {len(r.regions)} region(s)", Method.EXACT, pid,
                       location={"regions": r.regions[:5]}, actual_value=round(r.volume_mm3, 5), expected_value=0, unit="mm^3", evidence=ev,
                       suggested_fix="increase clearance, move/resize the colliding features, or declare a designed interference fit")
    if r.state == TOUCHING:
        if rule and rule.required_clearance_mm:
            return Finding(rid, "Assembly", FAIL, f"{r.a} / {r.b}: parts touch but {rule.required_clearance_mm} mm clearance is required", Method.EXACT, pid, actual_value=0.0,
                           expected_value=f">= {rule.required_clearance_mm}", unit="mm", evidence=ev, suggested_fix="increase assembly clearance")
        bad = None
        if rule and rule.contact_region and r.contact_points:
            lo, hi = np.asarray(rule.contact_region[0], float), np.asarray(rule.contact_region[1], float)
            out = [p for p in r.contact_points if not (np.all(np.asarray(p) >= lo - 1e-6) and np.all(np.asarray(p) <= hi + 1e-6))]
            bad = out or None
        if (rule and not rule.allow_touch) or bad:
            return Finding(rid, "Assembly", WARNING, f"{r.a} / {r.b}: contact outside the permitted contact region" if bad else f"{r.a} / {r.b}: touching but contact is not permitted",
                           Method.EXACT, pid, location={"contact_points_outside": bad[:5]} if bad else None, evidence=ev)
        return Finding(rid, "Assembly", PASS, f"{r.a} / {r.b}: TOUCHING (zero-volume contact, ~{r.contact_area_mm2:.1f} mm^2 contact face area) - normal mating contact, not interference",
                       Method.EXACT, pid, actual_value=0.0, unit="mm", evidence=ev)
    need = rule.required_clearance_mm if rule else None
    if need is not None and r.distance_mm < need - 1e-6:
        return Finding(rid, "Assembly", FAIL, f"{r.a} / {r.b}: clearance {r.distance_mm:.3f} mm < required {need} mm", Method.EXACT, pid, location={"closest": r.closest},
                       actual_value=round(r.distance_mm, 4), expected_value=f">= {need}", unit="mm", evidence=ev, suggested_fix=f"increase the gap by {need - r.distance_mm:.2f} mm")
    return Finding(rid, "Assembly", PASS, f"{r.a} / {r.b}: CLEARANCE {r.distance_mm:.3f} mm" + (f" (required >= {need})" if need is not None else ""), Method.EXACT, pid,
                   actual_value=round(r.distance_mm, 4), expected_value=f">= {need}" if need is not None else None, unit="mm", evidence=ev)


def analyze_assembly(asm: Assembly, rules: Sequence[PairRule] = (), ctx: Optional[ValidationContext] = None) -> tuple[list[PairResult], list[Finding]]:
    """All instance pairs (bbox-prefiltered): state, volume, distance, contact and findings. Pairs far apart are reported as CLEARANCE once."""
    rmap = {r.key(): r for r in rules}
    names = list(asm.instances)
    results, findings = [], []
    for i in range(len(names)):
        for j in range(i + 1, len(names)):
            rule = rmap.get(frozenset((names[i], names[j])))
            r = analyze_pair(asm, names[i], names[j], rule)
            results.append(r)
            findings.append(_pair_finding(r, rule))
    for k in rmap:
        if not all(n in asm.instances for n in k):
            raise AssemblyError(f"rule references unknown instance(s): {sorted(k)}")
    return results, findings


# ----------------------------------------------------------------------------------------- cylinder fits
@dataclass
class Cyl:
    p0: np.ndarray
    axis: np.ndarray
    radius: float
    convex: bool
    t0: float
    t1: float


def cylinders(g: Geometry) -> list[Cyl]:
    out = []
    for f in g.shape.Faces():
        if f.geomType() != "CYLINDER":
            continue
        ad = f._geomAdaptor().Cylinder()
        loc, ax = ad.Location(), ad.Axis().Direction()
        p0 = np.array([loc.X(), loc.Y(), loc.Z()])
        a = np.array([ax.X(), ax.Y(), ax.Z()])
        c = f.positionAt(0.5, 0.5)
        n = f.normalAt(c)
        rad = np.array([c.x, c.y, c.z]) - p0
        rad -= a * rad.dot(a)
        bb = f.BoundingBox()
        corners = np.array([[x, y, z] for x in (bb.xmin, bb.xmax) for y in (bb.ymin, bb.ymax) for z in (bb.zmin, bb.zmax)])
        t = (corners - p0) @ a
        out.append(Cyl(p0, a, float(ad.Radius()), float(np.array([n.x, n.y, n.z]).dot(rad)) > 0, float(t.min()), float(t.max())))
    return out


@dataclass
class FitResult:
    found: bool
    shaft_radius: float = 0.0
    hole_radius: float = 0.0
    radial_clearance: float = 0.0       # concentric: R_hole - R_shaft
    diametral_clearance: float = 0.0
    axis_offset: float = 0.0
    axis_angle_deg: float = 0.0
    min_radial_gap: float = 0.0         # with the measured axis offset: R_hole - R_shaft - offset
    engagement_mm: float = 0.0          # axial overlap of the two cylinder faces
    axial_clearance: Optional[float] = None
    note: str = ""

    def to_dict(self) -> dict[str, Any]:
        return self.__dict__.copy()


def fit_analysis(shaft: Geometry, hole: Geometry, max_axis_offset: float = 2.0, min_engage: float = 0.0) -> FitResult:
    """Best coaxial convex-cylinder (shaft) / concave-cylinder (hole) pair. Also reports axial clearance (shaft tip to nearest hole-body material beyond the engaged length)."""
    sc = [c for c in cylinders(shaft) if c.convex]
    hc = [c for c in cylinders(hole) if not c.convex]
    best = None
    for s in sc:
        for h in hc:
            if h.radius < s.radius - 1e-9 or abs(abs(s.axis.dot(h.axis)) - 1) > 1e-4:
                continue
            off = h.p0 - s.p0
            off = off - s.axis * off.dot(s.axis)
            o = float(np.linalg.norm(off))
            if o > max_axis_offset:
                continue
            lo, hi = max(s.t0, h.t0 + (s.p0 - h.p0).dot(s.axis) * 0), min(s.t1, h.t1)
            # both t-ranges are measured along their own axis through their own p0: convert hole range to shaft p0 frame
            shift = float((h.p0 - s.p0).dot(s.axis))
            h0, h1 = (h.t0 + shift, h.t1 + shift) if s.axis.dot(h.axis) > 0 else (shift - h.t1, shift - h.t0)
            eng = max(0.0, min(s.t1, h1) - max(s.t0, h0))
            key = (o, h.radius - s.radius)
            if best is None or key < best[0]:
                best = (key, s, h, o, eng, float(np.degrees(np.arccos(min(1.0, abs(s.axis.dot(h.axis)))))))
    if best is None:
        return FitResult(False, note="no coaxial shaft/hole cylinder pair within the offset limit")
    _, s, h, o, eng, ang = best
    fr = FitResult(True, s.radius, h.radius, h.radius - s.radius, 2 * (h.radius - s.radius), o, ang, h.radius - s.radius - o, eng)
    # axial clearance: distance between the shaft's tip face (plane face normal along axis, farthest) and the hole body
    try:
        tips = [f for f in shaft.shape.Faces() if f.geomType() == "PLANE" and abs(abs(np.array(f.normalAt().toTuple()).dot(s.axis)) - 1) < 1e-6]
        if tips:
            def tpos(f):
                c = f.Center()
                return float((np.array([c.x, c.y, c.z]) - s.p0).dot(s.axis))
            for sign in (1, -1):
                cand = [f for f in tips if np.array(f.normalAt().toTuple()).dot(s.axis) * sign > 0]
                if cand:
                    tip = max(cand, key=lambda f: sign * tpos(f))
                    d = float(tip.distance(hole.shape))
                    fr.axial_clearance = d if fr.axial_clearance is None else min(fr.axial_clearance, d)
    except Exception:
        fr.note = "axial clearance not determined"
    return fr


# ----------------------------------------------------------------------------------------- tolerance bands
@dataclass
class ToleranceBand:
    nominal: float
    worst_case: float      # smallest clearance
    best_case: float       # largest clearance
    deviation_a: float
    deviation_b: float
    basis: str

    def to_dict(self) -> dict[str, Any]:
        return self.__dict__.copy()


def tolerance_band(nominal_gap: float, ctx: ValidationContext, dev_a: Optional[float] = None, dev_b: Optional[float] = None, diametral: bool = False) -> ToleranceBand:
    """Nominal / worst-case / best-case clearance given +-deviation of both parts (default: material rule xy_dev_mm, usually ASSUMED).
    For diametral clearances both deviations act on diameters; for single-face gaps each part's face may move by its deviation."""
    rv = ctx.rules.get("xy_dev_mm")
    da = rv.value if dev_a is None else dev_a
    db = rv.value if dev_b is None else dev_b
    tot = da + db
    return ToleranceBand(nominal_gap, nominal_gap - tot, nominal_gap + tot, da, db,
                         f"+-{da:g} / +-{db:g} mm deviation ({rv.status.value}: {rv.source}); {'diametral' if diametral else 'gap'} stack-up is the arithmetic sum (worst case)")


def fit_findings(fit: FitResult, ctx: ValidationContext, part_id: str, rule_id: str = "asm.fit", need_clearance: Optional[float] = None) -> list[Finding]:
    if not fit.found:
        return [Finding(rule_id, "Assembly", REVIEW, f"{part_id}: no coaxial shaft/hole pair found ({fit.note})", Method.EXACT, part_id, confidence=0.0)]
    band = tolerance_band(fit.diametral_clearance, ctx, diametral=True)
    need = ctx.rules["sliding_gap_mm"] if need_clearance is None else need_clearance
    nominal_ok = fit.diametral_clearance >= need - 1e-9
    ev = {"fit": fit.to_dict(), "band": band.to_dict(), "required_diametral_mm": need, "rule": ctx.rules.get("sliding_gap_mm").to_dict()}
    out = []
    if fit.diametral_clearance < 0:
        st, msg = FAIL, f"nominal INTERFERENCE: shaft Ø{2 * fit.shaft_radius:.3f} > hole Ø{2 * fit.hole_radius:.3f}"
    elif not nominal_ok:
        st, msg = FAIL, f"nominal diametral clearance {fit.diametral_clearance:.3f} mm < required {need:.3f} mm"
    elif band.worst_case < 0:
        st, msg = WARNING, f"nominal clearance {fit.diametral_clearance:.3f} mm OK but worst case {band.worst_case:.3f} mm would bind (+-{band.deviation_a + band.deviation_b:.2f} mm stack-up, {ctx.rules.get('xy_dev_mm').status.value})"
    else:
        st, msg = PASS, f"diametral clearance nominal {band.nominal:.3f} / worst {band.worst_case:.3f} / best {band.best_case:.3f} mm"
    out.append(Finding(rule_id + ".radial", "Assembly", st, f"{part_id}: {msg}", Method.EXACT if st in (FAIL,) or nominal_ok else Method.EXACT, part_id, actual_value=round(fit.diametral_clearance, 4),
                       expected_value=f">= {need:.3f}", unit="mm", evidence=ev, suggested_fix="adjust hole or shaft diameter" if st != PASS else ""))
    if fit.axis_offset > 1e-3 or fit.axis_angle_deg > 0.01:
        out.append(Finding(rule_id + ".alignment", "Assembly", WARNING if fit.min_radial_gap <= 0.05 else PASS, f"{part_id}: axis offset {fit.axis_offset:.3f} mm, angle {fit.axis_angle_deg:.2f} deg; radial gap with offset {fit.min_radial_gap:.3f} mm",
                           Method.EXACT, part_id, actual_value=round(fit.axis_offset, 4), unit="mm", evidence=ev))
    else:
        out.append(Finding(rule_id + ".alignment", "Assembly", PASS, f"{part_id}: shaft and hole are coaxial (offset 0, engagement {fit.engagement_mm:.2f} mm)", Method.EXACT, part_id, actual_value=0.0, unit="mm", evidence=ev))
    if fit.axial_clearance is not None:
        out.append(Finding(rule_id + ".axial", "Assembly", PASS if fit.axial_clearance > 0 else WARNING, f"{part_id}: axial clearance shaft tip to hole body {fit.axial_clearance:.3f} mm", Method.EXACT, part_id,
                           actual_value=round(fit.axial_clearance, 4), unit="mm", evidence=ev))
    return out


# ----------------------------------------------------------------------------------------- linear path
@dataclass
class PathResult:
    moving: str
    direction: list[float]
    distance_mm: float
    step_mm: float
    samples: int
    first_collision_mm: Optional[float]
    collisions: list[dict[str, Any]]
    swept_bbox_collisions: list[dict[str, Any]]
    accuracy: str

    @property
    def blocked(self) -> bool:
        return self.first_collision_mm is not None

    def to_dict(self) -> dict[str, Any]:
        return {**self.__dict__, "blocked": self.blocked}


def check_linear_path(asm: Assembly, moving: str, direction: Sequence[float], distance: float, step: float = 0.5, against: Optional[Sequence[str]] = None,
                      ignore_start_contact: bool = True) -> PathResult:
    """Translate instance `moving` along `direction` in `step` increments and test overlap with the other instances at each sampled position.
    Also computes a conservative swept-bounding-box test (axis-aligned directions only)."""
    if moving not in asm.instances:
        raise AssemblyError(f"unknown instance {moving!r}")
    d = np.asarray(direction, float)
    if np.linalg.norm(d) < 1e-12 or distance <= 0 or step <= 0:
        raise AssemblyError("direction must be non-zero; distance and step must be > 0")
    d /= np.linalg.norm(d)
    others = [n for n in (against or asm.instances) if n != moving]
    g0 = asm.world_geometry(moving)
    og = {n: asm.world_geometry(n) for n in others}
    n_steps = int(np.ceil(distance / step))
    first, cols = None, []
    for k in range(n_steps + 1):
        t = min(k * step, distance)
        gt = g0.translate(*(d * t))
        for n, g in og.items():
            if not _bbox_overlap(gt, g):
                continue
            v = gt.intersection_volume(g)
            if v > VOL_TOL:
                cols.append({"t_mm": round(t, 4), "with": n, "volume_mm3": round(v, 5)})
                if first is None:
                    first = t
        if first is not None and len(cols) > 20:
            break
    sw: list[dict[str, Any]] = []
    axis = int(np.argmax(np.abs(d)))
    if abs(abs(d[axis]) - 1) < 1e-9:
        lo, hi = g0.bbox()
        lo2, hi2 = list(lo), list(hi)
        if d[axis] > 0:
            hi2[axis] += distance
        else:
            lo2[axis] -= distance
        box = cq.Workplane("XY").box(hi2[0] - lo2[0], hi2[1] - lo2[1], hi2[2] - lo2[2], centered=False).translate(tuple(lo2))
        for n, g in og.items():
            v = Geometry(box).intersection_volume(g) if _bbox_overlap(Geometry(box), g) else 0.0
            if v > VOL_TOL:
                sw.append({"with": n, "volume_mm3": round(v, 4)})
    acc = (f"positions sampled every {step} mm over {distance} mm ({n_steps + 1} positions); collisions narrower than the step may be missed; position accuracy = step. "
           "Swept-bounding-box test is conservative (may over-report for non-box shapes) and only available for axis-aligned moves. Rotation during insertion is not modelled.")
    return PathResult(moving, [round(float(x), 6) for x in d], distance, step, n_steps + 1, first, cols[:20], sw, acc)


def path_findings(pr: PathResult, part_id: str = "") -> list[Finding]:
    ev = {"path": pr.to_dict()}
    if pr.blocked:
        st = FAIL
        msg = f"assembly path BLOCKED: {pr.moving} collides after {pr.first_collision_mm:.2f} mm along {pr.direction} (first of {len(pr.collisions)} sampled collisions)"
    elif pr.swept_bbox_collisions:
        st = REVIEW
        msg = f"no collision at the {pr.samples} sampled positions, but the swept bounding box of {pr.moving} overlaps {[c['with'] for c in pr.swept_bbox_collisions]}; verify manually"
    else:
        st = PASS
        msg = f"{pr.moving} moves {pr.distance_mm} mm along {pr.direction} without collision at {pr.samples} sampled positions (step {pr.step_mm} mm)"
    return [Finding(f"asm.path.{pr.moving}", "Assembly", st, msg, Method.MEASURED, part_id or pr.moving, location={"first_collision_mm": pr.first_collision_mm},
                    actual_value=pr.first_collision_mm, unit="mm", evidence=ev, confidence=0.8 if st == PASS else 0.9,
                    suggested_fix="re-route the insertion path, add chamfers, or increase clearance" if st != PASS else "")]


# ----------------------------------------------------------------------------------------- connectors
def connector_opening_check(asm: Assembly, connector: str, direction: Sequence[float], mate_length: float, enclosure_parts: Sequence[str],
                            step: float = 0.5) -> list[Finding]:
    """Plug/cable path check: the connector envelope (the instance, ideally modelled with plug + cable space) must be able to translate `mate_length`
    along `direction` (out of the enclosure) without hitting the enclosure parts, i.e. the opening is aligned and large enough."""
    pr = check_linear_path(asm, connector, direction, mate_length, step, against=list(enclosure_parts))
    f = path_findings(pr, connector)
    f[0].rule_id = f"asm.connector_opening.{connector}"
    f[0].message = f[0].message.replace("assembly path", "connector plug path")
    f.append(Finding(f"asm.connector_real_dimensions.{connector}", "ManualReview", REVIEW, "connector envelope and opening are placeholders unless taken from a verified datasheet or measurement",
                     Method.MANUAL, connector))
    return f
