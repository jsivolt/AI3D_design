"""Phase B6: Bambu Studio slicer SDK. Error paths use fake CLI scripts; one test performs a real offline slice (skipped if no CLI)."""
import json
import os
import stat
import time
from pathlib import Path

import pytest

from ai_cad.errors import SlicerError
from ai_cad.slicer import BambuSlicer, BuildVolume, ProfileSet, SlicerConfig, discover_cli, parse_gcode_header, support_features
from ai_cad.slicer.profiles import PrinterProfile

ROOT = Path(__file__).resolve().parents[1]
PROFILES = ProfileSet.from_printerbot()
HAVE_PROFILES = PROFILES.printer.path.is_file() and PROFILES.process.path.is_file() and PROFILES.filament.path.is_file()
REAL_CLI = discover_cli()
STL = ROOT / "outputs" / "base.stl"


def fake_cli(tmp_path: Path, body: str) -> str:
    p = tmp_path / "fake-bambu"
    p.write_text("#!/bin/sh\n" + body)
    p.chmod(p.stat().st_mode | stat.S_IEXEC)
    return str(p)


HELP = 'if [ "$1" = "--help" ]; then echo "BambuStudio-01.02.03.04:"; exit 0; fi\n'


def model(tmp_path, name="m.stl"):
    import trimesh
    p = tmp_path / name
    trimesh.creation.box((20, 20, 20)).export(p)
    return p


pytestmark_profiles = pytest.mark.skipif(not HAVE_PROFILES, reason="printerbot profiles not available")


@pytestmark_profiles
def test_effective_build_volume_differs_from_nominal():
    bv = PROFILES.printer.build_volume()
    assert bv.height == 250 and bv.size[:2] == (256, 256)
    assert bv.exclude and bv.exclude[0] == (0, 0, 18, 28)
    assert bv.to_dict()["differs_from_nominal"] is True
    assert bv.fits((200, 200, 100))[0]
    assert not bv.fits((200, 200, 255))[0]  # nominal 256 would wrongly accept 255
    ok, notes = bv.fits((250, 250, 10))
    assert not ok and "excluded" in " ".join(notes)


def test_build_volume_fits_logic():
    bv = BuildVolume(0, 0, 100, 100, 100)
    assert bv.fits((100, 100, 100))[0] and not bv.fits((100.1, 10, 10))[0]


def test_bad_profiles(tmp_path):
    with pytest.raises(SlicerError) as e:
        PrinterProfile(tmp_path / "nope.json").build_volume()
    assert e.value.kind == "missing_profile"
    (tmp_path / "bad.json").write_text("{not json")
    with pytest.raises(SlicerError) as e:
        PrinterProfile(tmp_path / "bad.json").build_volume()
    assert e.value.kind == "bad_profile"


def test_parsers():
    h = parse_gcode_header("; total filament length [mm] : 1234.5\n; total filament weight [g] : 3.2\n; model printing time: 10m 5s; total estimated time: 11m 7s\n")
    assert h == {"filament_mm": 1234.5, "filament_g": 3.2, "time_text": "11m 7s"}
    assert support_features("; FEATURE: Outer wall\n; FEATURE: Support\n") == {"Outer wall": 1, "Support": 1}


def test_discover_and_missing_cli(tmp_path, monkeypatch):
    monkeypatch.setenv("BAMBU_STUDIO_CLI", fake_cli(tmp_path, HELP))
    assert discover_cli() == str(tmp_path / "fake-bambu")
    assert BambuSlicer().version() == "01.02.03.04"
    s = BambuSlicer(SlicerConfig(executable=str(tmp_path / "absent")))
    if s.executable is None:
        with pytest.raises(SlicerError):
            s.version()


@pytestmark_profiles
def test_unsupported_format_and_invalid_models(tmp_path):
    s = BambuSlicer(SlicerConfig(executable=fake_cli(tmp_path, HELP + "exit 0\n")))
    pr = PROFILES
    step = tmp_path / "x.step"
    step.write_text("ISO-10303-21;")
    r = s.slice(step, pr.printer, pr.process, pr.filament, tmp_path / "o1")
    assert not r.ok and r.extra["error_kind"] == "unsupported_format"
    empty = tmp_path / "e.stl"
    empty.write_bytes(b"")
    assert s.slice(empty, pr.printer, pr.process, pr.filament, tmp_path / "o2").extra["error_kind"] == "invalid_model"
    junk = tmp_path / "j.stl"
    junk.write_text("this is not an stl")
    assert s.slice(junk, pr.printer, pr.process, pr.filament, tmp_path / "o3").extra["error_kind"] == "invalid_model"
    assert s.slice(tmp_path / "ghost.stl", pr.printer, pr.process, pr.filament, tmp_path / "o4").extra["error_kind"] == "invalid_model"
    with pytest.raises(SlicerError):
        s.slice(step, pr.printer, pr.process, pr.filament, tmp_path / "o5", raise_on_error=True)


@pytestmark_profiles
def test_missing_profile(tmp_path):
    s = BambuSlicer(SlicerConfig(executable=fake_cli(tmp_path, HELP + "exit 0\n")))
    pr = PROFILES
    from ai_cad.slicer import ProcessProfile
    r = s.slice(model(tmp_path), pr.printer, ProcessProfile(tmp_path / "none.json"), pr.filament, tmp_path / "o")
    assert r.extra["error_kind"] == "missing_profile"


@pytestmark_profiles
def test_model_exceeding_effective_volume(tmp_path):
    import trimesh
    big = tmp_path / "big.stl"
    trimesh.creation.box((200, 200, 255)).export(big)  # fits nominal 256^3, not the 250 mm profile height
    s = BambuSlicer(SlicerConfig(executable=fake_cli(tmp_path, HELP + "exit 0\n")))
    r = s.slice(big, PROFILES.printer, PROFILES.process, PROFILES.filament, tmp_path / "o")
    assert r.extra["error_kind"] == "exceeds_build_volume"


