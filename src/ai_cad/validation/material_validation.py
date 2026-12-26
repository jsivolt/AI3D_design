"""Material-aware validation helpers (Phase C7): provenance of every rule used, the strongest manufacturing statement the data can
support, material comparison and prefilled calibration record sheets. Physical calibration stays PENDING until real measurements are imported."""
from __future__ import annotations

import csv
from pathlib import Path
from typing import Any, Iterable, Optional

from ..materials.db import CSV_FIELDS, MaterialStore, default_profiles, record_template_rows
from .context import ValidationContext
from .findings import Finding, Method
from .result import REVIEW, WARNING

SUPPORTED = ("PLA", "PETG", "ABS", "ASA", "TPU", "PA")
RULE_KEYS = ("nozzle_mm", "layer_height_mm", "line_width_mm", "min_wall_mm", "min_feature_mm", "sliding_gap_mm", "press_gap_mm",
             "screw_hole_comp_mm", "xy_dev_mm", "z_dev_mm", "bridge_max_mm", "overhang_deg")


def context_for_material(material: str, store: Optional[MaterialStore] = None, printer_profile: bool = True) -> ValidationContext:
    """Context using the named material. With a store, its latest version is used (MEASURED if calibrated); otherwise the built-in ASSUMED default."""
    m = material.upper()
    if m not in SUPPORTED:
        from ..errors import MaterialError
        raise MaterialError(f"unsupported material {material!r}; supported: {list(SUPPORTED)}")
    prof = None
    if store is not None:
        keys = [k for k in store.keys() if k.split("_")[0].upper() == m]
        if keys:
            prof = store.load(sorted(keys)[0])
    if prof is None:
        prof = next(p for p in default_profiles() if p.material.upper() == m)
    return ValidationContext.from_printerbot(prof) if printer_profile else ValidationContext.nominal_context(prof)


def rule_table(ctx: ValidationContext) -> list[dict[str, Any]]:
    return [{"rule": k, **ctx.rules.get(k).to_dict()} for k in RULE_KEYS]


def manufacturing_statement(ctx: ValidationContext) -> dict[str, Any]:
    """What may be concluded from this context. 'verified_conclusion_allowed' is True only if every rule is VERIFIED and calibration is done."""
    rs = ctx.rules
    allowed = rs.weakest_status().value == "VERIFIED" and rs.calibrated and rs.physical_calibration == "DONE"
    return {"material": rs.material, "weakest_status": rs.weakest_status().value, "max_conclusion": rs.max_conclusion(),
            "physical_calibration": rs.physical_calibration, "verified_conclusion_allowed": bool(allowed)}


def material_findings(ctx: ValidationContext) -> list[Finding]:
    rs, ms = ctx.rules, manufacturing_statement(ctx)
    low = [k for k in RULE_KEYS if rs.get(k).status.value in ("ASSUMED", "VENDOR_RECOMMENDED")]
    out = [Finding("ctx.material_rules", "Material", WARNING if ms["weakest_status"] == "ASSUMED" else REVIEW,
                   f"material rules for {rs.material} rest on {ms['weakest_status']} data ({ms['max_conclusion']}); {len(low)}/{len(RULE_KEYS)} rules are ASSUMED or VENDOR_RECOMMENDED. "
                   "Results are not VERIFIED manufacturing conclusions.", Method.MANUAL if not ms["verified_conclusion_allowed"] else Method.EXACT,
                   actual_value=ms["weakest_status"], expected_value="VERIFIED", evidence={**rs.to_dict(), "statement": ms},
                   suggested_fix="print the calibration models, measure, and import the results (materials import)")]
    if ms["physical_calibration"] != "DONE":
        out.append(Finding("material.physical_calibration", "Material", REVIEW, f"physical calibration for {rs.material} is PENDING: no real print/measurement data imported; "
                           "clearances, hole compensation and wall limits are software assumptions", Method.MANUAL, actual_value="PENDING", expected_value="DONE", evidence=ms,
                           suggested_fix="print the Phase A6 tolerance set, fill the record sheet, run `materials import`"))
    return out


def compare_materials(materials: Iterable[str] = SUPPORTED, printer_profile: bool = False) -> dict[str, dict[str, Any]]:
    """Rule values per material for the same printer context; a quick way to see which materials tighten which limits."""
    out = {}
    for m in materials:
        c = context_for_material(m, None, printer_profile)
        out[m] = {k: c.rules[k] for k in RULE_KEYS} | {"weakest_status": c.rules.weakest_status().value}
    return out


def prefilled_record_sheet(path: str | Path, material_key: str, printer: str = "Bambu Lab P1S", nozzle_mm: float = 0.4, layer_mm: float = 0.2) -> Path:
    """Blank calibration record (A6 clearances x 5 test types) with only the setup columns filled. Measured columns stay EMPTY."""
    p = Path(path)
    p.parent.mkdir(parents=True, exist_ok=True)
    with open(p, "w", newline="") as f:
        w = csv.DictWriter(f, CSV_FIELDS)
        w.writeheader()
        for r in record_template_rows():
            r.update(material_key=material_key, printer=printer, nozzle_mm=str(nozzle_mm), layer_mm=str(layer_mm))
            w.writerow(r)
    return p
