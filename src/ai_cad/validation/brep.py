"""Exact B-rep checks on CadQuery shapes."""
from __future__ import annotations

import cadquery as cq

from ..params import SCREWS, EnclosureConfig
from .result import EXACT, FAIL, MANUAL, PASS, REVIEW, SKIPPED, WARNING, Report

VOL_EPS = 1e-6  # mm^3; common volumes below this count as touching only


def tight_bbox(shape: cq.Shape) -> tuple[list[float], list[float]]:
    """Exact-geometry bounding box (OCC's default box is padded on curved faces by up to ~0.05 mm)."""
    from OCP.Bnd import Bnd_Box
    from OCP.BRepBndLib import BRepBndLib

    box = Bnd_Box()
    BRepBndLib.AddOptimal_s(shape.wrapped, box, False, False)
    x0, y0, z0, x1, y1, z1 = box.Get()
    return [x0, y0, z0], [x1, y1, z1]


def check_shape(rep: Report, shape: cq.Shape, expect_solids: int | None = 1, expect_bbox=None, expect_volume=None, tol=0.01, prefix=""):
    """Validity, solid count, bbox, volume, unexpected internal voids."""
    p = prefix
    if shape.wrapped is None or not list(shape.Faces()):
        rep.add(f"{p}brep_valid", "brep", EXACT, FAIL, "empty shape (no faces)", False)
        rep.add(f"{p}solid_count", "brep", EXACT, FAIL, "no solids (empty shape)", 0)
        return
    valid = bool(shape.isValid())
    rep.add(f"{p}brep_valid", "brep", EXACT, PASS if valid else FAIL, "OCC BRepCheck_Analyzer " + ("valid" if valid else "INVALID"), valid)
    sols = list(shape.Solids())
    n = len(sols)
    if n == 0:
        rep.add(f"{p}solid_count", "brep", EXACT, FAIL, "no solids (empty or shell/face only)", 0)
    elif expect_solids is not None and n != expect_solids:
        rep.add(f"{p}solid_count", "brep", EXACT, FAIL, f"expected {expect_solids} solid(s), found {n}", n)
    else:
        rep.add(f"{p}solid_count", "brep", EXACT, PASS, f"{n} solid(s)", n)
    lo, hi = tight_bbox(shape)
    dims = [h - l for l, h in zip(lo, hi)]
    st = PASS
    msg = f"bbox {dims[0]:.3f} x {dims[1]:.3f} x {dims[2]:.3f} mm"
    if expect_bbox is not None:
        err = max(abs(a - b) for a, b in zip(dims, expect_bbox))
        st = PASS if err <= tol else FAIL
        msg += f" (expected {list(expect_bbox)}, max dev {err:.4f})"
    rep.add(f"{p}bbox", "brep", EXACT, st, msg, {"min": lo, "max": hi, "dims": dims})
    vol = shape.Volume()
    st = PASS if vol > 0 else FAIL
    msg = f"volume {vol:.3f} mm^3"
    if vol > 0 and expect_volume is not None:
        rel = abs(vol - expect_volume) / expect_volume
        st = PASS if rel <= 1e-4 else FAIL
        msg += f" (expected {expect_volume:.3f}, rel dev {rel:.2e})"
    rep.add(f"{p}volume", "brep", EXACT, st, msg, vol)
    voids = sum(max(len(s.Shells()) - 1, 0) for s in sols)
    rep.add(f"{p}internal_voids", "brep", EXACT, PASS if voids == 0 else WARNING,
            "no enclosed internal voids" if voids == 0 else f"{voids} enclosed internal void shell(s) (unexpected unless intended)", voids)


def intersection_volume(a: cq.Shape, b: cq.Shape) -> float:
    try:
        return float(a.intersect(b).Volume())
    except Exception:
        return float("nan")


def check_interference(rep: Report, parts: dict[str, cq.Shape], allowed_pairs=()):
    """Pairwise boolean-common volume. Contact (zero volume) is not interference."""
    names = list(parts)
    for i in range(len(names)):
        for j in range(i + 1, len(names)):
            a, b = names[i], names[j]
            v = intersection_volume(parts[a], parts[b])
            allowed = (a, b) in allowed_pairs or (b, a) in allowed_pairs
            if v != v:
                rep.add(f"interference_{a}_{b}", "assembly", EXACT, REVIEW, "boolean common failed; cannot decide", None)
            elif v > VOL_EPS:
                rep.add(f"interference_{a}_{b}", "assembly", EXACT, PASS if allowed else FAIL,
                        f"intersection volume {v:.4f} mm^3" + (" (allowed)" if allowed else " (UNEXPECTED)"), v)
            else:
                rep.add(f"interference_{a}_{b}", "assembly", EXACT, PASS, "no interference (intersection volume 0)", 0.0)


def min_distance(a: cq.Shape, b: cq.Shape) -> float:
    return float(a.distance(b))


def _slab(z0: float, z1: float, w: float, l: float) -> cq.Shape:
    return cq.Workplane("XY").workplane(offset=z0).rect(w, l).extrude(z1 - z0).val()


