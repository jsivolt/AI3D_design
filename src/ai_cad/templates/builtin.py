"""Built-in design templates (9). Dimensions in defaults are SAMPLE values, not dimensions of any real hardware."""
from __future__ import annotations

import math
from typing import Any

import cadquery as cq
from pydantic import model_validator

from ..assembly import Assembly, Placement
from ..core.geometry import Geometry
from ..core.types import Frame, Part
from ..errors import ConfigError
from ..features import (CircularPattern, Counterbore, Fillet, LinearPattern, Rib, Slot, ThroughHole,  # noqa: F401
                        VentilationPattern, apply_all)
from ..geometry import box, cylinder, polygon_extrusion, regular_polygon, rounded_box, tube
from ..params import EnclosureConfig
from ..schemas.params import P, ParamModel
from .base import Template, TemplateOutput, register

MIN_WALL = 0.8  # two 0.4 mm perimeters; a software default, not a verified printer capability


def _pt(g: Geometry, name: str, **kw) -> Part:
    return Part(name, g, **kw)


def _single(part: Part, notes=None) -> TemplateOutput:
    a = Assembly(part.name)
    a.add(part)
    return TemplateOutput({part.name: part}, a, notes or [])


# =========================================================================== 1. electronic enclosure (Phase A implementation reused)
@register
class ElectronicEnclosure(Template):
    name = "electronic_enclosure"
    title = "Electronic Enclosure"
    description = "Two-part box (base + removable lid) with PCB standoffs, USB opening, vents and screw bosses. Reuses the Phase A model."
    params_model = EnclosureConfig  # type: ignore[assignment]
    notes = "PCB is a mock board; all dimensions are sample values, not real hardware dimensions."

    def build(self, params: EnclosureConfig) -> TemplateOutput:
        from ..models.enclosure import build_base, build_lid, build_pcb_mock, lid_print_pose
        base, lid, pcb = build_base(params), build_lid(params), build_pcb_mock(params)
        top = params.base_height
        parts = {
            "base": Part("base", Geometry(base), frames={"lid_seat": Frame((0, 0, top), (1, 0, 0), (0, 0, 1))}, ref_points={"origin": (0, 0, 0)}),
            "lid": Part("lid", Geometry(lid), print_geometry=Geometry(lid_print_pose(params, lid))),
            "pcb_mock": Part("pcb_mock", Geometry(pcb), metadata={"kind": "mock", "note": "mock PCB, software validation only"}),
        }
        asm = Assembly("enclosure_assembly")
        for n in ("base", "pcb_mock", "lid"):
            asm.add(parts[n])
        asm.constrain("no_interference", "base", "lid")
        asm.constrain("no_interference", "base", "pcb_mock")
        asm.constrain("no_interference", "lid", "pcb_mock")
        return TemplateOutput(parts, asm, ["PCB is a mock board"])

    def export(self, out, params, out_dir):
        from ..exporters.enclosure_export import generate_enclosure
        return generate_enclosure(params, out_dir)


# =========================================================================== 2. mounting plate
class MountingPlateParams(ParamModel):
    width: float = P(80, "Plate size along X", ge=10, le=250)
    length: float = P(100, "Plate size along Y", ge=10, le=250)
    thickness: float = P(4, "Plate thickness", ge=1, le=30)
    corner_radius: float = P(3, "Radius of the four vertical corner edges", ge=0.5, le=50)
    hole_diameter: float = P(3.4, "Diameter of the four mounting holes (3.4 = M3 clearance, nominal)", ge=1, le=20)
    hole_spacing_x: float = P(60, "Hole centre distance along X", gt=0)
    hole_spacing_y: float = P(80, "Hole centre distance along Y", gt=0)

    @model_validator(mode="after")
    def _chk(self):
        if self.corner_radius >= min(self.width, self.length) / 2:
            raise ValueError("corner_radius must be smaller than half the smaller plate dimension")
        for s, dim, ax in ((self.hole_spacing_x, self.width, "x"), (self.hole_spacing_y, self.length, "y")):
            edge = (dim - s) / 2 - self.hole_diameter / 2
            if edge < max(1.5, self.hole_diameter * 0.5):
                raise ValueError(f"holes too close to the plate edge along {ax}: only {edge:.2f} mm of material left")
        if self.hole_spacing_x <= self.hole_diameter or self.hole_spacing_y <= self.hole_diameter:
            raise ValueError("hole spacing must exceed hole diameter")
        return self


