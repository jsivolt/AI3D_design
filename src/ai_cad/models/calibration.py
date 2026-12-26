"""FDM tolerance calibration models (Phase A6).

"Total clearance" g = (hole/slot size) - (mating part size). For round features g is on the DIAMETER.
Nozzle 0.4 mm is an initial ASSUMPTION, not a confirmed printer configuration.
"""
from __future__ import annotations

import cadquery as cq

CLEARANCES = [0.10, 0.15, 0.20, 0.25, 0.30, 0.35, 0.40, 0.50]
WALL_THICKNESSES = [0.4, 0.6, 0.8, 1.0, 1.2, 1.6, 2.0, 2.4]
NOMINAL_NOZZLE_MM = 0.4  # assumption


def _tag(g: float) -> str:
    return f"{int(round(g * 100)):02d}"  # 0.15 -> "15" (hundredths of mm)


def _row_x(n: int, pitch: float) -> list[float]:
    return [(i - (n - 1) / 2) * pitch for i in range(n)]


def slot_test(tab_w=10.0, tab_t=3.0, depth=10.0, pitch=18.0, clearances=CLEARANCES):
    """Slot plate: slots of width tab_w+g. Tab strip: matching tabs of width tab_w (print both)."""
    n = len(clearances)
    L = n * pitch + 6
    xs = _row_x(n, pitch)
    plate = _slot_plate(xs, clearances, L, depth, tab_w, tab_t)
    strip = cq.Workplane("XY").box(L, 6, 2, centered=(True, True, False))
    for x in xs:
        strip = strip.union(cq.Workplane("XY").box(tab_w, tab_t, depth - 2, centered=(True, True, False)).translate((x, 0, 2)))
    return {"slot_plate": plate, "tab_strip": strip}


def _slot_plate(xs, clearances, L, depth, tab_w, tab_t):
    plate = cq.Workplane("XY").box(L, 24, depth, centered=(True, True, False))
    for x, g in zip(xs, clearances):
        slot = cq.Workplane("XY").box(tab_w + g, tab_t + g, depth + 2, centered=(True, True, False)).translate((x, 2, -1))
        plate = plate.cut(slot)
        lbl = cq.Workplane("XY").workplane(offset=depth - 0.4).center(x, -8).text(_tag(g), 3.0, 0.5, combine=False, halign="center", valign="center")
        plate = plate.cut(lbl)
    return plate


def cylinder_hole_test(nominal=10.0, thickness=5.0, pitch=16.0, clearances=CLEARANCES):
    """Plate with holes of diameter nominal+g, plus a 10 mm pin strip (8 pins, h=10)."""
    n = len(clearances)
    L = n * pitch + 4
    xs = _row_x(n, pitch)
    plate = cq.Workplane("XY").box(L, 20, thickness, centered=(True, True, False))
    for x, g in zip(xs, clearances):
        plate = plate.cut(cq.Workplane("XY").workplane(offset=-1).center(x, 2).circle((nominal + g) / 2).extrude(thickness + 2))
        plate = plate.cut(cq.Workplane("XY").workplane(offset=thickness - 0.4).center(x, -7.5).text(_tag(g), 3.0, 0.5, combine=False, halign="center", valign="center"))
    pins = cq.Workplane("XY").box(L, 8, 1.5, centered=(True, True, False))
    for x in xs:
        pins = pins.union(cq.Workplane("XY").workplane(offset=1.5).center(x, 0).circle(nominal / 2).extrude(thickness + 3))
    return {"hole_plate": plate, "pin_strip": pins}


def screw_hole_test(screw_d=3.0, thickness=6.0, pitch=12.0, clearances=CLEARANCES):
    """Plate with hole diameters screw_d+g (M3 nominal 3.0 mm)."""
    n = len(clearances)
    L = n * pitch + 4
    xs = _row_x(n, pitch)
    plate = cq.Workplane("XY").box(L, 16, thickness, centered=(True, True, False))
    for x, g in zip(xs, clearances):
        plate = plate.cut(cq.Workplane("XY").workplane(offset=-1).center(x, 2).circle((screw_d + g) / 2).extrude(thickness + 2))
        plate = plate.cut(cq.Workplane("XY").workplane(offset=thickness - 0.4).center(x, -5).text(_tag(g), 3.0, 0.5, combine=False, halign="center", valign="center"))
    return {"screw_hole_plate": plate}


def wall_thickness_test(thicknesses=WALL_THICKNESSES, height=15.0, length=20.0, gap=4.0):
    """Row of free-standing thin walls on a 1.5 mm base, thickness in mm."""
    total = sum(thicknesses) + gap * (len(thicknesses) + 1)
    base = cq.Workplane("XY").box(total, length + 8, 1.5, centered=(False, True, False))
    x = gap
    for t in thicknesses:
        base = base.union(cq.Workplane("XY").box(t, length, height, centered=(False, True, False)).translate((x, 0, 1.5 - 0.01)))
        x += t + gap
    base = base.translate((-total / 2, 0, 0))
    return {"wall_test": base}


def sliding_fit_test(rail_w=10.0, rail_h=6.0, slider_len=14.0, wall=3.0, clearances=CLEARANCES):
    """Rail (rail_w x rail_h x 120) and 8 separate sliders with a rectangular channel of (rail_w+g) x (rail_h+g)."""
    n = len(clearances)
    rail = cq.Workplane("XY").box(120, rail_w, rail_h, centered=(True, True, False))
    sliders = {}
    for i, g in enumerate(clearances):
        ow, oh = rail_w + g + 2 * wall, rail_h + g + wall
        s = cq.Workplane("XY").box(slider_len, ow, oh, centered=(True, True, False))
        s = s.cut(cq.Workplane("XY").box(slider_len + 2, rail_w + g, rail_h + g, centered=(True, True, False)).translate((0, 0, -0.01)))
        # print orientation: channel opening faces the bed? keep channel axis along X, open bottom (needs bridging-free: bottom open)
        s = s.cut(cq.Workplane("XY").workplane(offset=oh - 0.4).text(_tag(g), 3.0, 0.5, combine=False, halign="center", valign="center").translate((0, 0, 0)))
        sliders[f"slider_{_tag(g)}"] = s
    return {"rail": rail, **sliders}


def sliders_layout(sliders: dict, cols=4, pitch_x=22.0, pitch_y=28.0, y0=20.0):
    """Arrange sliders in a grid beside the rail (single print plate)."""
    out = []
    for i, (k, s) in enumerate(sliders.items()):
        r, c = divmod(i, cols)
        out.append(s.translate(((c - (cols - 1) / 2) * pitch_x, y0 + r * pitch_y, 0)))
    return out


def all_models():
    """name -> (Workplane|Compound builder result, description)."""
    sl = slot_test()
    cy = cylinder_hole_test()
    sc = screw_hole_test()
    wl = wall_thickness_test()
    sd = sliding_fit_test()
    rail = sd["rail"]
    sliders = {k: v for k, v in sd.items() if k != "rail"}
    plate = cq.Workplane("XY").add(cq.Compound.makeCompound([rail.val()] + [w.val() for w in sliders_layout(sliders)]))
    return {
        "slot_plate": sl["slot_plate"], "slot_tab_strip": sl["tab_strip"],
        "cylinder_hole_plate": cy["hole_plate"], "cylinder_pin_strip": cy["pin_strip"],
        "screw_hole_plate": sc["screw_hole_plate"],
        "wall_thickness_test": wl["wall_test"],
        "sliding_fit_set": plate,
    }
