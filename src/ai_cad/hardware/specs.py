"""Hardware specification registry. EVERY entry records where its dimensions come from and how far they are verified.

Status values:
  standard_nominal  nominal values of a published standard (ISO 273 / 4762 / 4032). NOT re-checked against the standard
                    documents in this project (no standards documents were available offline) - see `source`.
  typical_unverified  typical/common values for the part family; varies by manufacturer and model.
  assumed           engineering assumption chosen for software testing (e.g. printer-dependent hole sizes).
  user_supplied     dimensions come from a user-provided model; the user owns their correctness.
Nothing in this module is a measured dimension of a specific physical product.
"""
from __future__ import annotations

from dataclasses import dataclass, field
from typing import Any

from ..errors import HardwareError

STATUSES = ("standard_nominal", "typical_unverified", "assumed", "user_supplied")


@dataclass(frozen=True)
class HardwareSpec:
    id: str
    category: str  # fastener | connector | electronics | indicator
    name: str
    dims: dict[str, float]
    source: str
    applies_to: str
    status: str
    notes: str = ""

    def __post_init__(self):
        if self.status not in STATUSES:
            raise HardwareError(f"bad status {self.status!r}")

    def __getitem__(self, k: str) -> float:
        if k not in self.dims:
            raise HardwareError(f"{self.id}: no dimension {k!r}; has {sorted(self.dims)}")
        return self.dims[k]

    @property
    def verified(self) -> bool:
        return False  # nothing is verified against a physical part in this project


_ISO = "ISO 273 (clearance holes), ISO 4762 (socket head cap screw), ISO 4032 (hex nut) nominal values, entered from memory/typical tables"

# thread d, close clearance, medium clearance, head d (max), head k, nut across flats, nut thickness
_SCREW_ROWS = {
    "M2": (2.0, 2.2, 2.4, 3.8, 2.0, 4.0, 1.6),
    "M2.5": (2.5, 2.7, 2.9, 4.5, 2.5, 5.0, 2.0),
    "M3": (3.0, 3.2, 3.4, 5.5, 3.0, 5.5, 2.4),
    "M4": (4.0, 4.3, 4.5, 7.0, 4.0, 7.0, 3.2),
    "M5": (5.0, 5.3, 5.5, 8.5, 5.0, 8.0, 4.7),
}
# self-tapping pilot and heat-set insert hole: printer/material/vendor dependent -> ASSUMED
_PILOT = {"M2": 1.6, "M2.5": 2.05, "M3": 2.5, "M4": 3.3, "M5": 4.2}
_HEATSET = {"M2": (3.2, 4.0), "M2.5": (3.6, 5.0), "M3": (4.0, 6.0), "M4": (5.6, 8.0), "M5": (6.4, 9.0)}

REGISTRY: dict[str, HardwareSpec] = {}


def _add(s: HardwareSpec) -> None:
    REGISTRY[s.id] = s


for _n, (_d, _cl, _md, _hd, _hk, _af, _nm) in _SCREW_ROWS.items():
    _add(HardwareSpec(f"screw_{_n}", "fastener", f"{_n} socket head cap screw / nut", {
        "thread_d": _d, "clearance_close": _cl, "clearance_medium": _md, "head_d": _hd, "head_k": _hk, "nut_af": _af, "nut_m": _nm,
        "pilot_d": _PILOT[_n], "heatset_hole_d": _HEATSET[_n][0], "heatset_hole_depth": _HEATSET[_n][1]},
        _ISO + "; pilot and heat-set hole sizes are ASSUMED (printer/material/insert-vendor dependent)", f"generic {_n} metric fasteners", "standard_nominal",
        "pilot_d / heatset_* values are assumed and must be calibrated per material and insert brand."))

_TYP = "typical dimensions of the connector family; manufacturer/model specific values differ - measure the real part"
_add(HardwareSpec("usb_c_receptacle", "connector", "USB Type-C receptacle envelope", {"width": 8.94, "height": 3.26, "depth": 7.35,
                  "plug_width": 12.4, "plug_height": 6.5, "plug_length": 20.0, "cable_d": 4.0},
                  "USB Type-C specification receptacle outline (8.94 x 3.26 mm) from memory, NOT re-checked; plug overmold/cable ASSUMED", "generic USB-C receptacle", "typical_unverified",
                  "plug_* are assumed overmold sizes for clearance planning only."))
