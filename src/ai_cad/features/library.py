"""Parametric engineering features. Each feature validates its parameters on construction and is applied with
`feature.apply(geometry) -> Geometry`. Directions are 3-vectors; for cutting features `direction` points INTO the
material starting at `origin` (default: drill down -Z from the given point).
"""
from __future__ import annotations

import math
from dataclasses import dataclass, field, replace
from typing import Optional, Sequence

import cadquery as cq

from ..core.geometry import Geometry, Vec3, vec3
from ..errors import GeometryError, ParameterError


# --------------------------------------------------------------------------- helpers
def _pos(v, name):
    if isinstance(v, bool) or not isinstance(v, (int, float)) or v != v or v <= 0 or v == float("inf"):
        raise ParameterError(f"{name} must be a positive finite number, got {v!r}")


def _unit(d: Sequence[float]) -> Vec3:
    x, y, z = vec3(d, "direction")
    n = math.sqrt(x * x + y * y + z * z)
    if n < 1e-9:
        raise ParameterError("direction must be non-zero")
    return (x / n, y / n, z / n)


def _plane(origin: Vec3, direction: Vec3, x_hint: Optional[Vec3] = None) -> cq.Plane:
    d = _unit(direction)
    if x_hint is None:
        x_hint = (1, 0, 0) if abs(d[0]) < 0.9 else (0, 1, 0)
        # project to be perpendicular to d
    h = vec3(x_hint)
    dot = sum(a * b for a, b in zip(h, d))
    xd = tuple(a - dot * b for a, b in zip(h, d))
    if math.sqrt(sum(c * c for c in xd)) < 1e-9:
        raise ParameterError("x direction must not be parallel to the feature direction")
    return cq.Plane(origin=origin, xDir=xd, normal=d)


def _extent(g: Geometry) -> float:
    s = g.size
    return math.sqrt(sum(c * c for c in s)) + 2.0


def _solid(wp: cq.Workplane) -> cq.Workplane:
    return wp


class Feature:
    """Base class: subclasses are dataclasses with `origin`/`direction` and implement `_tool` or `apply`."""

    origin: Vec3
    direction: Vec3

    def apply(self, g: Geometry) -> Geometry:  # pragma: no cover - abstract
        raise NotImplementedError

    def moved(self, dx: float = 0, dy: float = 0, dz: float = 0) -> "Feature":
        o = self.origin
        return replace(self, origin=(o[0] + dx, o[1] + dy, o[2] + dz))  # type: ignore[type-var]

    def rotated(self, axis: Sequence[float], angle_deg: float, center: Sequence[float] = (0, 0, 0)) -> "Feature":
        rot = lambda p, c: _rot_point(p, axis, angle_deg, c)  # noqa: E731
        o = rot(self.origin, center)
        d0 = rot(self.direction, (0, 0, 0))
        return replace(self, origin=o, direction=d0)  # type: ignore[type-var]


def _rot_point(p, axis, ang, center):
    a = _unit(axis)
    c = vec3(center)
    v = [p[i] - c[i] for i in range(3)]
    t = math.radians(ang)
    ct, st = math.cos(t), math.sin(t)
    dot = sum(a[i] * v[i] for i in range(3))
    cr = (a[1] * v[2] - a[2] * v[1], a[2] * v[0] - a[0] * v[2], a[0] * v[1] - a[1] * v[0])
    r = tuple(v[i] * ct + cr[i] * st + a[i] * dot * (1 - ct) + c[i] for i in range(3))
    return r


def _cyl(origin, direction, diameter, length) -> cq.Solid:
    return cq.Solid.makeCylinder(diameter / 2, length, cq.Vector(*origin), cq.Vector(*_unit(direction)))


def _cut(g: Geometry, tools: list[cq.Shape]) -> Geometry:
    wp = g.native
    for t in tools:
        wp = wp.cut(cq.Workplane("XY").newObject([t]))
    try:
        return Geometry(wp)
    except GeometryError as exc:
        raise GeometryError(f"feature removed all material: {exc}") from exc


def _join(g: Geometry, tools: list[cq.Shape]) -> Geometry:
    wp = g.native
    for t in tools:
        wp = wp.union(cq.Workplane("XY").newObject([t]))
    return Geometry(wp)


