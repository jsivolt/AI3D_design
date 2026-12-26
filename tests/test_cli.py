import json
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def run(*args, cwd=ROOT):
    return subprocess.run([sys.executable, "-W", "ignore", "-m", "ai_cad", *args], cwd=cwd, capture_output=True, text=True, timeout=300)


def test_generate_validate_info(tmp_path):
    out = tmp_path / "o"
    r = run("generate", "--config", "configs/enclosure.yaml", "--output", str(out))
    assert r.returncode == 0, r.stderr
    assert (out / "base.step").exists() and (out / "assembly.step").exists()
    r = run("validate", "--input", str(out))
    assert r.returncode == 0, r.stderr
    assert (out / "validation.json").exists() and (out / "validation.md").exists()
    r = run("info", "--input", str(out / "base.step"))
    info = json.loads(r.stdout)
    assert r.returncode == 0 and info["bbox_mm"] == [60.0, 80.0, 28.0] and info["valid"]


def test_generate_with_override(tmp_path):
    r = run("generate", "--config", "configs/enclosure.yaml", "--output", str(tmp_path), "--set", "enclosure.width_mm=64")
    assert r.returncode == 0, r.stderr
    info = json.loads(run("info", "--input", str(tmp_path / "base.step")).stdout)
    assert info["bbox_mm"][0] == 64.0


def test_errors_give_nonzero_exit(tmp_path):
    assert run("generate", "--config", str(tmp_path / "missing.yaml"), "--output", str(tmp_path)).returncode == 2
    bad = tmp_path / "bad.yaml"
    bad.write_text("enclosure:\n  wall_thickness_mm: 0.1\n")
    assert run("generate", "--config", str(bad), "--output", str(tmp_path)).returncode == 2
    assert run("validate", "--input", str(tmp_path / "nodir")).returncode == 3
    assert run("info", "--input", str(tmp_path / "x.step")).returncode == 3
    assert run("nonsense").returncode != 0


def test_validate_fail_exit_code(tmp_path):
    (tmp_path / "bad.step").write_text("junk")
    assert run("validate", "--input", str(tmp_path)).returncode == 4


def test_calibration_cli(tmp_path):
    r = run("calibration", "--output", str(tmp_path))
    assert r.returncode == 0, r.stderr
    for n in ("slot_plate", "cylinder_hole_plate", "screw_hole_plate", "wall_thickness_test", "sliding_fit_set"):
        assert (tmp_path / f"{n}.step").exists() and (tmp_path / f"{n}.stl").exists()
    assert (tmp_path / "calibration_dimensions.md").exists()
