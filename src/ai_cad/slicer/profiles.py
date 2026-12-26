"""Slicer profile handling. Profiles are plain Bambu Studio JSON files that are only ever READ (never modified in place)."""
from __future__ import annotations

import json
from dataclasses import dataclass, field
from pathlib import Path
from typing import Any, Optional

from ..errors import SlicerError

NOMINAL_P1S_MM = (256.0, 256.0, 256.0)  # physical nominal envelope - NOT used as the slicing limit
DEFAULT_PROFILE_DIR = Path.home() / "printerbot" / "profiles" / "generated"


def _load(path: Path) -> dict[str, Any]:
    try:
        return json.loads(Path(path).read_text())
    except FileNotFoundError:
        raise SlicerError(f"profile not found: {path}", kind="missing_profile")
    except (json.JSONDecodeError, UnicodeDecodeError) as e:
        raise SlicerError(f"profile is not valid JSON: {path}: {e}", kind="bad_profile")


def _pt(s: str) -> tuple[float, float]:
    x, y = str(s).lower().split("x")
    return float(x), float(y)


@dataclass(frozen=True)
class BuildVolume:
    """Effective printable region taken from a machine profile."""

    x_min: float
    y_min: float
    x_max: float
    y_max: float
    height: float
    exclude: tuple[tuple[float, float, float, float], ...] = ()  # rectangles x0,y0,x1,y1

    @property
    def size(self) -> tuple[float, float, float]:
        return (self.x_max - self.x_min, self.y_max - self.y_min, self.height)

    def placements(self, w: float, d: float) -> list[tuple[float, float]]:
        """Lower-left (x, y) positions where an axis-aligned w x d footprint lies inside the bed and clears every excluded rectangle.

        Exact for axis-aligned rectangles: free space is the bed minus the exclusion rectangles, so a rectangle fits iff it fits in one of
        the strips left/right/above/below an exclusion zone (candidate positions are the strip corners). Rotation about Z is not tried."""
        xs, ys = [self.x_min, self.x_max - w], [self.y_min, self.y_max - d]
        for x0, y0, x1, y1 in self.exclude:
            xs += [x1, x0 - w]
            ys += [y1, y0 - d]
        out = []
        for x in xs:
            for y in ys:
                if x < self.x_min - 1e-9 or y < self.y_min - 1e-9 or x + w > self.x_max + 1e-9 or y + d > self.y_max + 1e-9:
                    continue
                if all(x + w <= ex0 + 1e-9 or x >= ex1 - 1e-9 or y + d <= ey0 + 1e-9 or y >= ey1 - 1e-9 for ex0, ey0, ex1, ey1 in self.exclude):
                    out.append((x, y))
        return out

    def fits(self, size: tuple[float, float, float]) -> tuple[bool, list[str]]:
        """Bounding-box fit test against the *effective* volume and exclusion zones. Returns (fits, notes)."""
        notes: list[str] = []
        if size[2] > self.height + 1e-6:
            notes.append(f"model height {size[2]:.2f} exceeds effective height {self.height:g}")
        if not self.placements(size[0], size[1]):
            notes.append(f"footprint {size[0]:.2f}x{size[1]:.2f} cannot be placed inside the {self.x_max - self.x_min:g}x{self.y_max - self.y_min:g} bed "
                         f"clear of excluded zones {[list(e) for e in self.exclude]} (rotation about Z not tried)")
        return (not notes), notes

    def to_dict(self) -> dict[str, Any]:
        return {"x": [self.x_min, self.x_max], "y": [self.y_min, self.y_max], "height": self.height, "exclude": [list(e) for e in self.exclude],
                "size": list(self.size), "nominal_mm": list(NOMINAL_P1S_MM), "differs_from_nominal": list(self.size) != list(NOMINAL_P1S_MM)}


@dataclass(frozen=True)
class _Profile:
    path: Path

    @property
    def data(self) -> dict[str, Any]:
        return _load(self.path)

    @property
    def name(self) -> str:
        return str(self.data.get("name", self.path.stem))


@dataclass(frozen=True)
class PrinterProfile(_Profile):
    """Machine profile (JSON)."""

    def build_volume(self) -> BuildVolume:
        d = self.data
        pts = [_pt(p) for p in d.get("printable_area", [])]
        if len(pts) < 3:
            raise SlicerError(f"{self.path.name}: printable_area missing", kind="bad_profile")
        xs, ys = [p[0] for p in pts], [p[1] for p in pts]
        ex = []
        raw = d.get("bed_exclude_area") or []
        if raw:
            ep = [_pt(p) for p in raw]
            ex.append((min(p[0] for p in ep), min(p[1] for p in ep), max(p[0] for p in ep), max(p[1] for p in ep)))
        h = float(d.get("printable_height", 0))
        if h <= 0:
            raise SlicerError(f"{self.path.name}: printable_height missing", kind="bad_profile")
        return BuildVolume(min(xs), min(ys), max(xs), max(ys), h, tuple(ex))

    def nozzle_diameter(self) -> Optional[float]:
        n = self.data.get("nozzle_diameter")
        return float(n[0] if isinstance(n, list) else n) if n else None


@dataclass(frozen=True)
class ProcessProfile(_Profile):
    def layer_height(self) -> Optional[float]:
        v = self.data.get("layer_height")
        return float(v) if v else None

    def _f(self, key: str) -> Optional[float]:
        v = self.data.get(key)
        try:
            return float(v[0] if isinstance(v, list) else v)
        except (TypeError, ValueError):
            return None

    def line_width(self) -> Optional[float]:
        return self._f("line_width")

    def initial_layer_height(self) -> Optional[float]:
        return self._f("initial_layer_print_height")

    def support_threshold_angle(self) -> Optional[float]:
        return self._f("support_threshold_angle")

    def wall_loops(self) -> Optional[int]:
        v = self._f("wall_loops")
        return None if v is None else int(v)

    def supports_enabled(self) -> Optional[bool]:
        v = self.data.get("enable_support")
        return None if v is None else str(v) in ("1", "true")


@dataclass(frozen=True)
class FilamentProfile(_Profile):
    pass


@dataclass(frozen=True)
class ProfileSet:
    printer: PrinterProfile
    process: ProcessProfile
    filament: FilamentProfile

    @classmethod
    def from_printerbot(cls, profile_dir: Path | str | None = None, machine: str = "Bambu_Lab_P1S_0.4_nozzle.json",
                        process: str = "0.20mm_Standard_@BBL_X1C.json", filament: str = "Bambu_PLA_Basic_@BBL_P1S_0.4_nozzle.json") -> "ProfileSet":
        """Reuse the profiles that ~/printerbot already generated (read-only)."""
        p = Path(profile_dir) if profile_dir else DEFAULT_PROFILE_DIR
        return cls(PrinterProfile(p / "machine" / machine), ProcessProfile(p / "process" / process), FilamentProfile(p / "filament" / filament))