# --------------------------------------------------------------------------- holes
@dataclass(frozen=True)
class ThroughHole(Feature):
    diameter: float
    origin: Vec3 = (0.0, 0.0, 0.0)
    direction: Vec3 = (0.0, 0.0, -1.0)

    def __post_init__(self):
        _pos(self.diameter, "diameter")
        _unit(self.direction)
        vec3(self.origin, "origin")

    def apply(self, g: Geometry) -> Geometry:
        # start slightly behind the origin so a hole starting on a face always breaks through
        d = _unit(self.direction)
        L = _extent(g)
        o = tuple(self.origin[i] - d[i] * 1.0 for i in range(3))
        return _cut(g, [_cyl(o, d, self.diameter, L)])


@dataclass(frozen=True)
class BlindHole(Feature):
    diameter: float
    depth: float
    origin: Vec3 = (0.0, 0.0, 0.0)
    direction: Vec3 = (0.0, 0.0, -1.0)

    def __post_init__(self):
        _pos(self.diameter, "diameter")
        _pos(self.depth, "depth")
        _unit(self.direction)

    def apply(self, g: Geometry) -> Geometry:
        return _cut(g, [_cyl(self.origin, self.direction, self.diameter, self.depth)])


@dataclass(frozen=True)
class Counterbore(Feature):
    diameter: float
    cb_diameter: float
    cb_depth: float
    depth: Optional[float] = None  # None = through
    origin: Vec3 = (0.0, 0.0, 0.0)
    direction: Vec3 = (0.0, 0.0, -1.0)

    def __post_init__(self):
        for n in ("diameter", "cb_diameter", "cb_depth"):
            _pos(getattr(self, n), n)
        if self.cb_diameter <= self.diameter:
            raise ParameterError("cb_diameter must exceed hole diameter")
        if self.depth is not None:
            _pos(self.depth, "depth")
            if self.depth <= self.cb_depth:
                raise ParameterError("depth must exceed cb_depth")
        _unit(self.direction)

    def apply(self, g: Geometry) -> Geometry:
        L = self.depth if self.depth is not None else _extent(g)
        return _cut(g, [_cyl(self.origin, self.direction, self.diameter, L), _cyl(self.origin, self.direction, self.cb_diameter, self.cb_depth)])


@dataclass(frozen=True)
class Countersink(Feature):
    diameter: float
    cs_diameter: float
    angle_deg: float = 90.0
    depth: Optional[float] = None
    origin: Vec3 = (0.0, 0.0, 0.0)
    direction: Vec3 = (0.0, 0.0, -1.0)

    def __post_init__(self):
        _pos(self.diameter, "diameter")
        _pos(self.cs_diameter, "cs_diameter")
        if self.cs_diameter <= self.diameter:
            raise ParameterError("cs_diameter must exceed hole diameter")
        if not 30 <= self.angle_deg <= 140:
            raise ParameterError("angle_deg must be within [30, 140]")
        if self.depth is not None:
            _pos(self.depth, "depth")
        _unit(self.direction)

    @property
    def cone_depth(self) -> float:
        return (self.cs_diameter - self.diameter) / 2 / math.tan(math.radians(self.angle_deg / 2))

    def apply(self, g: Geometry) -> Geometry:
        d = _unit(self.direction)
        cd = self.cone_depth
        if self.depth is not None and self.depth <= cd:
            raise ParameterError(f"depth {self.depth} is not deeper than the countersink cone ({cd:.3f})")
        L = self.depth if self.depth is not None else _extent(g)
        cone = cq.Solid.makeCone(self.cs_diameter / 2, self.diameter / 2, cd, cq.Vector(*self.origin), cq.Vector(*d))
        return _cut(g, [_cyl(self.origin, d, self.diameter, L), cone])


@dataclass(frozen=True)
class Slot(Feature):
    """Obround slot of overall `length` x `width`; length axis rotated `angle_deg` from the plane x axis."""

    length: float
    width: float
    depth: Optional[float] = None
    angle_deg: float = 0.0
    origin: Vec3 = (0.0, 0.0, 0.0)
    direction: Vec3 = (0.0, 0.0, -1.0)

    def __post_init__(self):
        _pos(self.length, "length")
        _pos(self.width, "width")
        if self.length <= self.width:
            raise ParameterError("slot length must exceed width (use a hole otherwise)")
        if self.depth is not None:
            _pos(self.depth, "depth")
        _unit(self.direction)

    def apply(self, g: Geometry) -> Geometry:
        L = self.depth if self.depth is not None else _extent(g)
        o = self.origin if self.depth is not None else tuple(self.origin[i] - _unit(self.direction)[i] for i in range(3))
        pl = _plane(o, self.direction)
        wp = cq.Workplane(pl).transformed(rotate=(0, 0, self.angle_deg)).slot2D(self.length, self.width).extrude(L)
        return _cut(g, wp.vals())


