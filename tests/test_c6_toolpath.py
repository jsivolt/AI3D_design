"""Phase C6: G-code parsing and slicer feedback."""
import zipfile
from pathlib import Path

import numpy as np
import pytest

from ai_cad.slicer import BambuSlicer, ProfileSet, discover_cli
from ai_cad.validation.context import ValidationContext
from ai_cad.validation.toolpath import check_integrity, cross_check, feedback_from_slice_result, parse_gcode, read_slicer_warnings

PROFILES = ProfileSet.from_printerbot()
HAVE = PROFILES.printer.path.is_file() and PROFILES.process.path.is_file() and PROFILES.filament.path.is_file() and discover_cli() is not None

HEAD = "; HEADER_BLOCK_START\n; BambuStudio 02.08.02.61\n; total layer number: {n}\n; HEADER_BLOCK_END\n; EXECUTABLE_BLOCK_START\n"
START_WIPE = ("; FEATURE: Custom\nG28\nG90\nM83\nG1 X300 Y-5 F9000\nG1 X-10 Y270 F9000\nG1 X20 Y1 Z0.8\nG1 E5 F300\nG1 X240 E15\nG92 E0\n"
              "; MACHINE_START_GCODE_END\n")
END = "; MACHINE_END_GCODE_START\nG1 X300 Y300 Z260\n; EXECUTABLE_BLOCK_END\n"


@pytest.fixture(scope="module")
def ctx():
    return ValidationContext.from_printerbot() if HAVE else ValidationContext.nominal_context()


def _gcode(tmp_path, body, layers=2, name="a.gcode"):
    p = tmp_path / name
    p.write_text(HEAD.format(n=layers) + START_WIPE + body + END)
    return p


SQUARE = ("; Z_HEIGHT: 0.2\n; FEATURE: Outer wall\nG1 X100 Y100 Z0.2\nG1 X120 Y100 E1\nG1 X120 Y120 E1\nG1 X100 Y120 E1\nG1 X100 Y100 E1\n"
          "; Z_HEIGHT: 0.4\n; FEATURE: Outer wall\nG1 Z0.4\nG1 X120 Y100 E1\nG1 X120 Y120 E1\nG1 X100 Y120 E1\nG1 X100 Y100 E1\n")


def test_start_code_wipe_and_purge_not_counted_as_model(tmp_path):
    s = parse_gcode(_gcode(tmp_path, SQUARE))
    assert s.model_bbox == pytest.approx([100, 100, 0.2, 120, 120, 0.4])
    assert len(s.layers) == 2 and s.executable_end and s.start_marker_found and s.end_marker_found
    assert s.n_extrude == 9 and s.model_extrude_len_mm == pytest.approx(160)


def test_relative_xyz_and_absolute_extruder_and_g92(tmp_path):
    body = ("M82\nG92 E0\n; Z_HEIGHT: 0.2\n; FEATURE: Outer wall\nG1 X50 Y50 Z0.2\nG1 X60 Y50 E0.5\nG1 E0.2\n"   # extrude then retract (abs E decreases)
            "G1 X70 Y50\nG1 E0.5\nG91\nG1 X10 Y0 E0.9\nG1 X0 Y10 E1.3\nG90\nG92 E0\nG1 X90 Y60 E0.5\n")
    s = parse_gcode(_gcode(tmp_path, body, 1))
    assert s.n_retract == 1
    assert s.model_bbox[0] == 50 and s.model_bbox[3] == 90
    # relative moves: (70,50) -> (80,50) -> (80,60); both extrude
    assert s.model_bbox[4] == 60 and s.n_extrude == 5


def test_travel_and_retraction_not_in_extents(tmp_path):
    body = "; Z_HEIGHT: 0.2\n; FEATURE: Outer wall\nG1 X100 Y100 Z0.2\nG1 X110 Y100 E1\nG1 E-0.8\nG0 X200 Y200\nG0 X110 Y100\nG1 E0.8\nG1 X110 Y110 E1\n"
    s = parse_gcode(_gcode(tmp_path, body, 1))
    assert s.model_bbox[3] == 110 and s.model_bbox[4] == 110 and s.n_retract == 1 and s.n_travel >= 2


def test_arc_extents_are_sampled(tmp_path):
    body = "; Z_HEIGHT: 0.2\n; FEATURE: Outer wall\nG1 X110 Y100 Z0.2\nG2 X110 Y100 I-10 J0 E5\n"   # full circle r=10 centred at (100,100)
    s = parse_gcode(_gcode(tmp_path, body, 1))
    assert s.n_arcs == 1 and s.model_bbox[0] == pytest.approx(90, abs=0.2) and s.model_bbox[4] == pytest.approx(110, abs=0.2)


def test_skirt_counts_for_volume_but_not_model(tmp_path, ctx):
    body = "; Z_HEIGHT: 0.2\n; FEATURE: Skirt\nG1 X5 Y200 Z0.2\nG1 X5 Y210 E1\n; FEATURE: Outer wall\nG1 X100 Y100\nG1 X110 Y100 E1\n"
    s = parse_gcode(_gcode(tmp_path, body, 1))
    assert s.model_bbox[0] == 100 and s.all_extrusion_bbox[0] == 5
    f = {x.rule_id: x for x in cross_check(s, ctx)}
    if not ctx.nominal:   # real profile: (5, 200..210) is outside the exclusion zone (0..18, 0..28)? it is inside X but y>28
        assert f["slicer.toolpath_in_volume"].status == "PASS"


