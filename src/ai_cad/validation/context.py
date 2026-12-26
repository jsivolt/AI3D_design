"""Validation context: the single source of printer / process / material facts for every rule (Phase C1)."""
from __future__ import annotations

from dataclasses import dataclass, field
from typing import Any, Optional

from ..materials.db import MaterialProfile
from ..slicer.profiles import NOMINAL_P1S_MM, BuildVolume, ProfileSet
from .material_rules import RuleSet, resolve_rules

NOMINAL_VOLUME = BuildVolume(0.0, 0.0, NOMINAL_P1S_MM[0], NOMINAL_P1S_MM[1], NOMINAL_P1S_MM[2], ())


@dataclass
class ValidationContext:
    """Facts shared by all rules.

    `nominal=True` means no PrinterProfile was supplied (legacy API): the 256 x 256 x 256 mm manufacturer nominal envelope is used and
    reports say so. A context built `from_profiles` uses the effective build volume (incl. exclusion zones) from the slicer machine profile.
    """

    build_volume: BuildVolume = NOMINAL_VOLUME
    printer_name: str = "nominal Bambu Lab P1S envelope (no printer profile supplied)"
    nominal: bool = True
    rules: RuleSet = field(default_factory=lambda: resolve_rules(None))
    process_name: str = "assumed 0.20 mm layers"
    profile_paths: dict[str, str] = field(default_factory=dict)
    support_enabled_in_profile: Optional[bool] = None
    initial_layer_height_mm: float = 0.2
    print_up: tuple[float, float, float] = (0.0, 0.0, 1.0)   # direction that points away from the bed, in the coordinates being analysed

    @classmethod
    def from_profiles(cls, profiles: ProfileSet, material: Optional[MaterialProfile] = None) -> "ValidationContext":
        bv = profiles.printer.build_volume()
        nozzle = profiles.printer.nozzle_diameter() or 0.4
        lh = profiles.process.layer_height() or 0.2
        lw = profiles.process.line_width()
        rules = resolve_rules(material, nozzle, lh, lw, "slicer process profile line_width" if lw else "assumed 1.05 x nozzle")
        ang = profiles.process.support_threshold_angle()
        ctx = cls(bv, profiles.printer.name, False, rules, profiles.process.name,
                  {"printer": str(profiles.printer.path), "process": str(profiles.process.path), "filament": str(profiles.filament.path)},
                  profiles.process.supports_enabled(), profiles.process.initial_layer_height() or lh)
        ctx.slicer_support_angle = ang  # type: ignore[attr-defined]
        return ctx

    @classmethod
    def from_printerbot(cls, material: Optional[MaterialProfile] = None, **kw: Any) -> "ValidationContext":
        return cls.from_profiles(ProfileSet.from_printerbot(**kw), material)

    @classmethod
    def nominal_context(cls, material: Optional[MaterialProfile] = None) -> "ValidationContext":
        c = cls()
        if material is not None:
            c.rules = resolve_rules(material)
        return c

    # convenience ---------------------------------------------------------------------------------
    @property
    def nozzle(self) -> float:
        return self.rules["nozzle_mm"]

    @property
    def layer_height(self) -> float:
        return self.rules["layer_height_mm"]

    @property
    def line_width(self) -> float:
        return self.rules["line_width_mm"]

    def to_dict(self) -> dict[str, Any]:
        return {"printer": self.printer_name, "nominal": self.nominal, "build_volume": self.build_volume.to_dict(), "process": self.process_name,
                "profile_paths": self.profile_paths, "rules": self.rules.to_dict(),
                "note": "nominal envelope used - not the slicer effective volume" if self.nominal else "effective volume from slicer machine profile"}