# --------------------------------------------------------------------------- additive
@dataclass(frozen=True)
class Boss(Feature):
    """Cylindrical boss standing from `origin` along `direction` (outward), optional coaxial hole."""

    diameter: float
    height: float
    hole_diameter: Optional[float] = None
    hole_depth: Optional[float] = None  # None = full boss height
    origin: Vec3 = (0.0, 0.0, 0.0)
    direction: Vec3 = (0.0, 0.0, 1.0)

    def __post_init__(self):
        _pos(self.diameter, "diameter")
        _pos(self.height, "height")
        if self.hole_diameter is not None:
            _pos(self.hole_diameter, "hole_diameter")
            if self.hole_diameter >= self.diameter - 0.8:
                raise ParameterError("boss wall would be thinner than 0.4 mm (hole_diameter >= diameter - 0.8)")
            if self.hole_depth is not None:
                _pos(self.hole_depth, "hole_depth")
        _unit(self.direction)

    def apply(self, g: Geometry) -> Geometry:
        d = _unit(self.direction)
        # sink 0.5 mm into the parent to guarantee a fused solid
        o = tuple(self.origin[i] - d[i] * 0.5 for i in range(3))
        out = _join(g, [_cyl(o, d, self.diameter, self.height + 0.5)])
        if self.hole_diameter:
            hd = self.hole_depth if self.hole_depth is not None else self.height
            top = tuple(self.origin[i] + d[i] * self.height for i in range(3))
            out = _cut(out, [_cyl(top, tuple(-c for c in d), self.hole_diameter, hd)])
        return out


def Standoff(diameter: float, height: float, hole_diameter: float, origin: Vec3 = (0, 0, 0), direction: Vec3 = (0, 0, 1),
             hole_depth: Optional[float] = None) -> Boss:
    """A boss with a mandatory pilot/clearance hole (screw standoff)."""
    _pos(hole_diameter, "hole_diameter")
    return Boss(diameter, height, hole_diameter, hole_depth, origin, direction)


@dataclass(frozen=True)
class Rib(Feature):
    """Triangular-free rectangular rib: `length` along `along`, `thickness`, `height` along `direction` from `origin` (base centre)."""

    length: float
    thickness: float
    height: float
    along: Vec3 = (1.0, 0.0, 0.0)
    origin: Vec3 = (0.0, 0.0, 0.0)
    direction: Vec3 = (0.0, 0.0, 1.0)

    def __post_init__(self):
        for n in ("length", "thickness", "height"):
            _pos(getattr(self, n), n)
        _unit(self.direction)
        _unit(self.along)

    def apply(self, g: Geometry) -> Geometry:
        pl = _plane(self.origin, self.direction, self.along)
        # sink 0.5 mm into the parent
        base = cq.Plane(origin=tuple(self.origin[i] - _unit(self.direction)[i] * 0.5 for i in range(3)), xDir=pl.xDir.toTuple(), normal=pl.zDir.toTuple())
        s = cq.Workplane(base).rect(self.length, self.thickness).extrude(self.height + 0.5)
        return _join(g, s.vals())


