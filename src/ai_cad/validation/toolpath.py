"""G-code / slice-output analysis and CAD cross-checks (Phase C6). Offline analysis of files only - nothing is ever sent to a printer.

The parser tracks the modal state a Bambu/Marlin-style stream needs to be read correctly:
  * G90/G91 (absolute/relative XYZ), M82/M83 (absolute/relative E), G92 (position / extruder offset reset),
  * G0/G1 (linear) and G2/G3 (arcs, sampled), G20/G21 (units; inches are rejected -> REVIEW),
  * extrusion (E increases while XY moves), retraction (E decreases), travel (no extrusion).
Model extents are computed only from extrusion moves in the *model section*: after `MACHINE_START_GCODE_END` (or the first layer marker) and
before `MACHINE_END_GCODE_START`, and only for model features (not Custom / Skirt / Brim / Prime tower / Flush / Wipe). Homing, wipe, purge
and the nozzle-load line therefore never count against the part envelope.
"""
from __future__ import annotations

import math
import re
import zipfile
from dataclasses import dataclass, field
from pathlib import Path
from typing import Any, Optional

import numpy as np

from .context import ValidationContext
from .findings import Finding, Method
from .result import FAIL, PASS, REVIEW, SKIPPED, WARNING

NON_MODEL_FEATURES = {"Custom", "Skirt", "Brim", "Prime tower", "Flush", "Wipe", "Wipe tower", "Priming"}
SUPPORT_FEATURES = {"Support", "Support interface", "Support transition"}
_NUM = re.compile(r"([A-Za-z])\s*(-?\d*\.?\d+(?:[eE][-+]?\d+)?)")


@dataclass
class LayerStat:
    index: int
    z: float
    extrude_len: float = 0.0
    moves: int = 0
    features: dict[str, float] = field(default_factory=dict)
    xmin: float = math.inf
    ymin: float = math.inf
    xmax: float = -math.inf
    ymax: float = -math.inf


@dataclass
class GcodeStats:
    path: str
    slicer_header: str = ""
    total_layers_header: Optional[int] = None
    max_z_header: Optional[float] = None
    est_time_header: str = ""
    layers: list[LayerStat] = field(default_factory=list)
    feature_len_mm: dict[str, float] = field(default_factory=dict)
    model_bbox: Optional[list[float]] = None           # xmin,ymin,zmin,xmax,ymax,zmax of model extrusions
    all_extrusion_bbox: Optional[list[float]] = None   # including skirt / brim / custom in the model section
    first_layer_bbox: Optional[list[float]] = None
    first_layer_len_mm: float = 0.0
    n_lines: int = 0
    n_extrude: int = 0
    n_retract: int = 0
    n_travel: int = 0
    n_arcs: int = 0
    units_inches: bool = False
    g92_xyz: bool = False
    start_marker_found: bool = False
    end_marker_found: bool = False
    executable_end: bool = False
    unknown_motion_modes: list[str] = field(default_factory=list)
    section_counts: dict[str, int] = field(default_factory=dict)
    model_extrude_len_mm: float = 0.0
    notes: list[str] = field(default_factory=list)

    def to_dict(self) -> dict[str, Any]:
        d = self.__dict__.copy()
        d["layers"] = [{"index": l.index, "z": l.z, "extrude_len_mm": round(l.extrude_len, 3), "moves": l.moves, "features": {k: round(v, 3) for k, v in l.features.items()}} for l in self.layers]
        return d

    @property
    def empty_layers(self) -> list[int]:
        return [l.index for l in self.layers if l.extrude_len <= 1e-6 and l.index > 0]

    @property
    def support_len_mm(self) -> float:
        return sum(v for k, v in self.feature_len_mm.items() if k in SUPPORT_FEATURES)


def _words(line: str) -> dict[str, float]:
    code = line.split(";", 1)[0]
    return {m.group(1).upper(): float(m.group(2)) for m in _NUM.finditer(code)}


