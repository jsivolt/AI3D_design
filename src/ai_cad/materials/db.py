"""Material / printer / tolerance database. Initial values are ASSUMED and only for software testing.
Measured fields stay None until a human enters real measurements; nothing here is calibrated."""
from __future__ import annotations

import csv
import json
import math
import statistics
from datetime import date
from enum import Enum
from pathlib import Path
from typing import Any, Iterable, Optional

from pydantic import BaseModel, ConfigDict, Field, field_validator, model_validator

from ..errors import MaterialError


class DataStatus(str, Enum):
    ASSUMED = "ASSUMED"
    VENDOR_RECOMMENDED = "VENDOR_RECOMMENDED"
    MEASURED = "MEASURED"
    VERIFIED = "VERIFIED"


class _M(BaseModel):
    model_config = ConfigDict(extra="forbid", use_enum_values=False)


class ToleranceValues(_M):
    """All values in mm. None = not determined."""
    sliding_fit_gap: Optional[float] = Field(None, ge=0, le=2)
    press_fit_gap: Optional[float] = Field(None, ge=0, le=2)
    screw_hole_compensation: Optional[float] = Field(None, ge=-1, le=2, description="added to nominal clearance-hole diameter")
    xy_deviation: Optional[float] = Field(None, ge=-2, le=2, description="measured - nominal, XY")
    z_deviation: Optional[float] = Field(None, ge=-2, le=2, description="measured - nominal, Z")
    min_wall_thickness: Optional[float] = Field(None, gt=0, le=10)


class MaterialProfile(_M):
    schema_version: int = 1
    material: str = Field(description="PLA, PETG, ABS, ASA, TPU, PA ...")
    brand: Optional[str] = None
    product: Optional[str] = Field(None, description="specific product name/model")
    printer_model: str = "Bambu Lab P1S"
    nozzle_diameter_mm: float = Field(0.4, gt=0, le=2)
    layer_height_mm: float = Field(0.2, gt=0, le=1)
    nozzle_temp_c: Optional[float] = Field(None, ge=150, le=450)
    bed_temp_c: Optional[float] = Field(None, ge=0, le=150)
    print_speed_mm_s: Optional[float] = Field(None, gt=0, le=1000)
    tolerance: ToleranceValues = ToleranceValues()
    status: DataStatus = DataStatus.ASSUMED
    field_status: dict[str, DataStatus] = Field(default_factory=dict, description="per-field override of `status`")
    source: str = "initial software-test default; NOT calibrated"
    calibration_date: Optional[date] = None
    measured: dict[str, Optional[float]] = Field(default_factory=dict, description="measured values; empty until real measurements exist")
    awaiting_calibration: bool = True
    notes: str = ""
    version: int = 1

    @model_validator(mode="after")
    def _check(self):
        if self.status in (DataStatus.MEASURED, DataStatus.VERIFIED) and self.calibration_date is None:
            raise ValueError("MEASURED/VERIFIED profiles require calibration_date")
        if self.status in (DataStatus.MEASURED, DataStatus.VERIFIED) and not self.measured:
            raise ValueError("MEASURED/VERIFIED profiles require non-empty `measured`")
        if self.tolerance.sliding_fit_gap is not None and self.tolerance.press_fit_gap is not None \
                and self.tolerance.press_fit_gap > self.tolerance.sliding_fit_gap:
            raise ValueError("press_fit_gap must not exceed sliding_fit_gap")
        return self

    @property
    def key(self) -> str:
        return "_".join(x for x in (self.material, self.brand, self.product) if x).replace(" ", "-").lower()

    @property
    def is_calibrated(self) -> bool:
        return self.status in (DataStatus.MEASURED, DataStatus.VERIFIED) and not self.awaiting_calibration


# generic starting points for software tests; temperatures/speeds are broad typical ranges, tolerances generic FDM guesses
_DEFAULTS = {
    "PLA": dict(nozzle_temp_c=220, bed_temp_c=55, print_speed_mm_s=200, min_wall=0.8, slide=0.30, press=0.15, screw=0.2),
    "PETG": dict(nozzle_temp_c=250, bed_temp_c=70, print_speed_mm_s=150, min_wall=1.0, slide=0.35, press=0.20, screw=0.2),
    "ABS": dict(nozzle_temp_c=260, bed_temp_c=90, print_speed_mm_s=150, min_wall=1.2, slide=0.35, press=0.20, screw=0.25),
    "ASA": dict(nozzle_temp_c=260, bed_temp_c=90, print_speed_mm_s=150, min_wall=1.2, slide=0.35, press=0.20, screw=0.25),
    "TPU": dict(nozzle_temp_c=230, bed_temp_c=45, print_speed_mm_s=40, min_wall=1.2, slide=0.40, press=0.10, screw=0.1),
    "PA": dict(nozzle_temp_c=280, bed_temp_c=80, print_speed_mm_s=100, min_wall=1.2, slide=0.40, press=0.25, screw=0.3),
}


