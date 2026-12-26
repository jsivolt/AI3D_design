"""SDK quickstart: geometry -> features -> assembly -> export -> template -> (optional) offline slice.

Run: .venv/bin/python examples/sdk_quickstart.py [output_dir]
All lengths are millimetres. Parts are centred in XY with their base on z=0 (the primitive default).
"""
from __future__ import annotations

import sys
import tempfile
from pathlib import Path

from ai_cad.assembly import Assembly
from ai_cad.core import Part
from ai_cad.exporters.io import export_step, export_stl
from ai_cad.features import Counterbore, ThroughHole
from ai_cad.geometry import cylinder, rounded_box
from ai_cad.slicer import BambuSlicer, ProfileSet, discover_cli
from ai_cad.templates import generate_design, list_templates

out = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(tempfile.mkdtemp(prefix="ai_cad_quickstart_"))
out.mkdir(parents=True, exist_ok=True)

# 1. Geometry + features. Each feature validates its parameters (ParameterError / GeometryError on bad input).
plate = rounded_box(60, 40, 5, radius=3)
for x, y in [(-20, -10), (20, -10), (-20, 10), (20, 10)]:
    plate = ThroughHole(diameter=3.4, origin=(x, y, 5)).apply(plate)
plate = Counterbore(diameter=3.4, cb_diameter=6.5, cb_depth=2.5, origin=(0, 0, 5)).apply(plate)
print("plate volume mm3:", round(plate.volume, 2), "bbox:", plate.bbox())
native = plate.native  # the underlying cadquery.Workplane for anything the SDK does not wrap

# 2. Export: STEP is the master format, STL is for slicing.
export_step(native, out / "plate.step")
export_stl(native, out / "plate.stl")

# 3. Assembly: the 3.0 mm pin sits in a 3.4 mm hole (0.2 mm radial gap), so no interference is reported.
asm = Assembly()
asm.add(Part("plate", plate))
asm.add(Part("pin", cylinder(3.0, 10)), translation=(20, 10, 2))
print("interference:", asm.interference_matrix())
print("BOM:", asm.bom())

# 4. Templates: registry plus generation (parts, STEP/STL, validation) from a shipped config.
print("templates:", [t.name for t in list_templates()])
cfg = Path(__file__).resolve().parents[1] / "configs" / "mounting_plate.yaml"
res = generate_design(cfg, out / "mounting_plate")
print("template ok:", res.ok, "validation:", res.validation.overall, "timings:", res.timings)

# 5. Offline slicing; never contacts a printer. Skipped when Bambu Studio is not installed.
if discover_cli():
    ps = ProfileSet.from_printerbot()
    r = BambuSlicer().slice(out / "mounting_plate" / "mounting_plate.stl", ps.printer, ps.process, ps.filament, out / "slice")
    print("slice ok:", r.ok, "filament g:", r.filament_g, "time s:", r.time_s)
else:
    print("Bambu Studio CLI not found: slicing skipped")
print("outputs in", out)
