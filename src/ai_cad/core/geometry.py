"""Unified, typed geometry wrapper. All lengths are millimetres.

`Geometry` wraps a CadQuery Workplane/Shape without hiding it: `.native` returns the CadQuery Workplane and
`.shape` the compound of solids (both usable directly with the full CadQuery API).
"""
from __future__ import annotations

from typing import Iterable, Sequence, Union

import cadquery as cq

from ..errors import GeometryError, ParameterError

Vec3 = tuple[float, float, float]
Native = Union[cq.Workplane, cq.Shape, "Geometry"]


def vec3(v: Sequence[float], name: str = "vector") -> Vec3:
    try:
        x, y, z = (float(c) for c in v)
    except Exception as exc:
        raise ParameterError(f"{name} must be 3 numbers, got {v!r}") from exc
    return (x, y, z)


def _solids(obj) -> list[cq.Solid]:
    if isinstance(obj, Geometry):
        return list(obj.shape.Solids())
    shapes = obj.vals() if isinstance(obj, cq.Workplane) else [obj]
    out: list[cq.Solid] = []
    for s in shapes:
        out.extend(s.Solids())
    return out


class Geometry:
    """One or more solids in a single coordinate system."""

    __slots__ = ("_shape",)

    def __init__(self, obj: Native):
        sol = _solids(obj)
        if not sol:
            raise GeometryError("Geometry requires at least one solid")
        self._shape = sol[0] if len(sol) == 1 else cq.Compound.makeCompound(sol)

    # -- native access (advanced use) -------------------------------------------------
    @property
    def shape(self) -> cq.Shape:
        return self._shape

    @property
    def native(self) -> cq.Workplane:
        return cq.Workplane("XY").newObject([self._shape])

    # -- measurements ---------------------------------------------------------------
    @property
    def volume(self) -> float:
        return float(sum(s.Volume() for s in self._shape.Solids()))

    @property
    def surface_area(self) -> float:
        return float(sum(f.Area() for f in self._shape.Faces()))

    @property
    def center_of_mass(self) -> Vec3:
        c = cq.Shape.centerOfMass(self._shape)
        return (c.x, c.y, c.z)

    @property
    def solid_count(self) -> int:
        return len(self._shape.Solids())

    @property
    def is_valid(self) -> bool:
        return bool(self._shape.isValid())

    def bbox(self) -> tuple[Vec3, Vec3]:
        """Tight (optimal) bounding box; OCC's default box is padded on curved faces."""
        from ..validation.brep import tight_bbox
        lo, hi = tight_bbox(self._shape)
        return (tuple(lo), tuple(hi))  # type: ignore[return-value]

    @property
    def size(self) -> Vec3:
        lo, hi = self.bbox()
        return tuple(h - l for l, h in zip(lo, hi))  # type: ignore[return-value]

    # -- booleans -------------------------------------------------------------------
    def union(self, *others: Native) -> "Geometry":
        r = self.native
        for o in others:
            r = r.union(Geometry(o).native)
        return Geometry(r)

    def cut(self, *others: Native) -> "Geometry":
        r = self.native
        for o in others:
            r = r.cut(Geometry(o).native)
        return _checked(r, "cut removed all material")

    def intersect(self, other: Native) -> "Geometry":
        return _checked(self.native.intersect(Geometry(other).native), "intersection is empty")

    def intersection_volume(self, other: Native) -> float:
        try:
            r = self.native.intersect(Geometry(other).native)
            return float(sum(s.Volume() for v in r.vals() for s in v.Solids()))
        except Exception:
            return 0.0

    def __or__(self, o):
        return self.union(o)

    def __sub__(self, o):
        return self.cut(o)

    def __and__(self, o):
        return self.intersect(o)

    # -- transforms -----------------------------------------------------------------
    def translate(self, x: float = 0, y: float = 0, z: float = 0) -> "Geometry":
        return Geometry(self._shape.moved(cq.Location(cq.Vector(x, y, z))))

    def rotate(self, axis: Sequence[float], angle_deg: float, origin: Sequence[float] = (0, 0, 0)) -> "Geometry":
        a = vec3(axis, "axis")
        if a == (0.0, 0.0, 0.0):
            raise ParameterError("rotation axis must be non-zero")
        o = vec3(origin, "origin")
        end = (o[0] + a[0], o[1] + a[1], o[2] + a[2])
        return Geometry(self._shape.rotate(cq.Vector(*o), cq.Vector(*end), float(angle_deg)))

    def mirror(self, plane: str = "YZ", origin: Sequence[float] = (0, 0, 0)) -> "Geometry":
        if plane not in ("XY", "YZ", "XZ"):
            raise ParameterError("mirror plane must be XY, YZ or XZ")
        return Geometry(self._shape.mirror(plane, cq.Vector(*vec3(origin, "origin"))))

    def transform(self, translate: Sequence[float] = (0, 0, 0), rotate_deg: Sequence[float] = (0, 0, 0)) -> "Geometry":
        """Rotate about the global X, Y, Z axes (in that order, through the origin), then translate."""
        g = self
        for axis, ang in zip(((1, 0, 0), (0, 1, 0), (0, 0, 1)), rotate_deg):
            if ang:
                g = g.rotate(axis, ang)
        t = vec3(translate, "translate")
        return g.translate(*t)

    def move_to(self, x: float | None = None, y: float | None = None, z: float | None = None) -> "Geometry":
        """Move so the bounding-box centre is at the given coordinates (None keeps that axis)."""
        lo, hi = self.bbox()
        c = [(a + b) / 2 for a, b in zip(lo, hi)]
        t = [(v - ci) if v is not None else 0.0 for v, ci in zip((x, y, z), c)]
        return self.translate(*t)

    # -- CadQuery passthrough helpers -----------------------------------------------
    def fillet(self, radius: float, selector: str | None = None) -> "Geometry":
        _pos(radius, "radius")
        wp = self.native
        wp = wp.edges(selector) if selector else wp.edges()
        try:
            return Geometry(wp.fillet(radius))
        except Exception as exc:
            raise GeometryError(f"fillet({radius}) failed: {exc}") from exc

    def chamfer(self, length: float, selector: str | None = None) -> "Geometry":
        _pos(length, "length")
        wp = self.native
        wp = wp.edges(selector) if selector else wp.edges()
        try:
            return Geometry(wp.chamfer(length))
        except Exception as exc:
            raise GeometryError(f"chamfer({length}) failed: {exc}") from exc

    def shell(self, thickness: float, open_faces: str | None = ">Z") -> "Geometry":
        """Hollow the solid keeping `thickness` walls; `open_faces` is a CadQuery face selector (None = closed)."""
        _pos(thickness, "thickness")
        lo = min(self.size)
        if thickness * 2 >= lo:
            raise ParameterError(f"shell thickness {thickness} too large for smallest dimension {lo:.3f}")
        wp = self.native
        try:
            wp = wp.faces(open_faces).shell(-thickness) if open_faces else wp.shell(-thickness)
        except Exception as exc:
            raise GeometryError(f"shell({thickness}) failed: {exc}") from exc
        return Geometry(wp)

    def __repr__(self) -> str:
        return f"Geometry(solids={self.solid_count}, size={tuple(round(v, 3) for v in self.size)}, volume={self.volume:.3f})"


def _pos(v: float, name: str) -> None:
    if not isinstance(v, (int, float)) or v != v or v <= 0:
        raise ParameterError(f"{name} must be a positive number, got {v!r}")


def _checked(wp, msg: str) -> Geometry:
    if not _solids(wp):
        raise GeometryError(msg)
    return Geometry(wp)


def union_all(items: Iterable[Native]) -> Geometry:
    items = list(items)
    if not items:
        raise ParameterError("union_all needs at least one geometry")
    return Geometry(items[0]).union(*items[1:])
