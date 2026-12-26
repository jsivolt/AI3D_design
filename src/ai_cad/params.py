"""Pydantic parameter models for the electronic enclosure (all dimensions in mm)."""
from __future__ import annotations

import math
from pathlib import Path

import yaml
from pydantic import BaseModel, ConfigDict, Field, model_validator

from .errors import ConfigError

# screw type -> (pilot/tap hole, clearance hole through lid) in mm; generic FDM values, NOT verified on a real printer
SCREWS = {
    "M2": (1.6, 2.4),
    "M2.5": (2.05, 2.9),
    "M3": (2.5, 3.4),
    "M4": (3.3, 4.5),
}


class _Strict(BaseModel):
    model_config = ConfigDict(extra="forbid")


class EnclosureDims(_Strict):
    width_mm: float = Field(60, gt=0, description="outer width (X)")
    length_mm: float = Field(80, gt=0, description="outer length (Y)")
    height_mm: float = Field(30, gt=0, description="outer height with lid closed (Z)")
    wall_thickness_mm: float = Field(2, ge=0.8, description="side wall thickness")
    bottom_thickness_mm: float = Field(2, ge=0.8, description="floor thickness")
    lid_thickness_mm: float = Field(2, ge=0.8, description="lid plate thickness")
    corner_radius_mm: float = Field(3, ge=0, description="vertical corner radius")
    assembly_clearance_mm: float = Field(0.3, ge=0, le=2, description="lid-to-base fit clearance (per side)")
    lid_lip_height_mm: float = Field(3, gt=0, description="height of the lid lip that enters the base")
    lid_lip_thickness_mm: float = Field(1.5, gt=0, description="wall thickness of the lid lip")


class PcbParams(_Strict):
    width_mm: float = Field(50, gt=0, description="mock PCB width (software test size)")
    length_mm: float = Field(70, gt=0, description="mock PCB length (software test size)")
    thickness_mm: float = Field(1.6, gt=0, description="PCB thickness")
    hole_inset_mm: float = Field(3.5, gt=0, description="mounting hole centre distance from PCB edges")


class MountingParams(_Strict):
    screw_type: str = Field("M3", description="screw size (M2, M2.5, M3, M4)")
    standoff_height_mm: float = Field(5, gt=0, description="PCB standoff height")
    standoff_diameter_mm: float = Field(6, gt=0, description="PCB standoff outer diameter")
    lid_boss_diameter_mm: float = Field(6, gt=0, description="lid screw boss outer diameter")


class FeatureParams(_Strict):
    usb_opening: bool = Field(True, description="cut a USB connector opening in the front wall")
    ventilation: bool = Field(True, description="cut ventilation slots")
    screw_mount: bool = Field(True, description="fix the lid with screws")
    usb_width_mm: float = Field(12, gt=0, description="USB opening width")
    usb_height_mm: float = Field(6, gt=0, description="USB opening height")
    usb_x_offset_mm: float = Field(0, description="USB opening X offset from wall centre")
    vent_slot_width_mm: float = Field(2, gt=0, description="ventilation slot width")
    vent_slot_length_mm: float = Field(16, gt=0, description="ventilation slot length")
    vent_count: int = Field(5, ge=1, le=40, description="number of ventilation slots")
    vent_pitch_mm: float = Field(5, gt=0, description="ventilation slot pitch")