def check_enclosure(rep: Report, cfg: EnclosureConfig, base: cq.Shape, lid: cq.Shape, pcb: cq.Shape, min_clear=0.3):
    """Enclosure-specific exact checks. `lid` must be in assembly pose."""
    e, p, f = cfg.enclosure, cfg.pcb, cfg.features
    check_interference(rep, {"base": base, "lid": lid, "pcb": pcb})

    # lateral PCB clearance: slice the base at PCB thickness (excludes standoffs below and lid above)
    big = (e.width_mm + 10, e.length_mm + 10)
    ring = base.intersect(_slab(cfg.pcb_z + 0.05, cfg.pcb_z + p.thickness_mm - 0.05, *big))
    lat = min_distance(pcb, ring)
    rep.add("pcb_lateral_clearance", "assembly", EXACT, PASS if lat >= min_clear else (WARNING if lat > 0 else FAIL),
            f"min PCB-to-wall/boss distance in PCB plane: {lat:.3f} mm (threshold {min_clear})", lat, f">= {min_clear} mm")
    top = min_distance(pcb, lid)
    rep.add("pcb_lid_clearance", "assembly", EXACT, PASS if top >= min_clear else (WARNING if top > 0 else FAIL),
            f"min PCB-to-lid distance: {top:.3f} mm", top, f">= {min_clear} mm")
    seat = cfg.pcb_z - (e.bottom_thickness_mm + cfg.mounting.standoff_height_mm)
    rep.add("pcb_standoff_seating", "assembly", EXACT, PASS if abs(seat) < 1e-9 else FAIL,
            f"PCB underside z={cfg.pcb_z:.3f}, standoff top z={e.bottom_thickness_mm + cfg.mounting.standoff_height_mm:.3f}", cfg.pcb_z)

    # lid lip vs base cavity: exact distance between lip and base in the lip's z range
    z0, z1 = cfg.base_height - e.lid_lip_height_mm + 0.05, cfg.base_height - 0.05
    d = min_distance(lid.intersect(_slab(z0, z1, *big)), base.intersect(_slab(z0, z1, *big)))
    want = e.assembly_clearance_mm
    st = PASS if abs(d - want) < 0.01 else (FAIL if d < want - 0.01 else WARNING)
    rep.add("lid_lip_clearance", "assembly", EXACT, st,
            f"measured lid-lip to base gap {d:.3f} mm (configured assembly_clearance {want:.3f})", d, f"{want} mm")

    # mounting-hole positions: point probes
    pilot, _clr = SCREWS[cfg.mounting.screw_type]
    ok = True
    for (x, y) in cfg.pcb_holes():
        pcb_hole_open = not pcb.isInside(cq.Vector(x, y, cfg.pcb_z + p.thickness_mm / 2))
        pilot_open = not base.isInside(cq.Vector(x, y, cfg.pcb_z - 1.0))
        post_solid = base.isInside(cq.Vector(x + pilot / 2 + 0.5, y, cfg.pcb_z - 1.0))
        ok = ok and pcb_hole_open and pilot_open and post_solid
    rep.add("pcb_mount_hole_alignment", "assembly", EXACT, PASS if ok else FAIL,
            f"4 PCB holes coaxial with {cfg.mounting.screw_type} pilot holes in standoffs (point-probe test)", ok)
    rep.add("mount_hole_vs_real_pcb", "assembly", MANUAL, REVIEW,
            "PCB is a mock; hole pattern must be re-checked against the real board before printing", None)

    if f.screw_mount:
        ok = True
        for (x, y) in cfg.boss_centres():
            ok = ok and not lid.isInside(cq.Vector(x, y, cfg.base_height + e.lid_thickness_mm / 2))
            ok = ok and not base.isInside(cq.Vector(x, y, cfg.base_height - 2))
        rep.add("lid_screw_alignment", "assembly", EXACT, PASS if ok else FAIL, "lid clearance holes coaxial with base boss pilot holes", ok)
    else:
        rep.add("lid_screw_alignment", "assembly", EXACT, SKIPPED, "features.screw_mount disabled")
    if f.usb_opening:
        zc = cfg.pcb_z + p.thickness_mm + f.usb_height_mm / 2
        opened = not base.isInside(cq.Vector(f.usb_x_offset_mm, -e.length_mm / 2 + e.wall_thickness_mm / 2, zc))
        rep.add("usb_opening_present", "features", EXACT, PASS if opened else FAIL, "front-wall opening present at configured position", opened)
        rep.add("usb_opening_vs_real_connector", "features", MANUAL, REVIEW,
                "opening size/position is a placeholder; check against the real connector and PCB", None)
    else:
        rep.add("usb_opening_present", "features", EXACT, SKIPPED, "features.usb_opening disabled")
    if f.ventilation:
        z = cfg.base_height + e.lid_thickness_mm / 2
        ok = all(not lid.isInside(cq.Vector((i - (f.vent_count - 1) / 2) * f.vent_pitch_mm, 0, z)) for i in range(f.vent_count))
        rep.add("vent_slots_present", "features", EXACT, PASS if ok else FAIL, f"{f.vent_count} vent slots open through the lid", ok)
    else:
        rep.add("vent_slots_present", "features", EXACT, SKIPPED, "features.ventilation disabled")