@dataclass(frozen=True)
class MountingTab(Feature):
    """Flat tab sticking out of an edge: starts at `origin`, extends `length` along `direction`, `width` wide,
    `thickness` thick (thickness along `up`, downwards from origin height by default centred), with a hole near the end."""

    length: float
    width: float
    thickness: float
    hole_diameter: float
    up: Vec3 = (0.0, 0.0, 1.0)
    origin: Vec3 = (0.0, 0.0, 0.0)
    direction: Vec3 = (1.0, 0.0, 0.0)
    overlap: float = 1.0

    def __post_init__(self):
        for n in ("length", "width", "thickness", "hole_diameter"):
            _pos(getattr(self, n), n)
        if self.hole_diameter > self.width - 1.6:
            raise ParameterError("tab wall beside the hole thinner than 0.8 mm: hole_diameter > width - 1.6")
        if self.hole_diameter + 1.6 > self.length:
            raise ParameterError("tab too short for the hole plus 0.8 mm walls")
        if self.overlap < 0:
            raise ParameterError("overlap must be >= 0")
        d, u = _unit(self.direction), _unit(self.up)
        if abs(sum(a * b for a, b in zip(d, u))) > 0.99:
            raise ParameterError("up must not be parallel to direction")

    def apply(self, g: Geometry) -> Geometry:
        d = _unit(self.direction)
        u = _unit(self.up)
        w = (d[1] * u[2] - d[2] * u[1], d[2] * u[0] - d[0] * u[2], d[0] * u[1] - d[1] * u[0])  # lateral = d x u
        total = self.length + self.overlap
        c = [self.origin[i] - d[i] * self.overlap + d[i] * total / 2 for i in range(3)]
        pl = cq.Plane(origin=tuple(c), xDir=d, normal=u)
        body = cq.Workplane(pl).rect(total, self.width).extrude(self.thickness / 2, both=True)
        out = _join(g, body.vals())
        hc = tuple(self.origin[i] + d[i] * (self.length - self.hole_diameter / 2 - 0.8) for i in range(3))
        hole = _cyl(tuple(hc[i] + u[i] * self.thickness for i in range(3)), tuple(-x for x in u), self.hole_diameter, self.thickness * 2)
        return _cut(out, [hole])


@dataclass(frozen=True)
class VentilationPattern(Feature):
    """Grid of slots (or round holes when `slot_length` is None) centred on `origin`, cut along `direction`."""

    rows: int
    cols: int
    pitch_x: float
    pitch_y: float
    slot_width: float
    slot_length: Optional[float] = None
    depth: Optional[float] = None
    x_dir: Vec3 = (1.0, 0.0, 0.0)
    origin: Vec3 = (0.0, 0.0, 0.0)
    direction: Vec3 = (0.0, 0.0, -1.0)

    def __post_init__(self):
        if not isinstance(self.rows, int) or not isinstance(self.cols, int) or self.rows < 1 or self.cols < 1:
            raise ParameterError("rows and cols must be integers >= 1")
        for n in ("pitch_x", "pitch_y", "slot_width"):
            _pos(getattr(self, n), n)
        if self.slot_length is not None:
            _pos(self.slot_length, "slot_length")
            if self.slot_length <= self.slot_width:
                raise ParameterError("slot_length must exceed slot_width")
        ext_y = self.slot_length if self.slot_length else self.slot_width
        if self.cols > 1 and self.pitch_x <= self.slot_width + 0.4:
            raise ParameterError("pitch_x leaves < 0.4 mm web between slots")
        if self.rows > 1 and self.pitch_y <= ext_y + 0.4:
            raise ParameterError("pitch_y leaves < 0.4 mm web between slots")
        if self.depth is not None:
            _pos(self.depth, "depth")
        _unit(self.direction)

    def apply(self, g: Geometry) -> Geometry:
        L = self.depth if self.depth is not None else _extent(g)
        o = self.origin if self.depth is not None else tuple(self.origin[i] - _unit(self.direction)[i] for i in range(3))
        pl = _plane(o, self.direction, self.x_dir)
        pts = [((i - (self.cols - 1) / 2) * self.pitch_x, (j - (self.rows - 1) / 2) * self.pitch_y) for i in range(self.cols) for j in range(self.rows)]
        wp = cq.Workplane(pl).pushPoints(pts)
        # slot2D runs along local X; rotate 90 deg so slots run along local Y
        if self.slot_length:
            tools = []
            for (px, py) in pts:
                s = cq.Workplane(pl).center(px, py).transformed(rotate=(0, 0, 90)).slot2D(self.slot_length, self.slot_width).extrude(L)
                tools.extend(s.vals())
        else:
            tools = wp.circle(self.slot_width / 2).extrude(L).vals()
        return _cut(g, tools)


