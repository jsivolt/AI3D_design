"""Phase C CLI: exit codes and JSON output (real execution in a temp dir)."""
import json
import subprocess
import sys
from pathlib import Path

import cadquery as cq
import pytest

from ai_cad.cli import main
from ai_cad.exporters.io import export_step, export_stl

ROOT = Path(__file__).parent.parent
SPACER = ROOT / "configs" / "spacer.yaml"


def run(*a):
    return main(list(a))


def test_engine_cli_exit_codes(tmp_path, capsys):
    w = cq.Workplane("XY").box(20, 20, 20)
    export_step(w, tmp_path / "b.step"); export_stl(w, tmp_path / "b.stl")
    assert run("engine", "--input", str(tmp_path), "--mode", "quick", "--profile", "nominal") == 0
    out = json.loads(capsys.readouterr().out)
    assert out["mode"] == "quick" and (tmp_path / "engineering_validation.json").exists() and (tmp_path / "engineering_validation.md").exists()
    assert run("engine", "--input", str(tmp_path / "nope")) != 0
    (tmp_path / "big").mkdir()
    big = cq.Workplane("XY").box(300, 20, 20)
    export_step(big, tmp_path / "big" / "x.step"); export_stl(big, tmp_path / "big" / "x.stl")
    assert run("engine", "--input", str(tmp_path / "big"), "--mode", "quick") == 4          # exceeds the 256 mm slicer volume


def test_review_suggest_patch_cli_flow(tmp_path, capsys):
    root = str(tmp_path / "projects")
    assert run("project", "--root", root, "create", "demo", "--config", str(SPACER), "--no-previews") == 0
    assert run("review", "--root", root, "demo", "status", "--rev", "rev_001", "--profile", "nominal") == 0
    assert run("review", "--root", root, "demo", "validate", "--rev", "rev_001", "--mode", "quick", "--profile", "nominal") == 0
    capsys.readouterr()
    assert run("review", "--root", root, "demo", "status", "--rev", "rev_001", "--profile", "nominal") == 0
    st = json.loads(capsys.readouterr().out)
    assert st["readiness"] == "REVIEW_REQUIRED" and st["physical_calibration"] == "PENDING"
    assert run("review", "--root", root, "demo", "approve", "--rev", "rev_001", "--profile", "nominal", "--by", "x", "--comment", "go") == 6   # ProjectError
    assert run("suggest", "--root", root, "demo", "--rev", "rev_001", "--profile", "nominal") == 0
    assert json.loads(capsys.readouterr().out)["applied"] is False
    bad = tmp_path / "bad.yaml"
    bad.write_text("template: spacer\nbase_rev: rev_001\nset: {outer_diameter: 9999}\n")
    assert run("patch", "--root", root, "demo", "--patch", str(bad), "--confirm-by", "x", "--profile", "nominal") == 2
    assert main(["project", "--root", root, "history", "demo"]) == 0
    assert len(json.loads((tmp_path / "projects" / "demo" / "history.json").read_text())) == 1


def test_queue_cli(tmp_path, capsys):
    q = str(tmp_path / "q")
    assert run("queue", "--queue", q, "submit", "selftest.tempfile") == 0
    assert run("queue", "--queue", q, "run") == 0
    assert run("queue", "--queue", q, "stats") == 0
    assert json.loads(capsys.readouterr().out.strip().splitlines()[-1])["done"] == 1
    assert run("queue", "--queue", q, "submit", "selftest.crash") == 0
    assert run("queue", "--queue", q, "run") == 7
    assert run("queue", "--queue", q, "submit", "bogus") == 2


def test_module_entrypoint_help():
    r = subprocess.run([sys.executable, "-m", "ai_cad", "orient", "--help"], capture_output=True, text=True, cwd=ROOT)
    assert r.returncode == 0 and "--slice-top" in r.stdout
