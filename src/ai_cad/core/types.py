"""Part and result dataclasses shared across the SDK."""
from __future__ import annotations

from dataclasses import dataclass, field
from pathlib import Path
from typing import Any, Optional

from .geometry import Geometry, Vec3


@dataclass
class Part:
    """A named solid in its own *part coordinate system* (original part coordinates).

    `ref_points` and `frames` live in part coordinates; the assembly layer maps them to assembly coordinates.
    """

    name: str
    geometry: Geometry
    material: Optional[str] = None
    ref_points: dict[str, Vec3] = field(default_factory=dict)
    frames: dict[str, "Frame"] = field(default_factory=dict)
    metadata: dict[str, Any] = field(default_factory=dict)
    # Pose used for printing (print coordinates); never applied to assembly checks.
    print_geometry: Optional[Geometry] = None

    def printable(self) -> Geometry:
        return self.print_geometry if self.print_geometry is not None else self.geometry


@dataclass(frozen=True)
class Frame:
    """Named coordinate frame: origin plus x/z axis directions (y = z x x)."""

    origin: Vec3 = (0.0, 0.0, 0.0)
    x_dir: Vec3 = (1.0, 0.0, 0.0)
    z_dir: Vec3 = (0.0, 0.0, 1.0)


@dataclass
class ExportResult:
    ok: bool
    files: dict[str, Path] = field(default_factory=dict)
    seconds: float = 0.0
    errors: list[str] = field(default_factory=list)

    def __bool__(self) -> bool:
        return self.ok


@dataclass
class ValidationResult:
    """Outcome of geometry validation; `report` is the full JSON-able dict from validation.runner."""

    overall: str
    counts: dict[str, int] = field(default_factory=dict)
    report: dict[str, Any] = field(default_factory=dict)
    json_path: Optional[Path] = None
    seconds: float = 0.0

    @property
    def passed(self) -> bool:
        return self.overall != "FAIL"


@dataclass
class SliceResult:
    ok: bool
    model: str = ""
    return_code: Optional[int] = None
    time_s: Optional[float] = None
    filament_g: Optional[float] = None
    filament_mm: Optional[float] = None
    support_detected: Optional[bool] = None
    gcode: Optional[Path] = None
    threemf: Optional[Path] = None
    result_json: Optional[Path] = None
    log: Optional[Path] = None
    wall_seconds: float = 0.0
    slicer_version: str = ""
    profiles: dict[str, str] = field(default_factory=dict)
    errors: list[str] = field(default_factory=list)
    warnings: list[str] = field(default_factory=list)
    extra: dict[str, Any] = field(default_factory=dict)

    def to_dict(self) -> dict[str, Any]:
        d = {k: (str(v) if isinstance(v, Path) else v) for k, v in self.__dict__.items()}
        return d