@dataclass(frozen=True)
class Label(Feature):
    """Text engraved (emboss=False) or embossed (emboss=True) on a face at `origin`; `direction` = face outward normal."""

    text: str
    size: float
    depth: float = 0.4
    emboss: bool = False
    origin: Vec3 = (0.0, 0.0, 0.0)
    direction: Vec3 = (0.0, 0.0, 1.0)
    x_dir: Vec3 = (1.0, 0.0, 0.0)

    def __post_init__(self):
        if not isinstance(self.text, str) or not self.text.strip():
            raise ParameterError("text must be a non-empty string")
        _pos(self.size, "size")
        _pos(self.depth, "depth")
        if self.size < 3.0:
            raise ParameterError("text size below 3 mm is not printable on a 0.4 mm nozzle")
        _unit(self.direction)

    def apply(self, g: Geometry) -> Geometry:
        pl = _plane(self.origin, self.direction, self.x_dir)
        if self.emboss:
            t = cq.Workplane(pl).text(self.text, self.size, self.depth + 0.2, combine=False).translate(tuple(-_unit(self.direction)[i] * 0.2 for i in range(3)))
            return _join(g, t.vals())
        t = cq.Workplane(pl).text(self.text, self.size, -self.depth, combine=False)
        t2 = cq.Workplane(pl).text(self.text, self.size, 0.2, combine=False)  # protrude 0.2 outwards for a clean cut
        return _cut(g, t.vals() + t2.vals())


# --------------------------------------------------------------------------- modifiers on existing edges/faces
@dataclass(frozen=True)
class Fillet:
    radius: float
    selector: Optional[str] = None

    def __post_init__(self):
        _pos(self.radius, "radius")

    def apply(self, g: Geometry) -> Geometry:
        return g.fillet(self.radius, self.selector)


@dataclass(frozen=True)
class Chamfer:
    length: float
    selector: Optional[str] = None

    def __post_init__(self):
        _pos(self.length, "length")

    def apply(self, g: Geometry) -> Geometry:
        return g.chamfer(self.length, self.selector)


@dataclass(frozen=True)
class Shell:
    thickness: float
    open_faces: Optional[str] = ">Z"

    def __post_init__(self):
        _pos(self.thickness, "thickness")

    def apply(self, g: Geometry) -> Geometry:
        return g.shell(self.thickness, self.open_faces)


# --------------------------------------------------------------------------- patterns
@dataclass(frozen=True)
class LinearPattern:
    """Repeat a positional Feature `count` times with a constant step (dx, dy, dz)."""

    feature: Feature
    count: int
    step: Vec3

    def __post_init__(self):
        if not isinstance(self.count, int) or self.count < 1:
            raise ParameterError("count must be an integer >= 1")
        if vec3(self.step, "step") == (0.0, 0.0, 0.0) and self.count > 1:
            raise ParameterError("step must be non-zero")

    def apply(self, g: Geometry) -> Geometry:
        for i in range(self.count):
            g = self.feature.moved(*(c * i for c in self.step)).apply(g)
        return g


@dataclass(frozen=True)
class CircularPattern:
    feature: Feature
    count: int
    axis: Vec3 = (0.0, 0.0, 1.0)
    center: Vec3 = (0.0, 0.0, 0.0)
    total_angle_deg: float = 360.0

    def __post_init__(self):
        if not isinstance(self.count, int) or self.count < 1:
            raise ParameterError("count must be an integer >= 1")
        if not 0 < self.total_angle_deg <= 360:
            raise ParameterError("total_angle_deg must be in (0, 360]")
        _unit(self.axis)

    def apply(self, g: Geometry) -> Geometry:
        step = self.total_angle_deg / self.count if self.total_angle_deg >= 360 else (self.total_angle_deg / max(self.count - 1, 1))
        for i in range(self.count):
            g = self.feature.rotated(self.axis, step * i, self.center).apply(g)
        return g


def apply_all(g: Geometry, features: Sequence) -> Geometry:
    for f in features:
        g = f.apply(g)
    return g


def linear_pattern(g: Geometry, count: int, step: Vec3) -> Geometry:
    """Geometry-level pattern: union of `count` translated copies."""
    if not isinstance(count, int) or count < 1:
        raise ParameterError("count must be an integer >= 1")
    return g.union(*[g.translate(*(c * i for c in step)) for i in range(1, count)]) if count > 1 else g


def circular_pattern(g: Geometry, count: int, axis: Vec3 = (0, 0, 1), center: Vec3 = (0, 0, 0), total_angle_deg: float = 360.0) -> Geometry:
    if not isinstance(count, int) or count < 1:
        raise ParameterError("count must be an integer >= 1")
    step = total_angle_deg / count if total_angle_deg >= 360 else total_angle_deg / max(count - 1, 1)
    return g.union(*[g.rotate(axis, step * i, center) for i in range(1, count)]) if count > 1 else g
