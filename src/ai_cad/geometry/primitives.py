"""Basic solid primitives. Lengths in mm. By default solids are centred on X/Y and rest on z=0."""
from __future__ import annotations

import math
from typing import Sequence

import cadquery as cq

from ..core.geometry import Geometry
from ..errors import GeometryError, ParameterError

Center = tuple[bool, bool, bool]
_DEFAULT: Center = (True, True, False)


def _pos(v, name: str) -> float:
    if isinstance(v, bool) or not isinstance(v, (int, float)) or v != v or v in (float("inf"),) or v <= 0:
        raise ParameterError(f"{name} must be a positive finite number, got {v!r}")
    return float(v)


def _wrap(wp: cq.Workplane, what: str) -> Geometry:
    try:
        return Geometry(wp)
    except GeometryError as exc:
        raise GeometryError(f"{what}: {exc}") from exc


def box(width: float, length: float, height: float, center: Center = _DEFAULT) -> Geometry:
    return _wrap(cq.Workplane("XY").box(_pos(width, "width"), _pos(length, "length"), _pos(height, "height"), centered=center), "box")


def rounded_box(width: float, length: float, height: float, radius: float, center: Center = _DEFAULT, all_edges: bool = False) -> Geometry:
    """Box with `radius` on the 4 vertical edges (or all 12 edges when `all_edges`)."""
    w, l, h, r = _pos(width, "width"), _pos(length, "length"), _pos(height, "height"), _pos(radius, "radius")
    limit = min(w, l, h) / 2 if all_edges else min(w, l) / 2
    if r >= limit:
        raise ParameterError(f"radius {r} must be smaller than {limit} for this box")
    wp = cq.Workplane("XY").box(w, l, h, centered=center)
    return _wrap(wp.edges().fillet(r) if all_edges else wp.edges("|Z").fillet(r), "rounded_box")


def cylinder(diameter: float, height: float, center: Center = _DEFAULT) -> Geometry:
    return _wrap(cq.Workplane("XY").circle(_pos(diameter, "diameter") / 2).extrude(_pos(height, "height")).translate(_off(0, 0, height, center)), "cylinder")


def _off(w, l, h, center: Center):
    # profile-based solids are built centred on XY at z=0..h; shift for non-default centring
    return (0.0, 0.0, -h / 2 if center[2] else 0.0)


def cone(diameter_bottom: float, diameter_top: float, height: float, center: Center = _DEFAULT) -> Geometry:
    """Cone / frustum; one diameter may be 0 for a sharp tip."""
    d1, d2, h = float(diameter_bottom), float(diameter_top), _pos(height, "height")
    if d1 < 0 or d2 < 0 or (d1 == 0 and d2 == 0):
        raise ParameterError("cone diameters must be >= 0 and not both zero")
    s = cq.Solid.makeCone(d1 / 2, d2 / 2, h, cq.Vector(0, 0, -h / 2 if center[2] else 0), cq.Vector(0, 0, 1))
    return _wrap(cq.Workplane("XY").newObject([s]), "cone")


def tube(outer_diameter: float, inner_diameter: float, height: float, center: Center = _DEFAULT) -> Geometry:
    od, idia, h = _pos(outer_diameter, "outer_diameter"), _pos(inner_diameter, "inner_diameter"), _pos(height, "height")
    if idia >= od:
        raise ParameterError(f"inner_diameter {idia} must be smaller than outer_diameter {od}")
    wp = cq.Workplane("XY").circle(od / 2).circle(idia / 2).extrude(h).translate(_off(0, 0, h, center))
    return _wrap(wp, "tube")


def sphere(diameter: float, center: Center = (True, True, True)) -> Geometry:
    d = _pos(diameter, "diameter")
    s = cq.Solid.makeSphere(d / 2, cq.Vector(0, 0, 0 if center[2] else d / 2), cq.Vector(0, 0, 1), -90, 90, 360)
    return _wrap(cq.Workplane("XY").newObject([s]), "sphere")