@register
class MountingPlate(Template):
    name = "mounting_plate"
    title = "Mounting Plate"
    description = "Rounded rectangular plate with four through holes on a rectangular pattern."
    params_model = MountingPlateParams

    def build(self, p: MountingPlateParams) -> TemplateOutput:
        g = rounded_box(p.width, p.length, p.thickness, p.corner_radius)
        pts = [(sx * p.hole_spacing_x / 2, sy * p.hole_spacing_y / 2) for sx in (-1, 1) for sy in (-1, 1)]
        g = apply_all(g, [ThroughHole(p.hole_diameter, (x, y, p.thickness)) for x, y in pts])
        part = _pt(g, "mounting_plate", frames={"top": Frame((0, 0, p.thickness), (1, 0, 0), (0, 0, 1)), "bottom": Frame((0, 0, 0), (1, 0, 0), (0, 0, -1))},
                   ref_points={f"hole_{i + 1}": (x, y, p.thickness) for i, (x, y) in enumerate(pts)})
        return _single(part)


# =========================================================================== 3. L bracket
class LBracketParams(ParamModel):
    horizontal_length: float = P(40, "Length of the horizontal leg (outer)", ge=10, le=200)
    vertical_height: float = P(30, "Height of the vertical leg (outer)", ge=10, le=200)
    width: float = P(25, "Bracket width (extrusion along Y)", ge=5, le=100)
    thickness: float = P(3, "Leg thickness", ge=1.2, le=15)
    inner_radius: float = P(2, "Inner corner fillet radius (0 = sharp)", ge=0, le=20)
    hole_diameter: float = P(4, "Diameter of the screw hole in each leg", ge=1.5, le=12)
    hole_edge_distance: float = P(10, "Hole centre distance from the free end of each leg", ge=3)
    gusset: bool = P(False, "Add a triangular gusset in the inside corner", unit="")
    gusset_size: float = P(12, "Gusset leg length", ge=3)
    gusset_thickness: float = P(3, "Gusset thickness", ge=1.2)

    @model_validator(mode="after")
    def _chk(self):
        t, d = self.thickness, self.hole_diameter
        if self.horizontal_length <= t + d + 2 or self.vertical_height <= t + d + 2:
            raise ValueError("legs are too short for the hole")
        if self.hole_edge_distance < d:
            raise ValueError("hole_edge_distance must be >= hole_diameter")
        if self.hole_edge_distance + d / 2 > min(self.horizontal_length, self.vertical_height) - t - 0.5:
            raise ValueError("hole_edge_distance places the hole into the bend region")
        if self.width < d + 2 * 1.5:
            raise ValueError("width too small for the hole (needs 1.5 mm of material each side)")
        if self.inner_radius > min(self.horizontal_length, self.vertical_height) - t:
            raise ValueError("inner_radius too large")
        if self.gusset:
            if self.gusset_thickness > self.width:
                raise ValueError("gusset_thickness exceeds width")
            if self.gusset_size > min(self.horizontal_length - self.hole_edge_distance - d / 2, self.vertical_height - self.hole_edge_distance - d / 2) - t - 0.5:
                raise ValueError("gusset would run into the screw holes; reduce gusset_size")
        return self


def _xz_prism(points: list[tuple[float, float]], depth: float) -> cq.Workplane:
    """Polygon in the XZ plane, centred on Y (width `depth`)."""
    return cq.Workplane("XZ").polyline(points).close().extrude(depth / 2, both=True)


@register
class LBracket(Template):
    name = "l_bracket"
    title = "L-Bracket"
    description = "Right-angle bracket with a screw hole in each leg, optional inner fillet and gusset."
    params_model = LBracketParams

    def build(self, p: LBracketParams) -> TemplateOutput:
        t, Lh, Lv = p.thickness, p.horizontal_length, p.vertical_height
        wp = _xz_prism([(0, 0), (Lh, 0), (Lh, t), (t, t), (t, Lv), (0, Lv)], p.width)
        if p.inner_radius > 0:
            wp = wp.edges(cq.selectors.NearestToPointSelector((t, 0, t))).fillet(p.inner_radius)
        g = Geometry(wp)
        if p.gusset:
            gs = p.gusset_size + p.inner_radius
            g = g.union(Geometry(_xz_prism([(t - 0.5, t - 0.5), (t + gs, t - 0.5), (t - 0.5, t + gs)], p.gusset_thickness)))
        g = ThroughHole(p.hole_diameter, (Lh - p.hole_edge_distance, 0, t)).apply(g)
        g = ThroughHole(p.hole_diameter, (t, 0, Lv - p.hole_edge_distance), (-1, 0, 0)).apply(g)
        # print pose: horizontal leg flat on the bed, as modelled
        part = _pt(g, "l_bracket", frames={"horizontal_bottom": Frame((0, 0, 0), (1, 0, 0), (0, 0, -1)), "vertical_back": Frame((0, 0, 0), (0, 1, 0), (-1, 0, 0))},
                   ref_points={"corner": (0, 0, 0)})
        return _single(part)


