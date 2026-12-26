"""FDM print-readiness checks. Build volume is exact arithmetic; the rest are HEURISTIC; undecidable items are REVIEW."""
from __future__ import annotations

from dataclasses import dataclass

import numpy as np
import trimesh

from .result import EXACT, HEURISTIC, MANUAL, PASS, REVIEW, SKIPPED, WARNING, FAIL, Report


@dataclass
class PrinterProfile:
    # Bambu Lab P1S nominal build volume (manufacturer spec 256 x 256 x 256 mm). Configurable ASSUMPTION.
    name: str = "Bambu Lab P1S (configured, not verified against the real printer)"
    build_volume_mm: tuple = (256.0, 256.0, 256.0)
    nozzle_mm: float = 0.4          # ASSUMPTION, not a confirmed printer configuration
    min_wall_mm: float = 0.8        # two perimeters of a 0.4 mm line
    overhang_angle_deg: float = 45.0


def overhang_stats(mesh: trimesh.Trimesh, up=(0, 0, 1), angle_deg=45.0, bed_tol=0.02):
    """Area of down-facing faces steeper than angle_deg from vertical that are NOT on the bed."""
    up = np.asarray(up, float)
    cosv = mesh.face_normals.dot(up)
    heights = mesh.triangles_center.dot(up)
    zmin = mesh.vertices.dot(up).min()
    down = cosv < -np.sin(np.radians(angle_deg))
    on_bed = (heights - zmin) < bed_tol
    over = down & ~on_bed
    area = mesh.area_faces
    return {
        "overhang_area": float(area[over].sum()),
        "bed_contact_area": float(area[down & on_bed].sum()),
        "total_area": float(area.sum()),
        "overhang_faces": int(over.sum()),
        "near_horizontal_area": float(area[over & (cosv < -0.99)].sum()),
    }


def best_orientation(mesh: trimesh.Trimesh, angle_deg=45.0):
    dirs = {"+Z": (0, 0, 1), "-Z": (0, 0, -1), "+X": (1, 0, 0), "-X": (-1, 0, 0), "+Y": (0, 1, 0), "-Y": (0, -1, 0)}
    res = {}
    for k, v in dirs.items():
        s = overhang_stats(mesh, v, angle_deg)
        h = mesh.vertices.dot(np.asarray(v, float))
        res[k] = {**s, "height_mm": float(h.max() - h.min())}
    best = min(res, key=lambda k: (round(res[k]["overhang_area"] - 0.5 * res[k]["bed_contact_area"], 3), res[k]["height_mm"]))
    return best, res


def thickness_samples(mesh: trimesh.Trimesh, n=3000, seed=0):
    """Local thickness: ray from a surface sample inward (-normal) to the next surface hit."""
    pts, fidx = trimesh.sample.sample_surface(mesh, n, seed=seed)
    nrm = mesh.face_normals[fidx]
    origins = pts - nrm * 1e-4
    locs, ray_idx, _ = mesh.ray.intersects_location(origins, -nrm, multiple_hits=False)
    return np.linalg.norm(locs - origins[ray_idx], axis=1)


def check_printability(rep: Report, mesh: trimesh.Trimesh, prof: PrinterProfile | None = None, prefix=""):
    prof = prof or PrinterProfile()
    p = prefix
    if len(mesh.faces) == 0:
        for cid in ("build_volume", "thin_walls", "overhangs", "support_need", "orientation"):
            rep.add(f"{p}{cid}", "print", HEURISTIC, SKIPPED, "skipped: empty mesh")
        return
    ext = [float(x) for x in mesh.extents]
    bv = prof.build_volume_mm
    ok = all(a <= b for a, b in zip(ext, bv))
    rep.add(f"{p}build_volume", "print", EXACT, PASS if ok else FAIL,
            f"extents {ext[0]:.1f}x{ext[1]:.1f}x{ext[2]:.1f} mm vs configured {bv[0]:.0f}x{bv[1]:.0f}x{bv[2]:.0f} mm ({prof.name})", ext, f"<= {list(bv)}")
    if not mesh.is_watertight:
        for cid in ("thin_walls", "overhangs", "support_need", "orientation"):
            rep.add(f"{p}{cid}", "print", HEURISTIC, SKIPPED, "skipped: mesh empty or not watertight")
        return

    d = thickness_samples(mesh)
    if len(d):
        dmin, p1 = float(d.min()), float(np.percentile(d, 1))
        rep.add(f"{p}thin_walls", "print", HEURISTIC, PASS if p1 >= prof.min_wall_mm else WARNING,
                f"sampled local thickness (n={len(d)}): min {dmin:.2f} mm, 1st percentile {p1:.2f} mm; limit {prof.min_wall_mm} mm "
                f"(2 x assumed {prof.nozzle_mm} mm nozzle). Random sampling can miss thin features; very small minima usually come from rays grazing edges, so the 1st percentile decides the status.",
                {"min": dmin, "p1": p1, "n": int(len(d))}, f">= {prof.min_wall_mm} mm")
    else:
        rep.add(f"{p}thin_walls", "print", HEURISTIC, REVIEW, "thickness sampling returned no hits", None)

    s = overhang_stats(mesh, (0, 0, 1), prof.overhang_angle_deg)
    frac = s["overhang_area"] / max(s["total_area"], 1e-9)
    if s["overhang_area"] < 1e-6:
        rep.add(f"{p}overhangs", "print", HEURISTIC, PASS, "no down-facing faces beyond the limit in the modelled orientation", s)
        rep.add(f"{p}support_need", "print", HEURISTIC, PASS, "supports not indicated for the modelled orientation (face-normal heuristic)", s["overhang_area"])
    else:
        rep.add(f"{p}overhangs", "print", HEURISTIC, WARNING,
                f"{s['overhang_area']:.1f} mm^2 ({frac * 100:.1f}% of surface) steeper than {prof.overhang_angle_deg:.0f} deg from vertical; "
                f"{s['near_horizontal_area']:.1f} mm^2 near-horizontal (bridges)", s)
        rep.add(f"{p}support_need", "print", HEURISTIC, REVIEW,
                "supports MAY be needed; a face-normal heuristic cannot separate bridgeable spans from true overhangs; confirm in slicer preview", s["overhang_area"])
    best, tab = best_orientation(mesh, prof.overhang_angle_deg)
    rep.add(f"{p}orientation", "print", MANUAL, REVIEW,
            f"modelled orientation: overhang {s['overhang_area']:.1f} mm^2, bed contact {s['bed_contact_area']:.1f} mm^2, height {mesh.extents[2]:.1f} mm; "
            f"heuristic best of 6 axis orientations: {best} (overhang {tab[best]['overhang_area']:.1f} mm^2). Strength and finish trade-offs need human judgement.",
            {"best": best, "table": tab})