def _bbox_add(bb: Optional[list[float]], x: float, y: float, z: float) -> list[float]:
    if bb is None:
        return [x, y, z, x, y, z]
    bb[0], bb[1], bb[2] = min(bb[0], x), min(bb[1], y), min(bb[2], z)
    bb[3], bb[4], bb[5] = max(bb[3], x), max(bb[4], y), max(bb[5], z)
    return bb


def _arc_points(x0, y0, x1, y1, i, j, cw, n=24):
    cx, cy = x0 + i, y0 + j
    r = math.hypot(x0 - cx, y0 - cy)
    a0, a1 = math.atan2(y0 - cy, x0 - cx), math.atan2(y1 - cy, x1 - cx)
    if cw:
        if a1 >= a0:
            a1 -= 2 * math.pi
    elif a1 <= a0:
        a1 += 2 * math.pi
    if abs(a1 - a0) < 1e-9:
        a1 = a0 + (-2 * math.pi if cw else 2 * math.pi)
    return [(cx + r * math.cos(a0 + (a1 - a0) * k / n), cy + r * math.sin(a0 + (a1 - a0) * k / n)) for k in range(n + 1)]


def parse_gcode(path: str | Path) -> GcodeStats:
    p = Path(path)
    st = GcodeStats(str(p))
    absxyz, abse = True, False        # Marlin default; Bambu start code sets G90 / M83 explicitly
    x = y = z = e = 0.0
    section = "start"
    feature = "Custom"
    layer: Optional[LayerStat] = None
    pending_z: Optional[float] = None
    sc = {"start": 0, "model": 0, "end": 0}
    first_layer_done = False
    with p.open("r", errors="replace") as fh:
        for raw in fh:
            st.n_lines += 1
            line = raw.strip()
            if not line:
                continue
            if line.startswith(";"):
                low = line[1:].strip()
                if low.startswith("BambuStudio") or low.startswith("OrcaSlicer") or low.startswith("PrusaSlicer"):
                    st.slicer_header = low
                elif low.startswith("model printing time"):
                    st.est_time_header = low
                elif low.startswith("total layer number"):
                    try:
                        st.total_layers_header = int(low.split(":")[1])
                    except ValueError:
                        pass
                elif low.startswith("max_z_height"):
                    try:
                        st.max_z_header = float(low.split(":")[1])
                    except ValueError:
                        pass
                elif low.startswith("MACHINE_START_GCODE_END"):
                    section, st.start_marker_found = "model", True
                elif low.startswith("MACHINE_END_GCODE_START"):
                    section, st.end_marker_found = "end", True
                elif low.startswith("EXECUTABLE_BLOCK_END"):
                    st.executable_end = True
                elif low.startswith("FEATURE:"):
                    feature = low.split(":", 1)[1].strip()
                elif low.startswith("Z_HEIGHT:") or low.startswith("LAYER_CHANGE"):
                    if low.startswith("Z_HEIGHT:"):
                        try:
                            pending_z = float(low.split(":")[1])
                        except ValueError:
                            pending_z = None
                    if section == "start" and not st.start_marker_found:
                        section = "model"   # file without explicit start marker: first layer marker starts the model
                    if low.startswith("Z_HEIGHT:") and section == "model":
                        if layer is not None and not first_layer_done:
                            first_layer_done = True
                        layer = LayerStat(len(st.layers), pending_z if pending_z is not None else z)
                        st.layers.append(layer)
                continue
            w = _words(line)
            cmd = line.split(None, 1)[0].upper().split(";")[0]
            sc[section if section in sc else "model"] += 1
            if cmd == "G90":
                absxyz = True
                continue
            if cmd == "G91":
                absxyz = False
                continue
            if cmd == "M82":
                abse = True
                continue
            if cmd == "M83":
                abse = False
                continue
            if cmd == "G20":
                st.units_inches = True
                continue
            if cmd == "G21":
                continue
            if cmd == "G92":
                if "E" in w:
                    e = w["E"]
                if "X" in w:
                    x, st.g92_xyz = w["X"], True
                if "Y" in w:
                    y, st.g92_xyz = w["Y"], True
                if "Z" in w:
                    z, st.g92_xyz = w["Z"], True
                continue
            if cmd in ("G28", "G29", "G380", "G38"):
                # homing / probing: absolute position unknown until next absolute move; they are outside the model section
                continue
            if cmd not in ("G0", "G1", "G2", "G3"):
                continue
            nx, ny, nz = x, y, z
            if "X" in w:
                nx = w["X"] if absxyz else x + w["X"]
            if "Y" in w:
                ny = w["Y"] if absxyz else y + w["Y"]
            if "Z" in w:
                nz = w["Z"] if absxyz else z + w["Z"]
            de = 0.0
            if "E" in w:
                de = (w["E"] - e) if abse else w["E"]
                e = w["E"] if abse else e + w["E"]
            xy_move = math.hypot(nx - x, ny - y)
            pts = [(x, y), (nx, ny)]
            seglen = xy_move
            if cmd in ("G2", "G3"):
                st.n_arcs += 1
                if "I" in w or "J" in w:
                    pts = _arc_points(x, y, nx, ny, w.get("I", 0.0), w.get("J", 0.0), cmd == "G2")
                    seglen = sum(math.hypot(pts[k + 1][0] - pts[k][0], pts[k + 1][1] - pts[k][1]) for k in range(len(pts) - 1))
            if de > 1e-9 and (seglen > 1e-9 or abs(nz - z) > 1e-9):
                st.n_extrude += 1
                if section == "model":
                    for (px, py) in pts:
                        st.all_extrusion_bbox = _bbox_add(st.all_extrusion_bbox, px, py, nz)
                    if feature not in NON_MODEL_FEATURES:
                        for (px, py) in pts:
                            st.model_bbox = _bbox_add(st.model_bbox, px, py, nz)
                        st.model_extrude_len_mm += seglen
                        st.feature_len_mm[feature] = st.feature_len_mm.get(feature, 0.0) + seglen
                    if layer is not None:
                        layer.moves += 1
                        if feature not in NON_MODEL_FEATURES:
                            layer.extrude_len += seglen
                            layer.features[feature] = layer.features.get(feature, 0.0) + seglen
                            for (px, py) in pts:
                                layer.xmin, layer.xmax = min(layer.xmin, px), max(layer.xmax, px)
                                layer.ymin, layer.ymax = min(layer.ymin, py), max(layer.ymax, py)
                            if layer.index == 0:
                                st.first_layer_len_mm += seglen
                                for (px, py) in pts:
                                    st.first_layer_bbox = _bbox_add(st.first_layer_bbox, px, py, nz)
            elif de < -1e-9:
                st.n_retract += 1
            else:
                st.n_travel += 1
            x, y, z = nx, ny, nz
    st.section_counts = sc
    if st.units_inches:
        st.notes.append("G20 (inches) seen; extents not trustworthy")
    return st