# =========================================================================== 4. U bracket
class UBracketParams(ParamModel):
    inner_width: float = P(40, "Clear distance between the legs", ge=5, le=200)
    leg_height: float = P(30, "Overall height (outer)", ge=8, le=200)
    depth: float = P(20, "Extrusion depth along Y", ge=5, le=100)
    thickness: float = P(3, "Wall thickness", ge=1.2, le=15)
    hole_diameter: float = P(4, "Hole diameter (base and legs)", ge=1.5, le=12)
    leg_holes: bool = P(True, "Drill a cross hole through both legs", unit="")

    @model_validator(mode="after")
    def _chk(self):
        d, t = self.hole_diameter, self.thickness
        if self.depth < d + 3:
            raise ValueError("depth too small for the holes")
        if self.inner_width < d + 3:
            raise ValueError("inner_width too small for the base hole")
        if self.leg_holes and self.leg_height - t < d + 3:
            raise ValueError("legs are too short for the cross hole")
        return self


@register
class UBracket(Template):
    name = "u_bracket"
    title = "U-Bracket"
    description = "U-channel bracket with a base hole and optional cross hole through both legs."
    params_model = UBracketParams

    def build(self, p: UBracketParams) -> TemplateOutput:
        t, W, H = p.thickness, p.inner_width + 2 * p.thickness, p.leg_height
        a = W / 2
        wp = _xz_prism([(-a, 0), (a, 0), (a, H), (a - t, H), (a - t, t), (-a + t, t), (-a + t, H), (-a, H)], p.depth)
        g = ThroughHole(p.hole_diameter, (0, 0, t)).apply(Geometry(wp))
        if p.leg_holes:
            g = ThroughHole(p.hole_diameter, (a + 1, 0, t + (H - t) / 2), (-1, 0, 0)).apply(g)
        part = _pt(g, "u_bracket", frames={"base_inner": Frame((0, 0, t), (1, 0, 0), (0, 0, 1))}, ref_points={"base_center": (0, 0, 0)})
        return _single(part)


# =========================================================================== 5. spacer
class SpacerParams(ParamModel):
    outer_diameter: float = P(8, "Outer diameter (across flats when hex=true)", ge=3, le=100)
    inner_diameter: float = P(3.4, "Bore diameter", ge=0.5, le=90)
    height: float = P(10, "Height", ge=0.5, le=200)
    hex: bool = P(False, "Hexagonal outside", unit="")

    @model_validator(mode="after")
    def _chk(self):
        if (self.outer_diameter - self.inner_diameter) / 2 < MIN_WALL:
            raise ValueError(f"wall thickness (outer-inner)/2 must be >= {MIN_WALL} mm")
        return self


@register
class Spacer(Template):
    name = "spacer"
    title = "Spacer"
    description = "Round or hexagonal spacer with a through bore."
    params_model = SpacerParams

    def build(self, p: SpacerParams) -> TemplateOutput:
        if p.hex:
            g = regular_polygon(6, p.outer_diameter / math.cos(math.radians(30)), p.height)
            g = ThroughHole(p.inner_diameter, (0, 0, p.height)).apply(g)
        else:
            g = tube(p.outer_diameter, p.inner_diameter, p.height)
        return _single(_pt(g, "spacer", frames={"top": Frame((0, 0, p.height), (1, 0, 0), (0, 0, 1)), "bottom": Frame((0, 0, 0), (1, 0, 0), (0, 0, -1))}))