class EnclosureConfig(_Strict):
    enclosure: EnclosureDims = EnclosureDims()
    pcb: PcbParams = PcbParams()
    mounting: MountingParams = MountingParams()
    features: FeatureParams = FeatureParams()

    @model_validator(mode="after")
    def _cross_check(self):
        e, p, m, f = self.enclosure, self.pcb, self.mounting, self.features
        errs: list[str] = []
        if m.screw_type not in SCREWS:
            errs.append(f"mounting.screw_type {m.screw_type!r} unsupported; choose from {sorted(SCREWS)}")
        iw = e.width_mm - 2 * e.wall_thickness_mm
        il = e.length_mm - 2 * e.wall_thickness_mm
        if iw <= 0 or il <= 0:
            errs.append("wall thickness leaves no interior cavity")
        if e.corner_radius_mm > min(e.width_mm, e.length_mm) / 2:
            errs.append("corner_radius_mm exceeds half of the smaller outer dimension")
        if e.height_mm <= e.lid_thickness_mm + e.bottom_thickness_mm:
            errs.append("height_mm must exceed lid_thickness_mm + bottom_thickness_mm")
        if not errs:
            if p.width_mm > iw - 2 * 0.5 or p.length_mm > il - 2 * 0.5:
                errs.append(
                    f"PCB {p.width_mm}x{p.length_mm} does not fit the interior {iw:.2f}x{il:.2f} with >=0.5 mm side clearance"
                )
            base_h = e.height_mm - e.lid_thickness_mm
            pcb_top = e.bottom_thickness_mm + m.standoff_height_mm + p.thickness_mm
            if pcb_top + 1.0 > base_h:
                errs.append(f"PCB top (z={pcb_top:.2f}) leaves <1 mm below base rim (z={base_h:.2f}); lower standoff_height_mm")
            if p.hole_inset_mm < m.standoff_diameter_mm / 2:
                errs.append("hole_inset_mm is smaller than the standoff radius: standoff would overhang the PCB edge")
            if p.width_mm - 2 * p.hole_inset_mm <= m.standoff_diameter_mm or p.length_mm - 2 * p.hole_inset_mm <= m.standoff_diameter_mm:
                errs.append("PCB mounting holes are too close together for the standoff diameter")
            if m.screw_type in SCREWS and m.standoff_diameter_mm <= SCREWS[m.screw_type][0] + 1.6:
                errs.append("standoff_diameter_mm too small for the screw pilot hole (need >= pilot + 1.6)")
            if f.screw_mount and m.screw_type in SCREWS:
                bx, by = iw / 2, il / 2
                gap = math.hypot(bx - p.width_mm / 2, by - p.length_mm / 2) - m.lid_boss_diameter_mm / 2
                if gap < 0.5:
                    errs.append(f"lid screw boss would be only {gap:.2f} mm from the PCB corner (<0.5 mm); reduce lid_boss_diameter_mm or PCB size")
                if m.lid_boss_diameter_mm <= SCREWS[m.screw_type][0] + 1.6:
                    errs.append("lid_boss_diameter_mm too small for the screw pilot hole")
            if f.usb_opening:
                if f.usb_width_mm + 2 > iw or abs(f.usb_x_offset_mm) + f.usb_width_mm / 2 > iw / 2 - 1:
                    errs.append("USB opening does not fit within the front wall")
                z0 = e.bottom_thickness_mm + m.standoff_height_mm + p.thickness_mm
                if z0 + f.usb_height_mm > base_h - 0.5:
                    errs.append("USB opening would cut through the base rim")
            if f.ventilation:
                span = (f.vent_count - 1) * f.vent_pitch_mm + f.vent_slot_width_mm
                if span > iw - 2 * (e.lid_lip_thickness_mm + 2) or f.vent_slot_length_mm > il - 2 * (e.lid_lip_thickness_mm + 2):
                    errs.append("ventilation slot array does not fit within the lid")
                if f.vent_pitch_mm <= f.vent_slot_width_mm:
                    errs.append("vent_pitch_mm must exceed vent_slot_width_mm")
        if errs:
            raise ValueError("; ".join(errs))
        return self

    @property
    def base_height(self) -> float:
        return self.enclosure.height_mm - self.enclosure.lid_thickness_mm

    @property
    def inner(self) -> tuple[float, float]:
        e = self.enclosure
        return e.width_mm - 2 * e.wall_thickness_mm, e.length_mm - 2 * e.wall_thickness_mm

    @property
    def pcb_z(self) -> float:
        return self.enclosure.bottom_thickness_mm + self.mounting.standoff_height_mm

    def pcb_holes(self) -> list[tuple[float, float]]:
        p = self.pcb
        x, y = p.width_mm / 2 - p.hole_inset_mm, p.length_mm / 2 - p.hole_inset_mm
        return [(sx * x, sy * y) for sx in (-1, 1) for sy in (-1, 1)]

    def boss_centres(self) -> list[tuple[float, float]]:
        iw, il = self.inner
        return [(sx * iw / 2, sy * il / 2) for sx in (-1, 1) for sy in (-1, 1)]


def load_config(path: str | Path) -> EnclosureConfig:
    p = Path(path)
    if not p.is_file():
        raise ConfigError(f"config file not found: {p}")
    try:
        data = yaml.safe_load(p.read_text(encoding="utf-8")) or {}
    except yaml.YAMLError as exc:
        raise ConfigError(f"invalid YAML in {p}: {exc}") from exc
    if not isinstance(data, dict):
        raise ConfigError(f"{p}: top level must be a mapping")
    return config_from_dict(data)


def config_from_dict(data: dict) -> EnclosureConfig:
    try:
        return EnclosureConfig.model_validate(data)
    except Exception as exc:  # pydantic ValidationError
        raise ConfigError(f"invalid enclosure parameters: {exc}") from exc
