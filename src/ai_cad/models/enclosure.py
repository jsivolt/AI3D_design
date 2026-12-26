"""Parametric electronic enclosure: base, removable lid, mock PCB, assembly.

Coordinates: XY centred on origin, base floor underside at z=0. width -> X, length -> Y.
The USB opening is cut in the front wall (-Y). The lid is built in its *assembly* pose; use
``lid_print_pose`` for the flat-on-bed orientation. The PCB is a MOCK for software validation only.
"""
from __future__ import annotations

import cadquery as cq

from ..params import SCREWS, EnclosureConfig


def _rounded_prism(w: float, l: float, h: float, r: float, z0: float = 0.0) -> cq.Workplane:
    wp = cq.Workplane("XY").workplane(offset=z0).rect(w, l).extrude(h)
    return wp.edges("|Z").fillet(r) if r > 1e-6 else wp


def build_base(cfg: EnclosureConfig) -> cq.Workplane:
    e, m, f = cfg.enclosure, cfg.mounting, cfg.features
    bh = cfg.base_height
    iw, il = cfg.inner
    pilot, _ = SCREWS[m.screw_type]
    body = _rounded_prism(e.width_mm, e.length_mm, bh, e.corner_radius_mm)
    inner_r = max(e.corner_radius_mm - e.wall_thickness_mm, 0.0)
    cavity = _rounded_prism(iw, il, bh - e.bottom_thickness_mm + 1, inner_r, z0=e.bottom_thickness_mm)
    base = body.cut(cavity)

    # PCB standoffs with tap/pilot holes
    pts = cfg.pcb_holes()
    st = (
        cq.Workplane("XY").workplane(offset=e.bottom_thickness_mm - 0.01).pushPoints(pts)
        .circle(m.standoff_diameter_mm / 2).extrude(m.standoff_height_mm + 0.01)
    )
    base = base.union(st)
    pil_depth = m.standoff_height_mm + 0.5 * e.bottom_thickness_mm
    pil = (
        cq.Workplane("XY").workplane(offset=cfg.pcb_z - pil_depth + 0.0).pushPoints(pts)
        .circle(pilot / 2).extrude(pil_depth + 0.01)
    )
    base = base.cut(pil)

    if f.screw_mount:
        # lid screw bosses: full-height columns in the interior corners (PCB can still drop in vertically)
        bc = cfg.boss_centres()
        boss = (
            cq.Workplane("XY").workplane(offset=e.bottom_thickness_mm - 0.01).pushPoints(bc)
            .circle(m.lid_boss_diameter_mm / 2).extrude(bh - e.bottom_thickness_mm + 0.01)
        )
        base = base.union(boss.intersect(body))  # clip to the outer envelope
        depth = min(12.0, bh - e.bottom_thickness_mm - 1)
        hole = cq.Workplane("XY").workplane(offset=bh - depth).pushPoints(bc).circle(pilot / 2).extrude(depth + 0.01)
        base = base.cut(hole)

    if f.usb_opening:
        zc = cfg.pcb_z + cfg.pcb.thickness_mm + f.usb_height_mm / 2
        cut = (
            cq.Workplane("XY").box(f.usb_width_mm, e.wall_thickness_mm * 3, f.usb_height_mm)
            .translate((f.usb_x_offset_mm, -e.length_mm / 2, zc))
        )
        base = base.cut(cut)
    return base


def build_lid(cfg: EnclosureConfig) -> cq.Workplane:
    """Lid in assembly pose: plate on top of the base rim, lip plugs into the cavity."""
    e, m, f = cfg.enclosure, cfg.mounting, cfg.features
    bh = cfg.base_height
    iw, il = cfg.inner
    c = e.assembly_clearance_mm
    plate = _rounded_prism(e.width_mm, e.length_mm, e.lid_thickness_mm, e.corner_radius_mm, z0=bh)
    inner_r = max(e.corner_radius_mm - e.wall_thickness_mm, 0.0)
    lw, ll = iw - 2 * c, il - 2 * c
    lr = max(inner_r - c, 0.0)
    lip_out = _rounded_prism(lw, ll, e.lid_lip_height_mm + 0.01, lr, z0=bh - e.lid_lip_height_mm)
    t = e.lid_lip_thickness_mm
    lip_in = _rounded_prism(lw - 2 * t, ll - 2 * t, e.lid_lip_height_mm + 0.02, max(lr - t, 0), z0=bh - e.lid_lip_height_mm - 0.005)
    lid = plate.union(lip_out.cut(lip_in))
    _, clr = SCREWS[m.screw_type]
    if f.screw_mount:
        bc = cfg.boss_centres()
        notch = (
            cq.Workplane("XY").workplane(offset=bh - e.lid_lip_height_mm - 0.1).pushPoints(bc)
            .circle(m.lid_boss_diameter_mm / 2 + c).extrude(e.lid_lip_height_mm + 0.1)
        )
        lid = lid.cut(notch)
        thru = cq.Workplane("XY").workplane(offset=bh - 0.1).pushPoints(bc).circle(clr / 2).extrude(e.lid_thickness_mm + 0.2)
        lid = lid.cut(thru)
    if f.ventilation:
        xs = [(i - (f.vent_count - 1) / 2) * f.vent_pitch_mm for i in range(f.vent_count)]
        slots = (
            cq.Workplane("XY").workplane(offset=bh - 0.1).pushPoints([(x, 0) for x in xs])
            .slot2D(f.vent_slot_length_mm, f.vent_slot_width_mm, 90).extrude(e.lid_thickness_mm + 0.2)
        )
        lid = lid.cut(slots)
    return lid


def lid_print_pose(cfg: EnclosureConfig, lid: cq.Workplane) -> cq.Workplane:
    """Flip so the lid plate lies on the bed (z=0) with the lip pointing up."""
    top = cfg.enclosure.height_mm
    return lid.rotate((0, 0, 0), (1, 0, 0), 180).translate((0, 0, top))


def build_pcb_mock(cfg: EnclosureConfig) -> cq.Workplane:
    p = cfg.pcb
    pcb = cq.Workplane("XY").workplane(offset=cfg.pcb_z).rect(p.width_mm, p.length_mm).extrude(p.thickness_mm)
    _, _ = SCREWS[cfg.mounting.screw_type]
    pcb = pcb.cut(
        cq.Workplane("XY").workplane(offset=cfg.pcb_z - 0.1).pushPoints(cfg.pcb_holes())
        .circle(3.2 / 2).extrude(p.thickness_mm + 0.2)
    )
    return pcb


def build_assembly(cfg: EnclosureConfig, base=None, lid=None, pcb=None) -> cq.Assembly:
    base = base if base is not None else build_base(cfg)
    lid = lid if lid is not None else build_lid(cfg)
    pcb = pcb if pcb is not None else build_pcb_mock(cfg)
    asm = cq.Assembly(name="enclosure_assembly")
    asm.add(base, name="base", color=cq.Color(0.2, 0.5, 0.8, 1))
    asm.add(pcb, name="pcb_mock", color=cq.Color(0.1, 0.6, 0.2, 1))
    asm.add(lid, name="lid", color=cq.Color(0.9, 0.6, 0.2, 1))
    return asm


def exploded_parts(cfg: EnclosureConfig, base, lid, pcb, gap: float = 25.0):
    """Parts translated along +Z for an exploded view."""
    return {
        "base": base,
        "pcb_mock": pcb.translate((0, 0, gap)),
        "lid": lid.translate((0, 0, 2 * gap + 10)),
    }
