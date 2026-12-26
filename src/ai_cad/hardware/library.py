"""Hardware-driven geometry: fastener features, connector envelopes/cut-outs, PCB mock, LED/button/speaker/mic features,
and import of user-supplied STEP models. All geometry is simple (no threads)."""
from __future__ import annotations

import math
from dataclasses import dataclass
from pathlib import Path
from typing import Optional, Sequence

import cadquery as cq

from ..core.geometry import Geometry, Vec3
from ..core.types import Frame, Part
from ..errors import GeometryError, HardwareError, ParameterError
from ..exporters.io import step_shape
from ..features import BlindHole, Boss, Counterbore, Feature, ThroughHole, VentilationPattern, apply_all
from ..features.library import _cut, _unit, _pos
from ..geometry import box, cylinder
from .specs import get_spec

FITS = ("close", "medium")


def _screw(name: str):
    s = get_spec(f"screw_{name}")
    return s


def clearance_diameter(screw: str, fit: str = "medium") -> float:
    if fit not in FITS:
        raise ParameterError(f"fit must be one of {FITS}")
    return _screw(screw)[f"clearance_{fit}"]


def screw_hole(screw: str, origin: Vec3 = (0, 0, 0), direction: Vec3 = (0, 0, -1), fit: str = "medium") -> ThroughHole:
    """Screw clearance through hole."""
    return ThroughHole(clearance_diameter(screw, fit), origin, direction)


def counterbored_screw_hole(screw: str, origin: Vec3 = (0, 0, 0), direction: Vec3 = (0, 0, -1), fit: str = "medium", extra_depth: float = 0.5) -> Counterbore:
    s = _screw(screw)
    return Counterbore(clearance_diameter(screw, fit), s["head_d"] + 0.4, s["head_k"] + extra_depth, None, origin, direction)


def screw_post(screw: str, height: float, outer_diameter: Optional[float] = None, mode: str = "tap", origin: Vec3 = (0, 0, 0),
               direction: Vec3 = (0, 0, 1), hole_depth: Optional[float] = None) -> Boss:
    """Standoff for a screw. mode: 'tap' (self-tapping pilot, assumed), 'clearance', 'heatset' (assumed insert hole)."""
    s = _screw(screw)
    hd = {"tap": s["pilot_d"], "clearance": s["clearance_medium"], "heatset": s["heatset_hole_d"]}.get(mode)
    if hd is None:
        raise ParameterError("mode must be tap, clearance or heatset")
    od = outer_diameter if outer_diameter is not None else hd + 3.2
    if mode == "heatset" and hole_depth is None:
        hole_depth = min(s["heatset_hole_depth"], height - 0.8)
    return Boss(od, height, hd, hole_depth, origin, direction)


def heat_set_hole(screw: str, origin: Vec3 = (0, 0, 0), direction: Vec3 = (0, 0, -1)) -> BlindHole:
    s = _screw(screw)
    return BlindHole(s["heatset_hole_d"], s["heatset_hole_depth"], origin, direction)


@dataclass(frozen=True)
class NutTrap(Feature):
    """Hexagonal nut pocket; `direction` points into the material, hex flats clearance added to across-flats."""

    screw: str
    clearance: float = 0.25
    depth: Optional[float] = None
    through_hole: bool = True
    origin: Vec3 = (0.0, 0.0, 0.0)
    direction: Vec3 = (0.0, 0.0, -1.0)

    def __post_init__(self):
        _screw(self.screw)
        if self.clearance < 0 or self.clearance > 1:
            raise ParameterError("clearance must be within [0, 1] mm")
        _unit(self.direction)

    def apply(self, g: Geometry) -> Geometry:
        s = _screw(self.screw)
        d = _unit(self.direction)
        depth = self.depth if self.depth is not None else s["nut_m"] + 0.4
        if depth <= 0:
            raise ParameterError("depth must be positive")
        circ = (s["nut_af"] + self.clearance) / math.cos(math.radians(30))
        pl = cq.Plane(origin=self.origin, xDir=(1, 0, 0) if abs(d[0]) < 0.9 else (0, 1, 0), normal=d)
        hexp = cq.Workplane(pl).polygon(6, circ).extrude(depth)
        tools = list(hexp.vals())
        if self.through_hole:
            tools.append(cq.Solid.makeCylinder(s["clearance_medium"] / 2, 200, cq.Vector(*self.origin), cq.Vector(*d)))
        return _cut(g, tools)


# --------------------------------------------------------------------------- electronics
def pcb_holes(width: float, length: float, inset: float) -> list[tuple[float, float]]:
    return [(sx * (width / 2 - inset), sy * (length / 2 - inset)) for sx in (-1, 1) for sy in (-1, 1)]


def pcb_envelope(width: float, length: float, thickness: float = 1.6, hole_diameter: float = 2.7, hole_inset: float = 3.5,
                 name: str = "pcb_mock") -> Part:
    """MOCK PCB envelope with four mounting holes. Dimensions are caller-supplied; NOT any real board."""
    for n, v in (("width", width), ("length", length), ("thickness", thickness), ("hole_diameter", hole_diameter)):
        _pos(v, n)
    if hole_inset <= hole_diameter / 2 + 0.5:
        raise ParameterError("hole_inset too small: hole would break the PCB edge")
    g = apply_all(box(width, length, thickness), [ThroughHole(hole_diameter, (x, y, thickness)) for x, y in pcb_holes(width, length, hole_inset)])
    return Part(name, g, frames={"bottom": Frame((0, 0, 0), (1, 0, 0), (0, 0, -1)), "top": Frame((0, 0, thickness), (1, 0, 0), (0, 0, 1))},
                metadata={"kind": "mock", "status": "assumed", "note": "mock PCB envelope for software validation"})