def default_profiles() -> list[MaterialProfile]:
    out = []
    for m, d in _DEFAULTS.items():
        out.append(MaterialProfile(
            material=m, product="generic (initial test profile)", nozzle_temp_c=d["nozzle_temp_c"], bed_temp_c=d["bed_temp_c"],
            print_speed_mm_s=d["print_speed_mm_s"],
            tolerance=ToleranceValues(sliding_fit_gap=d["slide"], press_fit_gap=d["press"], screw_hole_compensation=d["screw"],
                                      xy_deviation=None, z_deviation=None, min_wall_thickness=d["min_wall"]),
            field_status={"xy_deviation": DataStatus.ASSUMED, "z_deviation": DataStatus.ASSUMED},
            source="ASSUMED generic starting value for software tests; not vendor data, not measured",
            notes="xy/z deviation intentionally empty: no measurements exist yet. Awaiting manual calibration."))
    return out


# ------------------------------------------------------------------------------------------- store
class MaterialStore:
    """Versioned directory store: <root>/<key>/vNNN.json plus <root>/<key>/history.json. Existing versions are never overwritten."""

    def __init__(self, root: str | Path):
        self.root = Path(root)

    def _dir(self, key: str) -> Path:
        if not key or any(c in key for c in "/\\") or key.startswith("."):
            raise MaterialError(f"invalid profile key {key!r}")
        return self.root / key

    def versions(self, key: str) -> list[int]:
        d = self._dir(key)
        return sorted(int(p.stem[1:]) for p in d.glob("v[0-9][0-9][0-9].json")) if d.is_dir() else []

    def keys(self) -> list[str]:
        return sorted(p.name for p in self.root.iterdir() if p.is_dir()) if self.root.is_dir() else []

    def save(self, prof: MaterialProfile, reason: str = "") -> MaterialProfile:
        key = prof.key
        d = self._dir(key)
        d.mkdir(parents=True, exist_ok=True)
        v = (self.versions(key) or [0])[-1] + 1
        new = prof.model_copy(update={"version": v})
        path = d / f"v{v:03d}.json"
        with open(path, "x") as f:  # 'x' = refuse to overwrite
            f.write(new.model_dump_json(indent=2))
        hist = d / "history.json"
        h = json.loads(hist.read_text()) if hist.exists() else []
        h.append({"version": v, "saved": date.today().isoformat(), "status": new.status.value, "reason": reason or "update"})
        hist.write_text(json.dumps(h, indent=2))
        return new

    def load(self, key: str, version: Optional[int] = None) -> MaterialProfile:
        vs = self.versions(key)
        if not vs:
            raise MaterialError(f"no profile {key!r}")
        v = version or vs[-1]
        if v not in vs:
            raise MaterialError(f"{key}: version {v} not found (have {vs})")
        return MaterialProfile.model_validate_json((self._dir(key) / f"v{v:03d}.json").read_text())

    def history(self, key: str) -> list[dict[str, Any]]:
        h = self._dir(key) / "history.json"
        return json.loads(h.read_text()) if h.exists() else []

    def init_defaults(self) -> list[str]:
        """Install the ASSUMED defaults for materials that have no profile yet (never touches existing ones)."""
        added = []
        for p in default_profiles():
            if not self.versions(p.key):
                self.save(p, "initial ASSUMED defaults")
                added.append(p.key)
        return added


# ------------------------------------------------------------------------------------------- measurements
CLEARANCES_MM = (0.10, 0.15, 0.20, 0.25, 0.30, 0.35, 0.40, 0.50)  # same as Phase A6
TEST_TYPES = ("slot_gap", "cylinder_hole", "screw_hole", "wall_thickness", "sliding_fit")
CSV_FIELDS = ["sample_id", "test_type", "nominal_mm", "design_clearance_mm", "measured_mm", "fit_result", "orientation", "material_key",
              "printer", "nozzle_mm", "layer_mm", "measured_by", "measured_date", "instrument", "notes"]
FIT_RESULTS = ("", "too_tight", "press", "sliding", "loose", "free")


def record_template_rows() -> list[dict[str, str]]:
    """Blank record rows (one per test type x clearance); `measured_mm`/`fit_result` left EMPTY for the human."""
    rows = []
    for t in TEST_TYPES:
        for c in CLEARANCES_MM:
            rows.append({k: "" for k in CSV_FIELDS} | {"sample_id": f"{t}_{c:.2f}", "test_type": t, "design_clearance_mm": f"{c:.2f}"})
    return rows


def write_record_template(path: str | Path) -> Path:
    p = Path(path)
    p.parent.mkdir(parents=True, exist_ok=True)
    with open(p, "w", newline="") as f:
        w = csv.DictWriter(f, CSV_FIELDS)
        w.writeheader()
        w.writerows(record_template_rows())
    return p