# =========================================================================== 6. cable clip
class CableClipParams(ParamModel):
    cable_diameter: float = P(6, "Nominal cable outer diameter", ge=2, le=30)
    cable_clearance: float = P(0.3, "Extra diameter of the bore over the cable (total)", ge=0, le=2)
    wall: float = P(1.6, "Clip ring wall thickness", ge=1.0, le=6)
    width: float = P(8, "Clip width along the cable", ge=4, le=40)
    base_thickness: float = P(2.5, "Base plate thickness", ge=1.5, le=10)
    base_length: float = P(30, "Base plate length (across the cable)", ge=10, le=100)
    screw_hole_diameter: float = P(3.4, "Screw hole diameter in the base", ge=1.5, le=8)
    opening_ratio: float = P(0.75, "Snap-in opening width as a fraction of the cable diameter", ge=0.4, le=1.0, unit="")

    @model_validator(mode="after")
    def _chk(self):
        od = self.cable_diameter + self.cable_clearance + 2 * self.wall
        need = od + 2 * (self.screw_hole_diameter + 3)
        if self.base_length < need:
            raise ValueError(f"base_length {self.base_length} too short; need >= {need:.1f} for ring plus two screw holes")
        if self.width < self.screw_hole_diameter:
            raise ValueError("width too small")
        return self


@register
class CableClip(Template):
    name = "cable_clip"
    title = "Cable Clip"
    description = "Screw-down C-shaped clip holding a cable; the opening is narrower than the cable for a snap-in hold."
    params_model = CableClipParams
    notes = "Snap flexibility depends on the material and is NOT verified; print a test clip first."

    def build(self, p: CableClipParams) -> TemplateOutput:
        idia = p.cable_diameter + p.cable_clearance
        od = idia + 2 * p.wall
        bt = p.base_thickness
        plate = box(p.base_length, p.width, bt)
        sink = 0.4  # ring sunk into the plate: a tangent line contact would give a non-manifold mesh
        ring = Geometry(cq.Workplane("XZ").center(0, bt + od / 2 - sink).circle(od / 2).circle(idia / 2).extrude(p.width / 2, both=True))
        g = plate.union(ring)
        opening = p.opening_ratio * p.cable_diameter
        g = g.cut(box(opening, p.width + 2, od, center=(True, True, False)).translate(0, 0, bt + od / 2 - sink))
        xh = (od / 2 + (p.base_length / 2 - od / 2) / 2)
        g = apply_all(g, [ThroughHole(p.screw_hole_diameter, (s * xh, 0, bt)) for s in (-1, 1)])
        return _single(_pt(g, "cable_clip", frames={"bottom": Frame((0, 0, 0), (1, 0, 0), (0, 0, -1))}, ref_points={"cable_axis": (0, 0, bt + od / 2)}))


# =========================================================================== 7. adjustable support
class AdjustableSupportParams(ParamModel):
    plate_length: float = P(100, "Base plate length along X", ge=30, le=250)
    plate_width: float = P(30, "Plate/slider width along Y", ge=10, le=100)
    plate_thickness: float = P(4, "Base plate thickness", ge=2, le=20)
    slot_length: float = P(50, "Adjustment slot length along X", ge=15)
    slot_width: float = P(5.5, "Slot width = bolt clearance (5.5 = M5 clearance, nominal)", ge=2, le=20)
    post_height: float = P(40, "Slider post height above the foot", ge=10, le=200)
    post_thickness: float = P(4, "Slider post thickness", ge=2, le=20)
    foot_length: float = P(20, "Slider foot length along X", ge=10)
    position_mm: float = P(0, "Assembled slider position along the slot (0 = slot centre)", unit="mm")

    @model_validator(mode="after")
    def _chk(self):
        if self.slot_length > self.plate_length - 20:
            raise ValueError("slot must leave >= 10 mm at each plate end")
        if self.slot_width > self.plate_width - 6:
            raise ValueError("slot too wide for the plate")
        if self.foot_length < self.slot_width + 2 * 3 or self.foot_length < self.post_thickness + self.slot_width + 3:
            raise ValueError("foot too short for the bolt hole next to the post")
        if abs(self.position_mm) > (self.slot_length - self.slot_width) / 2 + 1e-9:
            raise ValueError(f"position_mm out of travel +/-{(self.slot_length - self.slot_width) / 2:.2f}")
        return self