# ------------------------------------------------------------------------------------------------ package integrity
def check_integrity(gcode: Optional[str | Path], threemf: Optional[str | Path], stats: Optional[GcodeStats] = None) -> list[Finding]:
    out: list[Finding] = []
    if gcode:
        g = Path(gcode)
        if not g.exists() or g.stat().st_size == 0:
            out.append(Finding("slicer.gcode_integrity", "Slicer", FAIL, f"G-code file missing or empty: {g}", Method.SLICER_DERIVED, confidence=1.0))
        else:
            s = stats or parse_gcode(g)
            probs = []
            if not s.slicer_header:
                probs.append("no slicer version header")
            if not s.start_marker_found:
                probs.append("no MACHINE_START_GCODE_END marker")
            if not s.end_marker_found:
                probs.append("no MACHINE_END_GCODE_START marker")
            if not s.executable_end:
                probs.append("no EXECUTABLE_BLOCK_END marker (file may be truncated)")
            if s.total_layers_header is not None and s.total_layers_header != len(s.layers):
                probs.append(f"header says {s.total_layers_header} layers, parsed {len(s.layers)}")
            if s.n_extrude == 0:
                probs.append("no extrusion moves")
            if probs:
                fatal = (s.n_extrude == 0) or (not s.executable_end and s.start_marker_found and not s.end_marker_found)
                out.append(Finding("slicer.gcode_integrity", "Slicer", FAIL if fatal else REVIEW, "G-code structure: " + "; ".join(probs), Method.SLICER_DERIVED,
                                   evidence={"problems": probs}, confidence=0.9))
            else:
                out.append(Finding("slicer.gcode_integrity", "Slicer", PASS, f"G-code complete: {len(s.layers)} layers, header/start/end/executable markers present, {s.n_extrude} extrusion moves",
                                   Method.SLICER_DERIVED, actual_value=len(s.layers), unit="layers"))
    if threemf:
        t = Path(threemf)
        try:
            with zipfile.ZipFile(t) as z:
                bad = z.testzip()
                names = set(z.namelist())
                need = {"3D/3dmodel.model", "Metadata/project_settings.config"}
                miss = sorted(need - names)
                has_g = any(n.endswith(".gcode") for n in names)
                if bad or miss:
                    out.append(Finding("slicer.3mf_integrity", "Slicer", FAIL, f"3MF damaged: bad member {bad}, missing {miss}", Method.SLICER_DERIVED))
                else:
                    out.append(Finding("slicer.3mf_integrity", "Slicer", PASS if has_g else REVIEW,
                                       f"3MF opens, CRC ok, {len(names)} members" + ("" if has_g else "; no embedded G-code (geometry/settings project only)"), Method.SLICER_DERIVED,
                                       actual_value=len(names), unit="members"))
        except (zipfile.BadZipFile, OSError) as exc:
            out.append(Finding("slicer.3mf_integrity", "Slicer", FAIL, f"3MF unreadable: {exc}", Method.SLICER_DERIVED))
    return out