class Measurement(_M):
    sample_id: str = Field(min_length=1)
    test_type: str
    nominal_mm: Optional[float] = Field(None, gt=0, le=500)
    design_clearance_mm: float = Field(ge=0, le=2)
    measured_mm: float = Field(gt=0, le=500)
    fit_result: str = ""
    orientation: str = ""
    material_key: str = Field(min_length=1)
    printer: str = ""
    nozzle_mm: Optional[float] = Field(None, gt=0, le=2)
    layer_mm: Optional[float] = Field(None, gt=0, le=1)
    measured_by: str = ""
    measured_date: Optional[date] = None
    instrument: str = ""
    notes: str = ""

    @field_validator("test_type")
    @classmethod
    def _tt(cls, v: str) -> str:
        if v not in TEST_TYPES:
            raise ValueError(f"test_type must be one of {TEST_TYPES}")
        return v

    @field_validator("fit_result")
    @classmethod
    def _fr(cls, v: str) -> str:
        if v not in FIT_RESULTS:
            raise ValueError(f"fit_result must be one of {FIT_RESULTS}")
        return v


class ImportReport(_M):
    accepted: list[Measurement] = []
    rejected: list[dict[str, Any]] = []
    skipped_blank: int = 0

    @property
    def ok(self) -> bool:
        return not self.rejected


def _norm(row: dict[str, Any]) -> dict[str, Any]:
    return {k: (None if (v is None or (isinstance(v, str) and v.strip() == "" and k in ("nominal_mm", "nozzle_mm", "layer_mm", "measured_date"))) else v)
            for k, v in row.items() if k in CSV_FIELDS}


def import_measurements(path: str | Path) -> ImportReport:
    """Validate CSV/JSON measurement data. Rows with an empty `measured_mm` (blank template rows) are skipped, not invented."""
    p = Path(path)
    try:
        if p.suffix.lower() == ".json":
            raw = json.loads(p.read_text())
            rows = raw["measurements"] if isinstance(raw, dict) else raw
        elif p.suffix.lower() == ".csv":
            with open(p, newline="") as f:
                rows = list(csv.DictReader(f))
        else:
            raise MaterialError(f"unsupported measurement file type {p.suffix!r} (use .csv or .json)")
    except (OSError, json.JSONDecodeError, KeyError, TypeError) as e:
        raise MaterialError(f"cannot read {p}: {e}")
    rep = ImportReport()
    for i, r in enumerate(rows, 1):
        if not isinstance(r, dict):
            rep.rejected.append({"row": i, "error": "row is not an object"})
            continue
        if str(r.get("measured_mm", "")).strip() == "":
            rep.skipped_blank += 1
            continue
        try:
            rep.accepted.append(Measurement.model_validate(_norm(r)))
        except Exception as e:
            rep.rejected.append({"row": i, "sample_id": r.get("sample_id"), "error": str(e).splitlines()[0:3]})
    return rep


def analyse(ms: Iterable[Measurement]) -> dict[str, Any]:
    """Statistics of (measured - nominal) per test type and design clearance. Only where nominal is given. Needs >=1 sample; stdev needs >=2."""
    groups: dict[tuple[str, float], list[float]] = {}
    for m in ms:
        if m.nominal_mm is None:
            continue
        groups.setdefault((m.test_type, m.design_clearance_mm), []).append(m.measured_mm - m.nominal_mm)
    out: dict[str, Any] = {}
    for (t, c), v in sorted(groups.items()):
        out.setdefault(t, {})[f"{c:.2f}"] = {"n": len(v), "mean_dev_mm": round(statistics.fmean(v), 4), "min_dev_mm": round(min(v), 4),
                                              "max_dev_mm": round(max(v), 4), "stdev_mm": round(statistics.stdev(v), 4) if len(v) > 1 else None}
    return out


def derive_updates(ms: list[Measurement]) -> dict[str, float]:
    """Suggest profile fields from real data: sliding_fit_gap = smallest design clearance labelled 'sliding'; press_fit_gap likewise for 'press'."""
    sug: dict[str, float] = {}
    for label, field in (("sliding", "sliding_fit_gap"), ("press", "press_fit_gap")):
        cs = [m.design_clearance_mm for m in ms if m.fit_result == label]
        if cs:
            sug[field] = min(cs)
    xy = [m.measured_mm - m.nominal_mm for m in ms if m.nominal_mm and m.test_type in ("cylinder_hole", "slot_gap", "wall_thickness")]
    if xy:
        sug["xy_deviation"] = round(statistics.fmean(xy), 4)
    return sug


def apply_measurements(store: MaterialStore, key: str, ms: list[Measurement], by: str = "", today: Optional[date] = None) -> MaterialProfile:
    """Create a NEW profile version with status MEASURED from validated measurements. Refuses empty input."""
    if not ms:
        raise MaterialError("no measurements: profile stays ASSUMED / awaiting calibration")
    base = store.load(key)
    upd = derive_updates(ms)
    tol = base.tolerance.model_copy(update=upd)
    fs = dict(base.field_status)
    for k in upd:
        fs[k] = DataStatus.MEASURED
    new = base.model_copy(update={"tolerance": tol, "field_status": fs, "status": DataStatus.MEASURED, "calibration_date": today or date.today(),
                                  "measured": {f"{m.sample_id}": m.measured_mm for m in ms}, "awaiting_calibration": False,
                                  "source": f"measurements by {by or 'unknown'} ({len(ms)} samples)"})
    MaterialProfile.model_validate(new.model_dump())
    return store.save(new, f"applied {len(ms)} measurements")