@register
class AdjustableSupport(Template):
    name = "adjustable_support"
    title = "Adjustable Support"
    description = "Slotted base plate plus an L-shaped slider whose position along the slot is a parameter (two-part assembly)."
    params_model = AdjustableSupportParams

    def build(self, p: AdjustableSupportParams) -> TemplateOutput:
        tp = p.plate_thickness
        plate = Slot(p.slot_length, p.slot_width, origin=(0, 0, tp)).apply(box(p.plate_length, p.plate_width, tp))
        foot = box(p.foot_length, p.plate_width, tp)
        post = box(p.post_thickness, p.plate_width, p.post_height + tp).translate(-p.foot_length / 2 + p.post_thickness / 2, 0, 0)
        slider = ThroughHole(p.slot_width, (p.post_thickness / 2, 0, tp)).apply(foot.union(post))
        # keep the bolt hole centred in the free part of the foot
        part_plate = _pt(plate, "base_plate", frames={"slot_top": Frame((0, 0, tp), (1, 0, 0), (0, 0, 1))})
        slider_part = _pt(slider, "slider", frames={"hole_bottom": Frame((p.post_thickness / 2, 0, 0), (1, 0, 0), (0, 0, -1))})
        a = Assembly("adjustable_support")
        a.add(part_plate, fixed=True)
        a.add(slider_part)
        a.mate("slider", "hole_bottom", "base_plate", "slot_top", offset=(p.position_mm, 0, 0))
        a.constrain("no_interference", "base_plate", "slider")
        return TemplateOutput({"base_plate": part_plate, "slider": slider_part}, a)


# =========================================================================== 8. ventilation panel
class VentPanelParams(ParamModel):
    width: float = P(80, "Panel size along X", ge=20, le=250)
    length: float = P(60, "Panel size along Y", ge=20, le=250)
    thickness: float = P(2.5, "Panel thickness", ge=1.2, le=10)
    corner_radius: float = P(3, "Corner radius", ge=0.5, le=30)
    rows: int = P(3, "Slot rows along Y", unit="", ge=1, le=30)
    cols: int = P(6, "Slot columns along X", unit="", ge=1, le=40)
    slot_width: float = P(2.5, "Slot width", ge=1, le=20)
    slot_length: float = P(10, "Slot length along Y", ge=2, le=100)
    pitch_x: float = P(7, "Column pitch", ge=2)
    pitch_y: float = P(15, "Row pitch", ge=3)
    mount_hole_diameter: float = P(3.2, "Corner mounting hole diameter", ge=0, le=12)
    mount_hole_inset: float = P(5, "Mounting hole centre distance from the panel edges", ge=2)

    @model_validator(mode="after")
    def _chk(self):
        if self.corner_radius >= min(self.width, self.length) / 2:
            raise ValueError("corner_radius too large")
        if self.slot_length <= self.slot_width:
            raise ValueError("slot_length must exceed slot_width")
        if self.cols > 1 and self.pitch_x <= self.slot_width + 0.4:
            raise ValueError("pitch_x leaves < 0.4 mm web")
        if self.rows > 1 and self.pitch_y <= self.slot_length + 0.4:
            raise ValueError("pitch_y leaves < 0.4 mm web")
        ax = (self.cols - 1) * self.pitch_x + self.slot_width
        ay = (self.rows - 1) * self.pitch_y + self.slot_length
        m = self.mount_hole_inset + self.mount_hole_diameter / 2 + 1.5 if self.mount_hole_diameter else 2.0
        if ax > self.width - 2 * m or ay > self.length - 2 * m:
            raise ValueError(f"vent array {ax:.1f}x{ay:.1f} does not fit in the panel with margin {m:.1f} mm")
        if self.mount_hole_diameter and self.mount_hole_inset < self.mount_hole_diameter / 2 + 1.5:
            raise ValueError("mounting holes too close to the edge")
        return self


@register
class VentilationPanel(Template):
    name = "ventilation_panel"
    title = "Ventilation Panel"
    description = "Flat panel with a grid of vent slots and four corner mounting holes."
    params_model = VentPanelParams

    def build(self, p: VentPanelParams) -> TemplateOutput:
        g = rounded_box(p.width, p.length, p.thickness, p.corner_radius)
        g = VentilationPattern(p.rows, p.cols, p.pitch_x, p.pitch_y, p.slot_width, p.slot_length, origin=(0, 0, p.thickness)).apply(g)
        if p.mount_hole_diameter:
            x, y = p.width / 2 - p.mount_hole_inset, p.length / 2 - p.mount_hole_inset
            g = apply_all(g, [ThroughHole(p.mount_hole_diameter, (sx * x, sy * y, p.thickness)) for sx in (-1, 1) for sy in (-1, 1)])
        return _single(_pt(g, "ventilation_panel", frames={"top": Frame((0, 0, p.thickness), (1, 0, 0), (0, 0, 1))}))