def connector_envelope(spec_id: str, with_plug: bool = False, with_cable: bool = False) -> Geometry:
    """Body of the connector in connector coordinates: opening face at y=0 facing -Y, centred on X, z from 0 up to height;
    the body extends along +Y by depth. `with_plug` adds the mated plug overmold in front (-Y), `with_cable` a cable stub."""
    s = get_spec(spec_id)
    if s.category != "connector":
        raise HardwareError(f"{spec_id} is not a connector")
    w, h, d = s["width"], s["height"], s["depth"]
    g = box(w, d, h).translate(0, d / 2, 0)
    if with_plug:
        pw, ph, pl = s["plug_width"], s["plug_height"], s["plug_length"]
        g = g.union(box(pw, pl, ph).translate(0, -pl / 2, h / 2 - ph / 2))
        if with_cable and s["cable_d"] > 0:
            g = g.union(cylinder(s["cable_d"], 20).rotate((1, 0, 0), 90).translate(0, -pl, h / 2))
    return g


def connector_cutout(spec_id: str, margin: float = 0.4, wall: float = 2.0, with_plug_clearance: bool = False) -> Geometry:
    """Tool for cutting a connector opening through a wall of thickness `wall`: centred on X, spans y in [-wall, 0],
    z in [0, height]. With `with_plug_clearance` the opening is enlarged to the plug overmold + margin."""
    s = get_spec(spec_id)
    if s.category != "connector":
        raise HardwareError(f"{spec_id} is not a connector")
    if margin < 0 or wall <= 0:
        raise ParameterError("margin must be >= 0 and wall > 0")
    w = (max(s["plug_width"], s["width"]) if with_plug_clearance else s["width"]) + 2 * margin
    h = (max(s["plug_height"], s["height"]) if with_plug_clearance else s["height"]) + 2 * margin
    zc = s["height"] / 2
    return box(w, wall + 2.0, h).translate(0, -(wall + 2.0) / 2 + 1.0, zc - h / 2)


def led_hole(kind: str = "led_5mm", origin: Vec3 = (0, 0, 0), direction: Vec3 = (0, 0, -1)) -> ThroughHole:
    s = get_spec(kind)
    if "bezel_d" not in s.dims:
        raise HardwareError(f"{kind} is not an LED spec")
    return ThroughHole(s["hole_d"], origin, direction)


def button_hole(kind: str = "button_6mm", origin: Vec3 = (0, 0, 0), direction: Vec3 = (0, 0, -1)) -> ThroughHole:
    return ThroughHole(get_spec(kind)["hole_d"], origin, direction)


def speaker_cavity(kind: str = "speaker_28mm", origin: Vec3 = (0, 0, 0), direction: Vec3 = (0, 0, -1), grille: bool = True) -> list:
    """Features: a round pocket for the speaker plus (optionally) a ring of 8 grille holes through the remaining wall."""
    s = get_spec(kind)
    pocket = BlindHole(s["diameter"] + s["clearance"], s["thickness"] + s["clearance"], origin, direction)
    feats: list = [pocket]
    if grille:
        from ..features import CircularPattern
        gd = max(1.5, s["diameter"] * 0.07)
        feats.append(ThroughHole(gd, origin, direction))
        r = s["diameter"] * 0.3
        d = _unit(direction)
        # ring centred on `origin`; place the first hole along any perpendicular axis
        perp = (1.0, 0.0, 0.0) if abs(d[0]) < 0.9 else (0.0, 1.0, 0.0)
        o2 = tuple(origin[i] + perp[i] * r for i in range(3))
        feats.append(CircularPattern(ThroughHole(gd, o2, direction), 8, d, origin))
    return feats


def microphone_port(kind: str = "mic_port", origin: Vec3 = (0, 0, 0), direction: Vec3 = (0, 0, -1)) -> list:
    s = get_spec(kind)
    return [ThroughHole(s["hole_d"], origin, direction), BlindHole(s["cavity_d"], s["cavity_depth"], tuple(origin[i] for i in range(3)), direction)]


def vent_grid(rows: int, cols: int, pitch_x: float, pitch_y: float, slot_width: float, slot_length: Optional[float], origin: Vec3,
              direction: Vec3 = (0, 0, -1)) -> VentilationPattern:
    return VentilationPattern(rows, cols, pitch_x, pitch_y, slot_width, slot_length, origin=origin, direction=direction)


# --------------------------------------------------------------------------- user supplied models
def import_step_part(path: str | Path, name: Optional[str] = None, max_size_mm: float = 2000.0) -> Part:
    """Import a user-provided STEP as a Part. Units are assumed to be mm (STEP default); correctness is the user's."""
    p = Path(path)
    sh = step_shape(p)
    g = Geometry(sh)
    if not g.is_valid:
        raise GeometryError(f"imported STEP {p.name} is not a valid solid")
    if max(g.size) > max_size_mm:
        raise GeometryError(f"imported model is {max(g.size):.0f} mm in size: units are probably not mm")
    return Part(name or p.stem, g, metadata={"kind": "user_model", "status": "user_supplied", "source_file": str(p),
                                             "note": "dimensions come from the user model; not verified by ai_cad"})