def read_slicer_warnings(log_path: Optional[str | Path]) -> list[str]:
    """Slicer log lines of level [warning]/[error], minus known-benign headless noise (no OpenGL, no AMS colours)."""
    if not log_path or not Path(log_path).exists():
        return []
    benign = ("cli mode", "no filament colors", "default to organic support", "OSMesa", "GLFW", "Library not found")
    out = []
    for ln in Path(log_path).read_text(errors="replace").splitlines():
        if ("[warning]" in ln or "[error]" in ln) and not any(b in ln for b in benign):
            out.append(re.sub(r"^(\[[^\]]*\]\s*)+", "", ln).strip())
    return out


# ------------------------------------------------------------------------------------------------ cross-checks
def _overlaps_excl(bb, vol) -> Optional[tuple]:
    for r in vol.exclude:
        x0, y0, x1, y1 = r
        if bb[0] < x1 and bb[3] > x0 and bb[1] < y1 and bb[4] > y0:
            return r
    return None


def cross_check(stats: GcodeStats, ctx: ValidationContext, mesh_bounds: Optional[np.ndarray] = None, cad_findings: Optional[list[Finding]] = None,
                slice_log: Optional[str | Path] = None, process_support_enabled: Optional[bool] = None, part_id: str = "") -> list[Finding]:
    """Compare the G-code (model extrusions only) against the CAD mesh bounds, the effective build volume and the CAD predictions.

    `mesh_bounds` is the (2,3) min/max array of the mesh *as sliced* (the oriented model)."""
    out: list[Finding] = []
    lw, lh = ctx.line_width, ctx.layer_height
    vol = ctx.build_volume
    if stats.units_inches or stats.g92_xyz:
        why = "G20 inches" if stats.units_inches else "G92 XYZ offset reset in the stream"
        out.append(Finding("slicer.format", "Slicer", REVIEW, f"stream uses {why}; coordinate-dependent checks are not reliable", Method.SLICER_DERIVED, part_id=part_id,
                           evidence={"units_inches": stats.units_inches, "g92_xyz": stats.g92_xyz}, confidence=0.3))
    mb = stats.model_bbox
    if mb is None:
        out.append(Finding("slicer.model_extents", "Slicer", FAIL, "no model extrusion found in the model section", Method.SLICER_DERIVED, part_id=part_id))
        return out
    eb = stats.all_extrusion_bbox or mb
    # build-volume check on *everything extruded in the model section* (skirt/brim included; start-code purge excluded by the section logic)
    pn = 0.5 * lw
    inside = eb[0] - pn >= vol.x_min - 1e-6 and eb[3] + pn <= vol.x_max + 1e-6 and eb[1] - pn >= vol.y_min - 1e-6 and eb[4] + pn <= vol.y_max + 1e-6 and eb[5] <= vol.height + 1e-6
    hit = _overlaps_excl(eb, vol)
    ev = {"model_bbox": [round(v, 3) for v in mb], "all_extrusion_bbox": [round(v, 3) for v in eb], "volume": ctx.to_dict().get("build_volume"), "printer": ctx.printer_name,
          "profile_nominal": ctx.nominal, "ignored_sections": "machine start/end code (homing, wipe, purge, nozzle load line) excluded"}
    if inside and not hit:
        out.append(Finding("slicer.toolpath_in_volume", "Slicer", PASS, f"toolpath (model section) lies inside the effective volume {vol.size} and outside the exclusion zones", Method.SLICER_DERIVED, part_id=part_id,
                           evidence=ev, location={"bbox": ev["all_extrusion_bbox"]}))
    else:
        out.append(Finding("slicer.toolpath_in_volume", "Slicer", FAIL, "model-section toolpath leaves the effective build volume" + (f" / enters exclusion rectangle {hit}" if hit else ""), Method.SLICER_DERIVED,
                           part_id=part_id, evidence=ev, location={"bbox": ev["all_extrusion_bbox"]}, suggested_fix="move/rotate/split the model (check the printer profile's exclusion zones)"))
    if mesh_bounds is not None:
        size = np.asarray(mesh_bounds[1], float) - np.asarray(mesh_bounds[0], float)
        gsz = np.array([mb[3] - mb[0], mb[4] - mb[1], mb[5] - mb[2]])
        # extrusion centre-lines lie ~half a line width inside the surface; z is the layer top
        dxy = gsz[:2] - size[:2]
        okxy = bool(np.all(dxy <= 0.3 + 1e-6) and np.all(dxy >= -(lw + 0.3)))
        okz = abs(gsz[2] - size[2]) <= lh + 0.05 or (size[2] - gsz[2]) <= lh + 0.05 and gsz[2] <= size[2] + 0.05
        st = PASS if (okxy and okz) else (FAIL if (np.any(dxy > 1.0) or abs(gsz[2] - size[2]) > 3 * lh) else WARNING)
        out.append(Finding("slicer.size_consistency", "Slicer", st, f"G-code model extents {gsz.round(2).tolist()} mm vs CAD mesh {size.round(2).tolist()} mm (centre-line expected within [-{lw + 0.3:.2f}, +0.3] mm XY, +-{lh:.2f} mm Z)",
                           Method.SLICER_DERIVED, part_id=part_id, expected_value=size.round(3).tolist(), actual_value=gsz.round(3).tolist(), unit="mm", evidence={"delta_xy": dxy.round(3).tolist()},
                           suggested_fix="check units / scaling of the imported file" if st != PASS else ""))
    empt = stats.empty_layers
    if empt:
        out.append(Finding("slicer.empty_layers", "Slicer", WARNING, f"{len(empt)} layer(s) without model extrusion: {empt[:10]}", Method.SLICER_DERIVED, part_id=part_id, actual_value=len(empt),
                           location={"layer_indices": empt[:50]}, suggested_fix="check for disconnected/floating geometry or slicing errors"))
    else:
        out.append(Finding("slicer.empty_layers", "Slicer", PASS, f"all {len(stats.layers)} layers contain model extrusion", Method.SLICER_DERIVED, part_id=part_id, actual_value=0))
    fl = stats.first_layer_bbox
    if fl:
        out.append(Finding("slicer.first_layer", "Slicer", PASS if stats.first_layer_len_mm > 0 else FAIL, f"first layer: {stats.first_layer_len_mm:.0f} mm of extrusion, footprint {[round(v, 1) for v in fl]}",
                           Method.SLICER_DERIVED, part_id=part_id, actual_value=round(stats.first_layer_len_mm, 1), unit="mm", evidence={"bbox": fl}))
    elif stats.layers:
        out.append(Finding("slicer.first_layer", "Slicer", FAIL, "no extrusion on the first layer", Method.SLICER_DERIVED, part_id=part_id))
    # slicer markers vs CAD predictions
    fl_len = stats.feature_len_mm
    out.append(Finding("slicer.support_markers", "Slicer", PASS if fl_len.get("Support", 0.0) == 0 else REVIEW,
                       "no support extrusion in G-code" if fl_len.get("Support", 0.0) == 0 else f"G-code contains {stats.support_len_mm:.0f} mm of support extrusion", Method.SLICER_DERIVED, part_id=part_id,
                       actual_value=round(stats.support_len_mm, 1), unit="mm", evidence={"support_enabled_in_process": process_support_enabled}))
    br = fl_len.get("Bridge", 0.0) + fl_len.get("Overhang wall", 0.0)
    out.append(Finding("slicer.bridge_markers", "Slicer", REVIEW if br > 0 else PASS, f"slicer flagged {fl_len.get('Bridge', 0.0):.0f} mm bridge and {fl_len.get('Overhang wall', 0.0):.0f} mm overhang-wall extrusion" if br else "no bridge / overhang-wall extrusion flagged",
                       Method.SLICER_DERIVED, part_id=part_id, actual_value=round(br, 1), unit="mm"))
    fs = fl_len.get("Floating vertical shell", 0.0)
    out.append(Finding("slicer.floating_shell", "Slicer", WARNING if fs > 0 else PASS, f"slicer flagged {fs:.0f} mm of 'Floating vertical shell' extrusion (a shell without a supporting layer below)" if fs else "no floating vertical shell",
                       Method.SLICER_DERIVED, part_id=part_id, actual_value=round(fs, 1), unit="mm", suggested_fix="orient or support the floating region" if fs else ""))
    if cad_findings:
        pred_island = [f for f in cad_findings if "print.unsupported_island" in f.rule_id and f.status in (FAIL, WARNING)]
        pred_over = [f for f in cad_findings if "print.overhang" in f.rule_id and f.status in (FAIL, WARNING)]
        slicer_signal = (fs > 0) or (stats.support_len_mm > 0) or (br > 0)
        if (pred_island or pred_over) and not slicer_signal:
            out.append(Finding("slicer.cross_overhang", "Slicer", REVIEW, "CAD predicted overhang/island risk but the slicer output shows no support/bridge/floating marker (prediction may be conservative, or the slicer bridged it)",
                               Method.SLICER_DERIVED, part_id=part_id, evidence={"cad_rules": [f.rule_id for f in pred_island + pred_over]}, confidence=0.5))
        elif slicer_signal and not (pred_island or pred_over):
            out.append(Finding("slicer.cross_overhang", "Slicer", REVIEW, "slicer shows support/bridge/floating markers that the CAD heuristics did not predict", Method.SLICER_DERIVED, part_id=part_id, confidence=0.5))
        else:
            out.append(Finding("slicer.cross_overhang", "Slicer", PASS, "CAD overhang prediction and slicer markers agree" + (" (both show risk)" if slicer_signal else " (both clean)"), Method.SLICER_DERIVED, part_id=part_id, confidence=0.6))
        thin = [f for f in cad_findings if f.category == "WallThickness" and isinstance(f.actual_value, (int, float)) and f.status in (FAIL, WARNING)]
        if thin:
            tmin = min(float(f.actual_value) for f in thin)
            gap = fl_len.get("Gap infill", 0.0)
            risk = tmin < 0.5 * lw
            out.append(Finding("slicer.cross_thin_wall", "Slicer", WARNING if risk else REVIEW,
                               f"CAD thinnest wall {tmin:.2f} mm (line width {lw:.2f} mm): " + ("below half a line width, the slicer may drop it entirely" if risk else "slicer may print it as a single wall or gap fill") + f"; gap-fill extrusion in G-code: {gap:.0f} mm. Verify in the slicer preview.",
                               Method.SLICER_DERIVED, part_id=part_id, actual_value=round(tmin, 3), unit="mm", confidence=0.5, evidence={"gap_infill_mm": gap}))
    warns = read_slicer_warnings(slice_log)
    if warns:
        out.append(Finding("slicer.warnings", "Slicer", REVIEW, f"{len(warns)} slicer warning/error line(s): {warns[0][:120]}", Method.SLICER_DERIVED, part_id=part_id, evidence={"lines": warns[:20]}))
    else:
        out.append(Finding("slicer.warnings", "Slicer", PASS, "no actionable slicer warnings (known headless noise excluded)" if slice_log else "slicer log not provided", Method.SLICER_DERIVED if slice_log else Method.MANUAL, part_id=part_id))
    return out