# =========================================================================== 9. PCB holder
class PcbHolderParams(ParamModel):
    pcb_width: float = P(50, "MOCK PCB size along X (sample value)", ge=10, le=200)
    pcb_length: float = P(70, "MOCK PCB size along Y (sample value)", ge=10, le=200)
    pcb_thickness: float = P(1.6, "PCB thickness", ge=0.4, le=4)
    pcb_hole_diameter: float = P(2.7, "PCB mounting hole diameter (assumed)", ge=1.5, le=6)
    hole_inset: float = P(3.5, "PCB hole centre distance from the PCB edges", ge=2.5)
    standoff_height: float = P(4, "Standoff height", ge=1.5, le=30)
    standoff_diameter: float = P(6, "Standoff diameter", ge=3, le=15)
    pilot_hole_diameter: float = P(2.2, "Pilot hole diameter in the standoff (self-tapping, assumed)", ge=1, le=5)
    base_thickness: float = P(3, "Base plate thickness", ge=1.5, le=10)
    base_margin: float = P(6, "Base plate margin beyond the PCB outline", ge=2, le=30)
    edge_guides: bool = P(True, "Add retaining guides along the long PCB edges", unit="")
    guide_clearance: float = P(0.3, "Gap between PCB edge and guide", ge=0.1, le=2)

    @model_validator(mode="after")
    def _chk(self):
        if self.hole_inset < self.standoff_diameter / 2:
            raise ValueError("hole_inset smaller than the standoff radius: standoff would overhang the PCB")
        if self.pilot_hole_diameter >= self.pcb_hole_diameter:
            raise ValueError("pilot hole must be smaller than the PCB hole")
        if (self.standoff_diameter - self.pilot_hole_diameter) / 2 < MIN_WALL:
            raise ValueError("standoff wall thinner than the minimum wall")
        if self.pcb_width - 2 * self.hole_inset <= self.standoff_diameter or self.pcb_length - 2 * self.hole_inset <= self.standoff_diameter:
            raise ValueError("standoffs would touch each other")
        if self.edge_guides and self.base_margin < self.guide_clearance + 2.4:
            raise ValueError("base_margin too small for edge guides")
        return self


@register
class PcbHolder(Template):
    name = "pcb_holder"
    title = "PCB Holder"
    description = "Base tray with four screw standoffs and optional edge guides for a (mock) PCB."
    params_model = PcbHolderParams
    notes = "The PCB part is a mock for software validation only; hole pattern must be re-checked for any real board."

    def build(self, p: PcbHolderParams) -> TemplateOutput:
        bw, bl = p.pcb_width + 2 * p.base_margin, p.pcb_length + 2 * p.base_margin
        hx, hy = p.pcb_width / 2 - p.hole_inset, p.pcb_length / 2 - p.hole_inset
        g = box(bw, bl, p.base_thickness)
        from ..features import Standoff
        g = apply_all(g, [Standoff(p.standoff_diameter, p.standoff_height, p.pilot_hole_diameter, (sx * hx, sy * hy, p.base_thickness)) for sx in (-1, 1) for sy in (-1, 1)])
        if p.edge_guides:
            gh = p.standoff_height + p.pcb_thickness + 1.5
            x = p.pcb_width / 2 + p.guide_clearance + 0.8
            g = apply_all(g, [Rib(10, 1.6, gh, along=(0, 1, 0), origin=(sx * x, sy * p.pcb_length / 4, p.base_thickness)) for sx in (-1, 1) for sy in (-1, 1)])
        pz = p.base_thickness + p.standoff_height
        pcb = box(p.pcb_width, p.pcb_length, p.pcb_thickness)
        pcb = apply_all(pcb, [ThroughHole(p.pcb_hole_diameter, (sx * hx, sy * hy, p.pcb_thickness)) for sx in (-1, 1) for sy in (-1, 1)])
        holder = _pt(g, "pcb_holder", frames={"pcb_seat": Frame((0, 0, pz), (1, 0, 0), (0, 0, 1))}, ref_points={"hole_1": (hx, hy, pz)})
        mock = _pt(pcb, "pcb_mock", frames={"bottom": Frame((0, 0, 0), (1, 0, 0), (0, 0, -1))}, metadata={"kind": "mock", "note": "mock PCB, software validation only"})
        a = Assembly("pcb_holder_assembly")
        a.add(holder, fixed=True)
        a.add(mock)
        a.mate("pcb_mock", "bottom", "pcb_holder", "pcb_seat")
        a.constrain("no_interference", "pcb_holder", "pcb_mock")
        return TemplateOutput({"pcb_holder": holder, "pcb_mock": mock}, a, ["PCB is a mock board"])
