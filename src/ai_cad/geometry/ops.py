"""Functional spellings of the Geometry operations (union / cut / intersect / transform / mirror / properties)."""
from __future__ import annotations

from typing import Sequence

from ..core.geometry import Geometry, Vec3, union_all
from .primitives import (analytic_volume, box, cone, cylinder, extrusion, polygon_extrusion, regular_polygon,
                         revolution, rounded_box, sphere, tube)


def union(a: Geometry, *others: Geometry) -> Geometry:
    return a.union(*others)


def cut(a: Geometry, *tools: Geometry) -> Geometry:
    return a.cut(*tools)


def intersect(a: Geometry, b: Geometry) -> Geometry:
    return a.intersect(b)


def transform(g: Geometry, translate: Sequence[float] = (0, 0, 0), rotate_deg: Sequence[float] = (0, 0, 0)) -> Geometry:
    return g.transform(translate, rotate_deg)


def mirror(g: Geometry, plane: str = "YZ", origin: Sequence[float] = (0, 0, 0), keep_original: bool = False) -> Geometry:
    m = g.mirror(plane, origin)
    return g.union(m) if keep_original else m


def properties(g: Geometry) -> dict:
    lo, hi = g.bbox()
    return {"bbox_min": lo, "bbox_max": hi, "size": g.size, "volume_mm3": g.volume, "surface_area_mm2": g.surface_area,
            "center_of_mass": g.center_of_mass, "solids": g.solid_count, "valid": g.is_valid}


__all__ = ["union", "cut", "intersect", "transform", "mirror", "properties", "union_all", "Vec3", "box", "rounded_box", "cylinder",
           "cone", "tube", "sphere", "extrusion", "revolution", "polygon_extrusion", "regular_polygon", "analytic_volume"]
