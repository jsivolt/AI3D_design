"""Analytic test solids for validating the analysis engines (Phase C). Each builder returns (cq.Workplane, expected dict)."""
from __future__ import annotations

import cadquery as cq


def uniform_shell(t: float = 2.0):
    w = cq.Workplane("XY").box(60, 40, 30).faces(">Z").shell(-t)
    return w, {"min_wall": t, "note": f"closed-bottom open-top box, all walls {t} mm"}


def stepped_plate(steps=(0.4, 0.8, 1.2, 1.6, 2.0, 2.4), step_w: float = 10.0, depth: float = 30.0):
    w = None
    for i, t in enumerate(steps):
        b = cq.Workplane("XY").box(step_w, depth, t, centered=(False, True, False)).translate((i * step_w, 0, 0))
        w = b if w is None else w.union(b)
    return w, {"min_wall": min(steps), "steps": list(steps), "step_w": step_w}


def local_thin_floor(plate_t: float = 3.0, floor: float = 0.3):
    w = cq.Workplane("XY").box(40, 40, plate_t).faces(">Z").workplane().rect(10, 10).cutBlind(-(plate_t - floor))
    return w, {"min_wall": floor, "location": (0.0, 0.0, floor), "note": f"10x10 pocket leaves a {floor} mm floor"}


def plate_with_holes(edge_margin: float = 0.5, d: float = 4.0):
    w = cq.Workplane("XY").box(50, 30, 3, centered=(False, True, False))
    w = w.faces(">Z").workplane().pushPoints([(edge_margin + d / 2, 0), (30, 0)]).hole(d)
    return w, {"min_wall": edge_margin, "location": (edge_margin / 2, 0.0, 1.5), "note": f"hole {d} mm dia, {edge_margin} mm from the plate edge"}


def thin_tube(od: float = 20.0, wall: float = 0.8, length: float = 30.0):
    w = cq.Workplane("XY").circle(od / 2).circle(od / 2 - wall).extrude(length)
    return w, {"min_wall": wall, "note": f"tube OD {od}, wall {wall}"}


def wedge(t0: float = 0.4, t1: float = 2.4, length: float = 40.0, width: float = 20.0):
    prof = cq.Workplane("XZ").polyline([(0, 0), (length, 0), (length, t1), (0, t0)]).close().extrude(width / 2, both=True)
    return prof, {"min_wall": t0, "note": f"wedge {t0}->{t1} mm over {length} mm (perpendicular thickness slightly below vertical thickness)",
                  "slope_cos": length / (length ** 2 + (t1 - t0) ** 2) ** 0.5}


def knife_edge(width: float = 10.0, height: float = 10.0, length: float = 30.0):
    prof = cq.Workplane("XZ").polyline([(0, 0), (width, 0), (width / 2, height)]).close().extrude(length / 2, both=True)
    return prof, {"min_wall": 0.0, "note": "triangular prism: ridge tip thickness -> 0 (real sharp edge)"}


def rib_on_plate(rib_t: float = 0.6, plate_t: float = 2.0):
    p = cq.Workplane("XY").box(50, 30, plate_t, centered=(True, True, False))
    r = cq.Workplane("XY").box(rib_t, 30, 10, centered=(True, True, False)).translate((0, 0, plate_t))
    return p.union(r), {"min_wall": rib_t, "note": f"{rib_t} mm rib on a {plate_t} mm plate"}


def standoff_thin_wall(od: float = 6.0, hole: float = 5.0, h: float = 6.0):
    base = cq.Workplane("XY").box(30, 30, 2, centered=(True, True, False))
    s = cq.Workplane("XY").workplane(offset=2).circle(od / 2).extrude(h)
    w = base.union(s).faces(">Z").workplane().hole(hole, h)
    return w, {"min_wall": (od - hole) / 2, "note": f"standoff OD {od} with {hole} mm bore: wall {(od - hole) / 2} mm"}


ALL = {"uniform_shell": uniform_shell, "stepped_plate": stepped_plate, "local_thin_floor": local_thin_floor, "plate_with_holes": plate_with_holes,
       "thin_tube": thin_tube, "wedge": wedge, "knife_edge": knife_edge, "rib_on_plate": rib_on_plate, "standoff_thin_wall": standoff_thin_wall}
