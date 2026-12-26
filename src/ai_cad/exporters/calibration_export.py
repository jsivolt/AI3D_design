from __future__ import annotations

from pathlib import Path

from ..models import calibration as cal
from ..utils.log import get_logger
from .io import export_step, export_stl

log = get_logger("calibration")

DESCRIPTIONS = {
    "slot_plate": ("Slot test, plate", "8 through-slots, width = 10.00 + g, depth(thickness direction Y) = 3.00 + g, in a 10 mm tall plate. Etched label = g in hundredths of mm (10 = 0.10)."),
    "slot_tab_strip": ("Slot test, tabs", "8 tabs 10.00 x 3.00 x 8 mm on a 2 mm base strip; each tab is tried in the slot of the same index."),
    "cylinder_hole_plate": ("Round hole test, plate", "8 holes, diameter = 10.00 + g, 5 mm plate."),
    "cylinder_pin_strip": ("Round hole test, pins", "8 pins, diameter 10.00 mm, 8 mm tall, on a 1.5 mm base strip."),
    "screw_hole_plate": ("Screw hole test", "8 holes, diameter = 3.00 + g (M3 nominal major diameter), 6 mm plate."),
    "wall_thickness_test": ("Wall thickness test", "8 free-standing walls 20 mm long, 15 mm high, thickness 0.4 0.6 0.8 1.0 1.2 1.6 2.0 2.4 mm (left to right) on a 1.5 mm base."),
    "sliding_fit_set": ("Sliding fit test", "Rail 10.00 x 6.00 x 120 mm plus 8 loose sliders with a channel (10.00+g) x (6.00+g) x 14 mm long; slider label = g in hundredths of mm. Each slider's channel runs along X and is open on the underside, so the channel roof is a ~10 mm bridge when printed as modelled; slide the rail through the channel."),
}


def generate_calibration(out_dir: str | Path) -> list[Path]:
    out = Path(out_dir)
    out.mkdir(parents=True, exist_ok=True)
    files: list[Path] = []
    models = cal.all_models()
    for name, wp in models.items():
        files.append(export_step(wp, out / f"{name}.step"))
        files.append(export_stl(wp, out / f"{name}.stl"))
    lines = ["# FDM tolerance calibration models - dimension notes", "",
             "**Assumptions (not confirmed):** Bambu Lab P1S, 0.4 mm nozzle, PLA, 0.20 mm layer. Nothing here has been printed or measured yet.", "",
             "Definition: *total clearance* `g` = (hole or slot size) - (mating part size). For round features `g` is on the **diameter** (radial clearance = g/2).", "",
             "Tested g values (mm): " + ", ".join(f"{g:.2f}" for g in cal.CLEARANCES), "",
             "Features are labelled with g in hundredths of mm (e.g. `15` = 0.15 mm). Print flat as modelled (Z up). Do NOT start a print automatically; review in the slicer first.", "",
             "| File | Part | Description | Bounding box (mm) |", "|---|---|---|---|"]
    for name, wp in models.items():
        bb = wp.val().BoundingBox()
        t, d = DESCRIPTIONS[name]
        lines.append(f"| {name}.step/.stl | {t} | {d} | {bb.xlen:.1f} x {bb.ylen:.1f} x {bb.zlen:.1f} |")
    lines += ["", "## Measuring and feedback", "",
              "After printing, record for each g: does the mating part enter freely / snug / not at all, plus caliper measurements of the printed hole or slot (mm) and the printed pin/tab/rail. "
              "Report material, filament brand, nozzle temperature, layer height, speed and print orientation so a material/tolerance database can be built in a later phase."]
    p = out / "calibration_dimensions.md"
    p.write_text("\n".join(lines) + "\n", encoding="utf-8")
    files.append(p)
    return files
