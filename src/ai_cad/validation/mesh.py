"""STL mesh integrity checks (trimesh)."""
from __future__ import annotations

from pathlib import Path

import numpy as np
import trimesh

from .result import EXACT, FAIL, MEASURED, PASS, REVIEW, WARNING, Report


def load_mesh(path: str | Path) -> trimesh.Trimesh:
    m = trimesh.load(str(path), force="mesh", process=False)
    m.merge_vertices()  # weld duplicate STL vertices so topology can be analysed
    return m


def check_mesh(rep: Report, mesh: trimesh.Trimesh, brep_bbox=None, brep_volume=None, prefix="", bbox_tol=0.02, vol_rel_tol=0.01):
    p = prefix
    nfaces = len(mesh.faces)
    rep.add(f"{p}mesh_size", "mesh", EXACT, PASS if nfaces else FAIL, f"{nfaces} faces, {len(mesh.vertices)} vertices", nfaces)
    if not nfaces:
        return
    _, counts = np.unique(mesh.edges_sorted, axis=0, return_counts=True)
    boundary = int((counts == 1).sum())
    nonmanifold = int((counts > 2).sum())
    rep.add(f"{p}watertight", "mesh", EXACT, PASS if mesh.is_watertight else FAIL,
            f"is_watertight={mesh.is_watertight}; open (boundary) edges={boundary}", boundary)
    rep.add(f"{p}edge_manifold", "mesh", EXACT, PASS if nonmanifold == 0 and boundary == 0 else FAIL,
            f"edges shared by >2 faces: {nonmanifold}; by 1 face: {boundary}", {"nonmanifold": nonmanifold, "boundary": boundary})
    degenerate = int((~mesh.nondegenerate_faces()).sum())
    rep.add(f"{p}degenerate_faces", "mesh", EXACT, PASS if degenerate == 0 else WARNING, f"{degenerate} zero-area faces", degenerate)
    cons = bool(mesh.is_winding_consistent)
    vol = float(mesh.volume)
    rep.add(f"{p}normal_consistency", "mesh", EXACT, PASS if cons and vol > 0 else FAIL,
            f"winding consistent={cons}; signed volume {vol:.3f} ({'outward' if vol > 0 else 'INWARD/invalid'} normals)", cons)
    comps = len(mesh.split(only_watertight=False))
    rep.add(f"{p}connected_components", "mesh", EXACT, PASS if comps == 1 else REVIEW,
            f"{comps} connected component(s)" + ("" if comps == 1 else " (several bodies in one file; confirm intended)"), comps)
    dims = [float(x) for x in mesh.extents]
    st, msg = PASS, f"mesh bbox {dims[0]:.3f} x {dims[1]:.3f} x {dims[2]:.3f} mm"
    if brep_bbox is not None:
        err = max(abs(a - b) for a, b in zip(dims, brep_bbox))
        st = PASS if err <= bbox_tol else FAIL
        msg += f"; max deviation from B-rep {err:.4f} mm"
    rep.add(f"{p}mesh_bbox", "mesh", MEASURED, st, msg, dims)
    if mesh.is_watertight:
        v = abs(vol)
        st, msg = PASS, f"mesh volume {v:.3f} mm^3"
        if brep_volume:
            rel = abs(v - brep_volume) / brep_volume
            st = PASS if rel <= vol_rel_tol else (WARNING if rel <= 5 * vol_rel_tol else FAIL)
            msg += f"; tessellation error vs B-rep {rel * 100:.4f} % (B-rep {brep_volume:.3f})"
        rep.add(f"{p}mesh_volume", "mesh", MEASURED, st, msg, v)