def extrusion(profile: str, height: float, taper_deg: float = 0.0, **dims: float) -> Geometry:
    """Extrude a standard 2D profile along +Z.

    profile='rect' (width, length) | 'circle' (diameter) | 'ellipse' (a, b: full axes) | 'slot' (length, width).
    """
    h = _pos(height, "height")
    if not -45 < taper_deg < 45:
        raise ParameterError("taper_deg must be within (-45, 45)")
    need = {"rect": ("width", "length"), "circle": ("diameter",), "ellipse": ("a", "b"), "slot": ("length", "width")}
    if profile not in need:
        raise ParameterError(f"unknown profile {profile!r}; choose from {sorted(need)}")
    missing = [k for k in need[profile] if k not in dims]
    extra = [k for k in dims if k not in need[profile]]
    if missing or extra:
        raise ParameterError(f"profile {profile!r} needs {need[profile]}; missing={missing} unexpected={extra}")
    v = {k: _pos(dims[k], k) for k in need[profile]}
    wp = cq.Workplane("XY")
    if profile == "rect":
        wp = wp.rect(v["width"], v["length"])
    elif profile == "circle":
        wp = wp.circle(v["diameter"] / 2)
    elif profile == "ellipse":
        wp = wp.ellipse(v["a"] / 2, v["b"] / 2)
    else:
        if v["length"] <= v["width"]:
            raise ParameterError("slot length must exceed width")
        wp = wp.slot2D(v["length"], v["width"])
    try:
        return _wrap(wp.extrude(h, taper=taper_deg or None), "extrusion")
    except Exception as exc:
        raise GeometryError(f"extrusion failed (taper too large for profile?): {exc}") from exc


def _poly_pts(points: Sequence[Sequence[float]]) -> list[tuple[float, float]]:
    pts = []
    for p in points:
        try:
            x, y = float(p[0]), float(p[1])
        except Exception as exc:
            raise ParameterError(f"polygon points must be (x, y) pairs, got {p!r}") from exc
        pts.append((x, y))
    if len(pts) < 3:
        raise ParameterError("polygon needs at least 3 points")
    area2 = sum(pts[i][0] * pts[(i + 1) % len(pts)][1] - pts[(i + 1) % len(pts)][0] * pts[i][1] for i in range(len(pts)))
    if abs(area2) < 1e-9:
        raise ParameterError("polygon is degenerate (zero area)")
    return pts


def polygon_extrusion(points: Sequence[Sequence[float]], height: float) -> Geometry:
    """Extrude an arbitrary simple polygon (x, y in mm, XY plane) along +Z."""
    pts = _poly_pts(points)
    try:
        return _wrap(cq.Workplane("XY").polyline(pts).close().extrude(_pos(height, "height")), "polygon_extrusion")
    except Exception as exc:
        raise GeometryError(f"polygon extrusion failed (self-intersecting polygon?): {exc}") from exc


def regular_polygon(sides: int, circumscribed_diameter: float, height: float) -> Geometry:
    if not isinstance(sides, int) or sides < 3:
        raise ParameterError("sides must be an integer >= 3")
    return _wrap(cq.Workplane("XY").polygon(sides, _pos(circumscribed_diameter, "circumscribed_diameter")).extrude(_pos(height, "height")), "regular_polygon")


def revolution(profile: Sequence[Sequence[float]], angle_deg: float = 360.0) -> Geometry:
    """Revolve a closed (radius, z) profile about the Z axis. Radii must be >= 0."""
    pts = _poly_pts(profile)
    if any(r < 0 for r, _ in pts):
        raise ParameterError("revolution profile radii must be >= 0")
    if not 0 < angle_deg <= 360:
        raise ParameterError("angle_deg must be in (0, 360]")
    try:
        wp = cq.Workplane("XZ").polyline(pts).close().revolve(angle_deg, (0, 0, 0), (0, 1, 0))
        return _wrap(wp, "revolution")
    except Exception as exc:
        raise GeometryError(f"revolution failed: {exc}") from exc


def analytic_volume(kind: str, **d: float) -> float:
    """Closed-form volumes used by the test-suite and examples."""
    pi = math.pi
    if kind == "box":
        return d["width"] * d["length"] * d["height"]
    if kind == "cylinder":
        return pi * (d["diameter"] / 2) ** 2 * d["height"]
    if kind == "tube":
        return pi * ((d["outer_diameter"] / 2) ** 2 - (d["inner_diameter"] / 2) ** 2) * d["height"]
    if kind == "cone":
        r1, r2 = d["diameter_bottom"] / 2, d["diameter_top"] / 2
        return pi * d["height"] / 3 * (r1 * r1 + r1 * r2 + r2 * r2)
    if kind == "sphere":
        return 4 / 3 * pi * (d["diameter"] / 2) ** 3
    raise ParameterError(f"no analytic volume for {kind!r}")
