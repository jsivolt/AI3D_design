"""Phase A3 reference models built from CadQuery primitives."""
from __future__ import annotations

import cadquery as cq


def cube(size: float = 20.0) -> cq.Workplane:
    return cq.Workplane("XY").box(size, size, size, centered=(True, True, False))


def plate_with_holes(w=60.0, l=40.0, t=5.0, hole_d=6.0, inset=8.0) -> cq.Workplane:
    """Mechanical plate with four through holes (cboreHole-free, plain `hole`)."""
    return (
        cq.Workplane("XY").box(w, l, t, centered=(True, True, False))
        .faces(">Z").workplane()
        .rect(w - 2 * inset, l - 2 * inset, forConstruction=True).vertices()
        .hole(hole_d)
    )


def filleted_block(w=40.0, l=30.0, h=20.0, fillet=4.0, chamfer=2.0) -> cq.Workplane:
    """Block with filleted vertical edges and chamfered top edges."""
    return (
        cq.Workplane("XY").box(w, l, h, centered=(True, True, False))
        .edges("|Z").fillet(fillet)
        .faces(">Z").edges().chamfer(chamfer)
    )


def hollow_box(w=40.0, l=30.0, h=25.0, wall=2.0) -> cq.Workplane:
    """Open-top hollow box via Shell."""
    return cq.Workplane("XY").box(w, l, h, centered=(True, True, False)).faces(">Z").shell(-wall)


def base_with_standoffs(w=60.0, l=40.0, t=3.0, standoff_d=6.0, standoff_h=8.0, hole_d=2.5, inset=7.0) -> cq.Workplane:
    """Base plate (union) with four screw posts (cut: pilot holes)."""
    pts = [(sx * (w / 2 - inset), sy * (l / 2 - inset)) for sx in (-1, 1) for sy in (-1, 1)]
    base = cq.Workplane("XY").box(w, l, t, centered=(True, True, False))
    posts = cq.Workplane("XY").workplane(offset=t).pushPoints(pts).circle(standoff_d / 2).extrude(standoff_h)
    solid = base.union(posts)
    holes = cq.Workplane("XY").workplane(offset=t).pushPoints(pts).circle(hole_d / 2).extrude(standoff_h)
    return solid.cut(holes)


def assembly_pair(clearance: float = 0.2):
    """Two separate parts with an explicit mate: a pegged block (A) and a plate with a socket (B).

    A: 20x20x10 block with a 10 mm diameter peg, 8 mm long, on top.
    B: 40x40x10 plate with a (10 + clearance) mm diameter, 8 mm deep blind socket.
    Assembled: B sits under A so peg enters socket; faces touch (A.bottom == B.top is replaced by peg engagement).
    Returns (part_a, part_b, assembly).
    """
    peg_d, peg_l = 10.0, 8.0
    a = (
        cq.Workplane("XY").box(20, 20, 10, centered=(True, True, False))
        .faces(">Z").workplane().circle(peg_d / 2).extrude(peg_l)
    )
    b = (
        cq.Workplane("XY").box(40, 40, 10, centered=(True, True, False))
        .faces(">Z").workplane().hole(peg_d + clearance, peg_l)
    )
    # A is flipped (peg down) and lowered into B's socket; block underside rests on B's top face.
    a_pose = a.rotate((0, 0, 0), (1, 0, 0), 180).translate((0, 0, 10 + 10))
    asm = cq.Assembly(name="peg_socket")
    asm.add(b, name="socket_plate", color=cq.Color(0.6, 0.6, 0.9, 1))
    asm.add(a_pose, name="peg_block", color=cq.Color(0.9, 0.5, 0.3, 1))
    return a_pose, b, asm
