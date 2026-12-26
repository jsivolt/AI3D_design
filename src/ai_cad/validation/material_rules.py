"""Material-aware rule parameters with provenance (Phase C7).

Every number that a validation rule uses is a `RuleValue` carrying its data status (ASSUMED / VENDOR_RECOMMENDED / MEASURED / VERIFIED) and a
source string. Values come from the material profile when it defines them, otherwise from the built-in assumed table below.
The built-in table is generic FDM rule-of-thumb data for software testing - it is NOT calibrated and never exceeds ASSUMED.
"""
from __future__ import annotations

from dataclasses import dataclass, field
from typing import Any, Optional

from ..errors import MaterialError
from ..materials.db import DataStatus, MaterialProfile

_ORDER = {DataStatus.ASSUMED: 0, DataStatus.VENDOR_RECOMMENDED: 1, DataStatus.MEASURED: 2, DataStatus.VERIFIED: 3}

# per-material assumed rules: bridge_max_mm (unsupported bridge length considered low-risk), overhang_deg (from vertical), xy_dev_mm (+- error)
_ASSUMED = {
    "PLA": dict(bridge_max_mm=30.0, overhang_deg=45.0, xy_dev_mm=0.15),
    "PETG": dict(bridge_max_mm=20.0, overhang_deg=40.0, xy_dev_mm=0.20),
    "ABS": dict(bridge_max_mm=20.0, overhang_deg=40.0, xy_dev_mm=0.25),
    "ASA": dict(bridge_max_mm=20.0, overhang_deg=40.0, xy_dev_mm=0.25),
    "TPU": dict(bridge_max_mm=10.0, overhang_deg=35.0, xy_dev_mm=0.30),
    "PA": dict(bridge_max_mm=15.0, overhang_deg=40.0, xy_dev_mm=0.30),
}
GENERIC = dict(bridge_max_mm=20.0, overhang_deg=45.0, xy_dev_mm=0.20)


@dataclass(frozen=True)
class RuleValue:
    value: float
    status: DataStatus
    source: str

    def to_dict(self) -> dict[str, Any]:
        return {"value": self.value, "status": self.status.value, "source": self.source}


@dataclass
class RuleSet:
    """Resolved numeric rules for one material + nozzle/layer configuration."""

    material: str
    values: dict[str, RuleValue] = field(default_factory=dict)
    calibrated: bool = False   # True only for a MEASURED/VERIFIED profile that is not awaiting calibration
    physical_calibration: str = "PENDING"

    def __getitem__(self, k: str) -> float:
        return self.values[k].value

    def get(self, k: str) -> RuleValue:
        return self.values[k]

    def weakest_status(self, keys: Optional[list[str]] = None) -> DataStatus:
        vs = [self.values[k].status for k in (keys or self.values)]
        return min(vs, key=lambda s: _ORDER[s]) if vs else DataStatus.ASSUMED

    def max_conclusion(self, keys: Optional[list[str]] = None) -> str:
        """What manufacturing statement the rule data can support. Never VERIFIED unless every used rule is VERIFIED."""
        w = self.weakest_status(keys)
        return {DataStatus.ASSUMED: "advisory only (ASSUMED parameters, not calibrated)",
                DataStatus.VENDOR_RECOMMENDED: "advisory (vendor-recommended, not measured on this printer)",
                DataStatus.MEASURED: "measured-informed (single measurement set)", DataStatus.VERIFIED: "verified"}[w]

    def to_dict(self) -> dict[str, Any]:
        return {"material": self.material, "calibrated": self.calibrated, "physical_calibration": self.physical_calibration,
                "weakest_status": self.weakest_status().value, "max_conclusion": self.max_conclusion(),
                "values": {k: v.to_dict() for k, v in self.values.items()}}


def resolve_rules(material: Optional[MaterialProfile], nozzle_mm: float = 0.4, layer_height_mm: float = 0.2, line_width_mm: Optional[float] = None,
                  line_width_source: str = "assumed 1.05 x nozzle") -> RuleSet:
    """Build the rule set. `material=None` -> generic assumed rules."""
    A = DataStatus.ASSUMED
    name = material.material.upper() if material else "GENERIC"
    base = _ASSUMED.get(name, GENERIC)
    if material is not None and name not in _ASSUMED:
        raise MaterialError(f"unsupported material {material.material!r}; supported: {sorted(_ASSUMED)}")
    rs = RuleSet(name)
    src = "built-in generic FDM rule of thumb (software test, not calibrated)"
    lw = line_width_mm if line_width_mm else round(1.05 * nozzle_mm, 3)
    rs.values["nozzle_mm"] = RuleValue(nozzle_mm, A if material is None else _mstat(material, "nozzle"), "printer/material profile" if material else "assumed 0.4 mm default")
    rs.values["layer_height_mm"] = RuleValue(layer_height_mm, A, "process profile / assumption")
    rs.values["line_width_mm"] = RuleValue(lw, A, line_width_source)
    # minimum wall: material profile > two perimeters
    tol = material.tolerance if material else None

    def pick(key: str, field_name: Optional[str], default: float, default_src: str) -> None:
        v = getattr(tol, field_name, None) if (tol and field_name) else None
        if v is not None:
            rs.values[key] = RuleValue(float(v), _mstat(material, field_name), f"material profile {material.key} ({material.source})")
        else:
            rs.values[key] = RuleValue(default, A, default_src)

    pick("min_wall_mm", "min_wall_thickness", round(2 * lw, 3), "assumed: two perimeters")
    rs.values["min_feature_mm"] = RuleValue(round(2 * lw, 3), A, "assumed: two line widths")
    pick("sliding_gap_mm", "sliding_fit_gap", 0.3, "assumed generic sliding fit")
    pick("press_gap_mm", "press_fit_gap", 0.15, "assumed generic press fit")
    pick("screw_hole_comp_mm", "screw_hole_compensation", 0.2, "assumed generic clearance addition")
    pick("xy_dev_mm", "xy_deviation", base["xy_dev_mm"], src)
    pick("z_dev_mm", "z_deviation", layer_height_mm, "assumed: one layer height")
    rs.values["bridge_max_mm"] = RuleValue(base["bridge_max_mm"], A, src)
    rs.values["overhang_deg"] = RuleValue(base["overhang_deg"], A, src)
    if material is not None:
        rs.calibrated = material.is_calibrated
        rs.physical_calibration = "PENDING" if material.awaiting_calibration else "DONE"
    return rs


def _mstat(m: MaterialProfile, key: str) -> DataStatus:
    return DataStatus(m.field_status.get(key, m.status))
