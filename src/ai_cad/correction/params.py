"""Which template parameters may be changed automatically and what each one means. A suggestion can only carry a patch for a
parameter listed here; everything else is advisory text. Paths are the dotted names used by design.yaml overrides."""
from __future__ import annotations

TEMPLATE_PARAMS: dict[str, dict[str, list[str]]] = {
    "electronic_enclosure": {"wall": ["enclosure.wall_thickness_mm", "enclosure.bottom_thickness_mm", "enclosure.lid_thickness_mm"],
                             "clearance": ["enclosure.assembly_clearance_mm"], "standoff": ["mounting.standoff_diameter_mm", "mounting.lid_boss_diameter_mm"]},
    "mounting_plate": {"wall": ["thickness"], "hole": ["hole_diameter"]},
    "l_bracket": {"wall": ["thickness"], "hole": ["hole_diameter"], "edge": ["hole_edge_distance"]},
    "u_bracket": {"wall": ["thickness"], "hole": ["hole_diameter"]},
    "spacer": {"hole": ["inner_diameter"]},
    "cable_clip": {"wall": ["wall", "base_thickness"], "clearance": ["cable_clearance"], "hole": ["screw_hole_diameter"]},
    "adjustable_support": {"wall": ["plate_thickness", "post_thickness"]},
    "ventilation_panel": {"wall": ["thickness"], "hole": ["mount_hole_diameter"]},
    "pcb_holder": {"wall": ["base_thickness"], "clearance": ["guide_clearance"], "standoff": ["standoff_diameter"], "hole": ["pilot_hole_diameter"]},
}


def allowed(template: str) -> set[str]:
    return {p for v in TEMPLATE_PARAMS.get(template, {}).values() for p in v}


def get_path(params: dict, path: str):
    cur = params
    for k in path.split("."):
        if not isinstance(cur, dict) or k not in cur:
            raise KeyError(path)
        cur = cur[k]
    return cur
