from __future__ import annotations

from pathlib import Path

import cadquery as cq

from ..errors import GeometryError
from ..utils.log import get_logger

log = get_logger("export")

STL_TOLERANCE = 0.01          # mm, linear deflection
STL_ANGULAR_TOLERANCE = 0.1   # rad


def normalize(obj):
    """Return a Compound of Solids for a Workplane/Shape.

    Needed because CadQuery 2.7 `shell()` yields a wrapper whose plain STEP export re-imports as an open
    Shell (volume wrong, not a solid). Re-wrapping the TopoDS_Solids avoids it.
    """
    if isinstance(obj, cq.Assembly):
        return obj
    shapes = obj.vals() if isinstance(obj, cq.Workplane) else [obj]
    solids = []
    for sh in shapes:
        solids.extend(sh.Solids())
    if not solids:
        raise GeometryError("object contains no solids to export")
    return cq.Compound.makeCompound(solids)


def export_step(obj, path: str | Path) -> Path:
    path = Path(path)
    path.parent.mkdir(parents=True, exist_ok=True)
    if isinstance(obj, cq.Assembly):
        obj.export(str(path), exportType="STEP")
    else:
        cq.exporters.export(normalize(obj), str(path), exportType="STEP")
    if not path.is_file() or path.stat().st_size == 0:
        raise GeometryError(f"STEP export produced no file: {path}")
    log.info("wrote %s", path)
    return path


def export_stl(obj, path: str | Path, tolerance: float = STL_TOLERANCE, angular: float = STL_ANGULAR_TOLERANCE, drop_degenerate: bool = False) -> Path:
    """`drop_degenerate` removes zero-area triangles (OCC emits them at sphere/cone poles, which makes the mesh non-watertight)."""
    path = Path(path)
    path.parent.mkdir(parents=True, exist_ok=True)
    cq.exporters.export(normalize(obj), str(path), exportType="STL", tolerance=tolerance, angularTolerance=angular)
    if not path.is_file() or path.stat().st_size == 0:
        raise GeometryError(f"STL export produced no file: {path}")
    if drop_degenerate:
        import trimesh
        m = trimesh.load(str(path), force="mesh")
        keep = m.area_faces > 1e-9
        if not keep.all():
            m.update_faces(keep)
            m.remove_unreferenced_vertices()
            m.export(str(path))
    log.info("wrote %s", path)
    return path


def import_step(path: str | Path) -> cq.Workplane:
    path = Path(path)
    if not path.is_file():
        raise GeometryError(f"STEP file not found: {path}")
    try:
        wp = cq.importers.importStep(str(path))
    except Exception as exc:
        raise GeometryError(f"cannot read STEP {path}: {exc}") from exc
    if not wp.vals():
        raise GeometryError(f"STEP file contains no shapes: {path}")
    return wp


def step_shape(path: str | Path) -> cq.Shape:
    """Import a STEP as a single Shape (compound if several solids)."""
    wp = import_step(path)
    vals = wp.vals()
    return vals[0] if len(vals) == 1 else cq.Compound.makeCompound(vals)