def feedback_from_slice_result(res: Any, ctx: ValidationContext, mesh_bounds: Optional[np.ndarray] = None, cad_findings: Optional[list[Finding]] = None, part_id: str = "") -> tuple[Optional[GcodeStats], list[Finding]]:
    """Turn a `SliceResult` (Phase B6 SDK) into findings. Never fails hard on unparsable output - it reports REVIEW/FAIL findings instead."""
    out: list[Finding] = []
    if not getattr(res, "ok", False):
        out.append(Finding("slicer.status", "Slicer", FAIL, f"slice failed: {getattr(res, 'errors', None) or 'unknown error'}", Method.SLICER_DERIVED, part_id=part_id,
                           evidence={"kind": getattr(res, "error_kind", "")}))
        return None, out
    out.append(Finding("slicer.status", "Slicer", PASS, f"slice succeeded in {getattr(res, 'wall_seconds', 0.0):.1f} s wall; est. print time {getattr(res, 'time_s', None)} s, filament {getattr(res, 'filament_g', None)} g",
                       Method.SLICER_DERIVED, part_id=part_id, evidence={"est_print_time_s": getattr(res, "time_s", None), "slice_wall_s": getattr(res, "wall_seconds", None), "filament_g": getattr(res, "filament_g", None)}))
    gc = getattr(res, "gcode", None)
    if not gc or not Path(gc).exists():
        out.append(Finding("slicer.gcode_integrity", "Slicer", REVIEW, "no G-code file in the slice result (3MF-only run)", Method.SLICER_DERIVED, part_id=part_id))
        out += check_integrity(None, getattr(res, "threemf", None))
        return None, out
    stats = parse_gcode(gc)
    out += check_integrity(gc, getattr(res, "threemf", None), stats)
    log = Path(res.log) if getattr(res, "log", None) else Path(gc).parent / "slice.log"
    out += cross_check(stats, ctx, mesh_bounds, cad_findings, log if log.exists() else None, ctx.support_enabled_in_profile, part_id)
    return stats, out