_add(HardwareSpec("usb_a_receptacle", "connector", "USB Type-A receptacle envelope", {"width": 14.5, "height": 6.5, "depth": 14.0,
                  "plug_width": 17.0, "plug_height": 9.0, "plug_length": 25.0, "cable_d": 4.5}, _TYP, "generic USB-A receptacle", "typical_unverified"))
_add(HardwareSpec("micro_usb_receptacle", "connector", "Micro USB-B receptacle envelope", {"width": 7.5, "height": 2.95, "depth": 5.9,
                  "plug_width": 11.0, "plug_height": 8.0, "plug_length": 20.0, "cable_d": 3.5}, _TYP, "generic Micro-B receptacle", "typical_unverified"))
_add(HardwareSpec("rj45_jack", "connector", "RJ45 jack envelope", {"width": 16.0, "height": 13.5, "depth": 21.0,
                  "plug_width": 14.0, "plug_height": 14.5, "plug_length": 30.0, "cable_d": 6.0}, _TYP, "generic shielded RJ45 jack", "typical_unverified"))
_add(HardwareSpec("gpio_header_2x20", "connector", "2x20 pin header (2.54 mm pitch) envelope", {"width": 50.8, "height": 5.08, "depth": 8.5, "pitch": 2.54,
                  "plug_width": 52.0, "plug_height": 6.0, "plug_length": 15.0, "cable_d": 0.0},
                  "2.54 mm pitch is the common header standard; body height ASSUMED", "generic 2x20 header", "typical_unverified",
                  "plug_* = female socket / ribbon connector envelope, assumed."))
_add(HardwareSpec("led_3mm", "indicator", "3 mm LED mounting hole", {"hole_d": 3.2, "bezel_d": 5.0}, "LED nominal 3 mm + 0.2 mm; assumed", "generic 3 mm LED", "assumed"))
_add(HardwareSpec("led_5mm", "indicator", "5 mm LED mounting hole", {"hole_d": 5.2, "bezel_d": 7.0}, "LED nominal 5 mm + 0.2 mm; assumed", "generic 5 mm LED", "assumed"))
_add(HardwareSpec("button_6mm", "indicator", "6 mm tactile switch cap opening", {"hole_d": 6.5, "cap_d": 6.0}, "assumed opening for a 6 mm cap", "generic 6 mm tactile button", "assumed"))
_add(HardwareSpec("speaker_28mm", "electronics", "28 mm round speaker cavity", {"diameter": 28.0, "thickness": 4.5, "clearance": 0.4},
                  "assumed dimensions of a generic 28 mm speaker", "generic 28 mm round speaker", "assumed"))
_add(HardwareSpec("mic_port", "electronics", "MEMS microphone acoustic port", {"hole_d": 1.0, "cavity_d": 3.0, "cavity_depth": 1.5},
                  "assumed generic port; real acoustic design needs the part datasheet", "generic MEMS microphone", "assumed"))


def get_spec(spec_id: str) -> HardwareSpec:
    if spec_id not in REGISTRY:
        raise HardwareError(f"unknown hardware {spec_id!r}; known: {sorted(REGISTRY)}")
    return REGISTRY[spec_id]


def list_specs(category: str | None = None) -> list[HardwareSpec]:
    return [s for k, s in sorted(REGISTRY.items()) if category in (None, s.category)]


def spec_table_markdown() -> str:
    rows = ["| id | category | status | applies to | dimensions (mm) | source |", "|---|---|---|---|---|---|"]
    for s in list_specs():
        dims = ", ".join(f"{k}={v}" for k, v in s.dims.items())
        rows.append(f"| {s.id} | {s.category} | {s.status} | {s.applies_to} | {dims} | {s.source} |")
    return "\n".join(rows)
