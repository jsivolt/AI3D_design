"""Phase A7 (part 2): parse offline Bambu Studio slicing results (read-only; never talks to a printer)."""
from __future__ import annotations

import json
import re
import sys
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SL = ROOT / "outputs" / "slicer"
EXPECT = {"base": (60.0, 80.0, 28.0), "lid": (60.0, 80.0, 5.0), "base_support": (60.0, 80.0, 28.0)}


def parse_gcode(gcode: str, expect):
    layers, z, ext = {}, 0.0, {}
    x = y = None
    types = {}
    cur = None
    e_abs = True
    for line in gcode.splitlines():
        if line.startswith("; FEATURE:"):
            cur = line[10:].strip()
            types.setdefault(cur, 0)
        elif line.startswith("G1 ") or line.startswith("G0 "):
            m = dict(re.findall(r"([XYZE])(-?[\d.]+)", line))
            if "Z" in m:
                z = float(m["Z"])
            if "X" in m:
                x = float(m["X"])
            if "Y" in m:
                y = float(m["Y"])
            if "E" in m and float(m["E"]) > 0 and x is not None and y is not None and cur:
                types[cur] += 1
                ext.setdefault(cur, [x, y, x, y, z, z])
                b = ext[cur]
                b[0], b[1], b[2], b[3] = min(b[0], x), min(b[1], y), max(b[2], x), max(b[3], y)
                b[4], b[5] = min(b[4], z), max(b[5], z)
    return types, ext


def main():
    out = {}
    for name, exp in EXPECT.items():
        d = SL / name
        if not d.is_dir():
            continue
        res = json.loads((d / "result.json").read_text())
        plate = res["sliced_plates"][0]
        fil = plate["filaments"][0]
        g = zipfile.ZipFile(d / f"{name}.3mf")
        names = g.namelist()
        gcode = (d / "plate_1.gcode").read_text(errors="ignore")
        header = "\n".join(gcode.splitlines()[:400])
        types, ext = parse_gcode(gcode, exp)
        settings = {}
        cfg_name = next((n for n in names if n.endswith("project_settings.config")), None)
        if cfg_name:
            cfg = json.loads(g.read(cfg_name))
            for k in ("enable_support", "support_type", "layer_height", "nozzle_diameter", "printable_area", "printable_height",
                      "sparse_infill_density", "wall_loops", "brim_type", "curr_bed_type", "printer_model", "filament_type",
                      "print_settings_id", "printer_settings_id", "filament_settings_id", "initial_layer_print_height"):
                settings[k] = cfg.get(k)
        wall = ext.get("Outer wall")
        res_dims = None
        if wall:
            res_dims = [round(wall[2] - wall[0], 3), round(wall[3] - wall[1], 3), round(wall[5] - wall[4], 3)]
        m = re.search(r"total filament length \[mm\] : ([\d.]+)", header)
        w = re.search(r"total filament weight \[g\] : ([\d.]+)", header)
        t = re.search(r"model printing time: ([^;]+); total estimated time: ([^\n]+)", header)
        out[name] = {
            "return_code": res["return_code"], "error_string": res["error_string"],
            "estimated_time_s": plate.get("total_predication"), "main_predication_s": plate.get("main_predication"),
            "filament_g": fil["total_used_g"], "filament_len_mm": float(m.group(1)) if m else None,
            "support_gcode_extrusion_moves": types.get("Support", 0) + types.get("Support interface", 0),
            "extrusion_moves_by_type": types, "has_support_type": any(k.startswith("Support") for k in types),
            "gcode_outer_wall_extents_mm": res_dims, "expected_mm": list(exp),
            "gcode_header_time": t.groups() if t else None,
            "settings": settings, "zip_members": [n for n in names][:20],
            "generate_support_material_time_s": plate.get("generate_support_material_time"),
            "triangle_count": plate.get("triangle_count"), "layer_height": res.get("layer_height"),
        }
    (ROOT / "outputs" / "a7_slicer_results.json").write_text(json.dumps(out, indent=2, default=str))
    print(json.dumps(out, indent=2, default=str))


if __name__ == "__main__":
    main()