def test_out_of_volume_and_exclusion_zone(tmp_path, ctx):
    far = "; Z_HEIGHT: 0.2\n; FEATURE: Outer wall\nG1 X100 Y100 Z0.2\nG1 X300 Y100 E1\n"
    f = {x.rule_id: x for x in cross_check(parse_gcode(_gcode(tmp_path, far, 1)), ctx)}
    assert f["slicer.toolpath_in_volume"].status == "FAIL"
    if not ctx.nominal:
        zone = "; Z_HEIGHT: 0.2\n; FEATURE: Outer wall\nG1 X5 Y5 Z0.2\nG1 X15 Y5 E1\n"
        f = {x.rule_id: x for x in cross_check(parse_gcode(_gcode(tmp_path, zone, 1, "z.gcode")), ctx)}
        assert f["slicer.toolpath_in_volume"].status == "FAIL"
    tall = "; Z_HEIGHT: 300\n; FEATURE: Outer wall\nG1 X100 Y100 Z300\nG1 X110 Y100 E1\n"
    f = {x.rule_id: x for x in cross_check(parse_gcode(_gcode(tmp_path, tall, 1, "t.gcode")), ctx)}
    assert f["slicer.toolpath_in_volume"].status == "FAIL"


def test_size_consistency_and_units_review(tmp_path, ctx):
    s = parse_gcode(_gcode(tmp_path, SQUARE))
    ok = {x.rule_id: x for x in cross_check(s, ctx, np.array([[0, 0, 0], [20.4, 20.4, 0.4]]))}
    assert ok["slicer.size_consistency"].status == "PASS"
    bad = {x.rule_id: x for x in cross_check(s, ctx, np.array([[0, 0, 0], [60, 20.4, 0.4]]))}
    assert bad["slicer.size_consistency"].status in ("WARNING", "FAIL")
    inch = tmp_path / "i.gcode"
    inch.write_text(HEAD.format(n=1) + START_WIPE + "G20\n; Z_HEIGHT: 0.2\n; FEATURE: Outer wall\nG1 X1 Y1 Z0.2\nG1 X2 Y1 E1\n" + END)
    assert {x.rule_id: x for x in cross_check(parse_gcode(inch), ctx)}["slicer.format"].status == "REVIEW"


def test_empty_layer_and_markers(tmp_path, ctx):
    body = (SQUARE + "; Z_HEIGHT: 0.6\nG1 Z0.6\n; Z_HEIGHT: 0.8\n; FEATURE: Floating vertical shell\nG1 X100 Y100 Z0.8\nG1 X110 Y100 E1\n"
            "; FEATURE: Bridge\nG1 X110 Y110 E1\n; FEATURE: Support\nG1 X100 Y110 E1\n")
    s = parse_gcode(_gcode(tmp_path, body, 4))
    f = {x.rule_id: x for x in cross_check(s, ctx)}
    assert f["slicer.empty_layers"].status == "WARNING" and s.empty_layers == [2]
    assert f["slicer.floating_shell"].status == "WARNING"
    assert f["slicer.bridge_markers"].status == "REVIEW" and f["slicer.support_markers"].status == "REVIEW"


def test_integrity_detects_truncated_and_bad_3mf(tmp_path):
    ok = _gcode(tmp_path, SQUARE)
    assert check_integrity(ok, None)[0].status == "PASS"
    trunc = tmp_path / "t.gcode"
    trunc.write_text((tmp_path / "a.gcode").read_text().split("; MACHINE_END_GCODE_START")[0])
    assert check_integrity(trunc, None)[0].status == "FAIL"
    assert check_integrity(tmp_path / "missing.gcode", None)[0].status == "FAIL"
    bad = tmp_path / "bad.3mf"
    bad.write_bytes(b"not a zip")
    assert check_integrity(None, bad)[0].status == "FAIL"
    good = tmp_path / "g.3mf"
    with zipfile.ZipFile(good, "w") as z:
        z.writestr("3D/3dmodel.model", "<model/>")
        z.writestr("Metadata/project_settings.config", "{}")
    assert check_integrity(None, good)[0].status == "REVIEW"   # no embedded g-code
    empty = tmp_path / "e.gcode"
    empty.write_text("")
    assert check_integrity(empty, None)[0].status == "FAIL"


def test_slicer_log_filter(tmp_path):
    log = tmp_path / "s.log"
    log.write_text("[t] [x] [warning] cli mode, Current\n[t] [x] [error]   OSMesa: Library not found\n[t] [x] [warning] object is too thin\n")
    assert read_slicer_warnings(log) == ["object is too thin"]


@pytest.mark.skipif(not HAVE, reason="Bambu Studio CLI or printerbot profiles not available")
def test_real_slice_feedback(tmp_path, ctx):
    import trimesh
    m = tmp_path / "box.stl"
    trimesh.creation.box((30, 20, 10)).export(m)
    mesh = trimesh.load(m)
    res = BambuSlicer().slice(m, PROFILES.printer, PROFILES.process, PROFILES.filament, tmp_path / "out")
    assert res.ok, res.errors
    stats, fs = feedback_from_slice_result(res, ctx, mesh.bounds)
    by = {f.rule_id: f for f in fs}
    assert by["slicer.status"].status == "PASS" and by["slicer.gcode_integrity"].status == "PASS"
    assert by["slicer.toolpath_in_volume"].status == "PASS" and by["slicer.size_consistency"].status == "PASS"
    assert by["slicer.empty_layers"].status == "PASS"
    assert stats.model_bbox[5] == pytest.approx(10, abs=0.25)
    # the real start code purges at Y~1 / X 18..240 and homes to Y 265: none of that may appear in the model extents
    assert stats.model_bbox[1] > 28 or stats.model_bbox[0] > 18


def test_failed_slice_result_reports_fail(ctx):
    from ai_cad.core.types import SliceResult
    stats, fs = feedback_from_slice_result(SliceResult(ok=False, errors=["boom"]), ctx)
    assert stats is None and fs[0].status == "FAIL"