@pytestmark_profiles
@pytest.mark.parametrize("name,body,kind", [
    ("crash", HELP + "echo boom >&2; exit 3\n", "slicer_exit"),
    ("nooutput", HELP + "exit 0\n", "incomplete_result"),
    ("garbage", HELP + 'echo "not json" > result.json; echo G1 > plate_1.gcode; echo x > m.3mf; exit 0\n', "unparsable_result"),
    ("slicer_error", HELP + 'echo \'{"return_code": 5, "error_string": "bad", "sliced_plates": [{"total_predication": 1, "filaments": [{"total_used_g": 1}]}]}\' > result.json;'
                     ' echo G1 > plate_1.gcode; echo x > m.3mf; exit 0\n', "slicer_reported_error"),
])
def test_failure_modes(tmp_path, name, body, kind):
    s = BambuSlicer(SlicerConfig(executable=fake_cli(tmp_path, body)))
    r = s.slice(model(tmp_path), PROFILES.printer, PROFILES.process, PROFILES.filament, tmp_path / "out")
    assert not r.ok and r.extra["error_kind"] == kind and r.errors
    saved = json.loads((tmp_path / "out" / "slice_result.json").read_text())
    assert saved["ok"] is False


@pytestmark_profiles
def test_timeout_kills_process_group(tmp_path):
    marker = tmp_path / "child_alive"
    body = HELP + f'(sleep 30; touch {marker}) &\nsleep 30\n'
    s = BambuSlicer(SlicerConfig(executable=fake_cli(tmp_path, body), timeout_s=1))
    t = time.time()
    r = s.slice(model(tmp_path), PROFILES.printer, PROFILES.process, PROFILES.filament, tmp_path / "out", timeout_s=1)
    assert time.time() - t < 15
    assert r.extra["error_kind"] == "timeout" and not r.ok


@pytestmark_profiles
def test_fake_success_parsed_and_command_is_list(tmp_path):
    body = HELP + ('echo \'{"return_code":0,"error_string":"Success.","sliced_plates":[{"total_predication":120.5,"filaments":[{"total_used_g":2.5}]}]}\' > result.json\n'
                   'printf "; total filament length [mm] : 800.0\\n; FEATURE: Outer wall\\n; FEATURE: Support\\n" > plate_1.gcode\necho x > m.3mf\n'
                   'echo "$@" > args.txt\nexit 0\n')
    s = BambuSlicer(SlicerConfig(executable=fake_cli(tmp_path, body)))
    r = s.slice(model(tmp_path), PROFILES.printer, PROFILES.process, PROFILES.filament, tmp_path / "out", support=True)
    assert r.ok and r.time_s == 120.5 and r.filament_g == 2.5 and r.filament_mm == 800.0 and r.support_detected is True
    assert isinstance(r.extra["command"], list) and "--slice" in r.extra["command"]
    args = (tmp_path / "out" / "args.txt").read_text()
    assert "--datadir" in args and "process_override.json" in args
    ov = json.loads((tmp_path / "out" / "process_override.json").read_text())
    assert ov["enable_support"] == "1"
    assert json.loads(PROFILES.process.path.read_text()).get("enable_support") != "1"  # original profile untouched


@pytestmark_profiles
def test_slice_many_sequential_continues_after_failure(tmp_path):
    body = HELP + 'case "$*" in *bad*) exit 4;; esac\necho \'{"return_code":0,"sliced_plates":[{"total_predication":1,"filaments":[{"total_used_g":1}]}]}\' > result.json\necho G1 > plate_1.gcode\nfor n in good good2; do echo x > $n.3mf; done\nexit 0\n'
    s = BambuSlicer(SlicerConfig(executable=fake_cli(tmp_path, body)))
    a, b = model(tmp_path, "good.stl"), model(tmp_path, "bad.stl")
    res = s.slice_many([a, b, model(tmp_path, "good2.stl")], PROFILES, tmp_path / "multi")
    assert list(res) == ["good", "bad", "good2"]
    assert res["good"].ok and res["good2"].ok and not res["bad"].ok
    assert res["bad"].extra["error_kind"] == "slicer_exit"
    assert (tmp_path / "multi" / "slice_summary.json").is_file()


@pytest.mark.skipif(not (HAVE_PROFILES and REAL_CLI and STL.is_file()), reason="Bambu Studio CLI/profiles/STL not available")
def test_real_offline_slice(tmp_path):
    s = BambuSlicer()
    r = s.slice(STL, PROFILES.printer, PROFILES.process, PROFILES.filament, tmp_path / "base")
    assert r.ok, r.errors
    assert r.slicer_version and r.filament_g > 1 and r.time_s > 60
    assert r.gcode.is_file() and r.threemf.is_file() and r.result_json.is_file()
    assert r.support_detected is False
    assert r.extra["build_volume"]["height"] == 250
    assert r.extra["effective_settings"]["printable_height"] is not None
    assert not (tmp_path / "base" / "_datadir").exists()


@pytest.mark.skipif(not (HAVE_PROFILES and REAL_CLI and STL.is_file()), reason="Bambu Studio CLI/profiles/STL not available")
def test_relative_output_dir_real_slice(tmp_path, monkeypatch):
    """Regression: the slicer runs with cwd=output_dir, so relative paths used to break the real CLI."""
    monkeypatch.chdir(tmp_path)
    r = BambuSlicer().slice(STL.resolve(), PROFILES.printer, PROFILES.process, PROFILES.filament, "rel/out")
    assert r.ok, r.errors
    assert (tmp_path / "rel" / "out" / "plate_1.gcode").is_file()
