"""Phase B8: project and revision management."""
import json
import shutil

import pytest

from ai_cad.cli import main
from ai_cad.errors import ConfigError, ProjectError
from ai_cad.projects import ProjectStore, diff_params, sha256_file


@pytest.fixture(scope="module")
def plate_project(tmp_path_factory):
    root = tmp_path_factory.mktemp("projects")
    st = ProjectStore(root)
    p = st.create("plate", "mounting_plate", previews=False)
    return st, p


def test_create_layout_and_manifest(plate_project):
    st, p = plate_project
    r = p.root
    assert (r / "project.yaml").is_file() and (r / "history.json").is_file()
    rv = r / "revisions" / "rev_001"
    for sub in ("models", "previews", "validation"):
        assert (rv / sub).is_dir()
    m = p.manifest("rev_001")
    assert m["status"] == "ok" and m["template"] == "mounting_plate" and m["parent"] is None
    for k in ("python", "cadquery", "trimesh", "pydantic"):
        assert k in m["environment"]
    assert m["metrics"]["mounting_plate.step"]["volume_mm3"] > 0
    assert m["validation"]["overall"] in ("PASS", "WARNING", "REVIEW")
    for rel, info in m["files"].items():
        assert sha256_file(rv / rel) == info["sha256"]
    assert p.verify("rev_001")["ok"]
    assert not list((r / "revisions").glob(".tmp_*"))


def test_revise_diff_history_and_no_overwrite(plate_project):
    st, p = plate_project
    before = {f: sha256_file(f) for f in (p.rev_dir / "rev_001").rglob("*") if f.is_file()}
    rev = p.revise({"thickness": 6}, note="thicker")
    assert rev == "rev_002"
    assert before == {f: sha256_file(f) for f in (p.rev_dir / "rev_001").rglob("*") if f.is_file()}  # rev_001 untouched
    d = p.diff("rev_001", "rev_002")
    assert d["parameters"]["changed"]["thickness"] == {"from": 4.0, "to": 6}
    mx = d["metrics"]["mounting_plate.step"]
    assert mx["volume_delta"] > 0 and mx["bbox_to"][2] == pytest.approx(6)
    h = p.history()
    assert [e["rev"] for e in h] == ["rev_001", "rev_002"] and h[1]["parent"] == "rev_001" and h[1]["note"] == "thicker"


def test_rollback_creates_new_equivalent_revision(plate_project):
    st, p = plate_project
    rev = p.rollback("rev_001")
    assert p.history()[-1]["action"] == "rollback"
    assert p.design(rev) == p.design("rev_001")
    a, b = p.manifest("rev_001"), p.manifest(rev)
    # same parameters + environment => geometrically equivalent (bytes may differ through STEP timestamps)
    assert b["metrics"]["mounting_plate.step"]["volume_mm3"] == pytest.approx(a["metrics"]["mounting_plate.step"]["volume_mm3"], rel=1e-9)
    assert b["metrics"]["mounting_plate.step"]["bbox_mm"] == a["metrics"]["mounting_plate.step"]["bbox_mm"]
    assert p.latest() == rev


def test_failed_revision_recorded_and_number_not_reused(plate_project):
    st, p = plate_project
    n = len(p.revisions())
    with pytest.raises(ConfigError):
        p.revise({"width": 1})
    assert len(p.revisions()) == n and not list(p.rev_dir.glob(".tmp_*"))
    last = p.history()[-1]
    assert last["status"] == "failed" and "error" in last
    nxt = p.revise({"thickness": 5})
    assert int(nxt.split("_")[1]) == n + 2  # failed attempt consumed a number
    assert p.latest() == nxt  # failed entries are never "latest"


def test_tamper_detection(plate_project):
    st, p = plate_project
    f = p.rev_dir / "rev_001" / "models" / "mounting_plate.stl"
    orig = f.read_bytes()
    try:
        f.write_bytes(orig + b"x")
        v = p.verify("rev_001")
        assert not v["ok"] and v["problems"][0]["problem"] == "hash mismatch"
    finally:
        f.write_bytes(orig)
    assert p.verify("rev_001")["ok"]


def test_record_slice_once(plate_project):
    st, p = plate_project
    p.record_slice("rev_001", {"ok": True, "time_s": 10.0, "filament_g": 2.0, "slicer_version": "x", "model": "m.stl"})
    assert p.manifest("rev_001")["slice"]["filament_g"] == 2.0
    with pytest.raises(ProjectError):
        p.record_slice("rev_001", {"ok": True})


def test_names_and_duplicates(tmp_path):
    st = ProjectStore(tmp_path)
    for bad in ("../x", "a b", "", ".hidden", "a/b"):
        with pytest.raises(ProjectError):
            st.create(bad, "spacer", previews=False)
    st.create("s", "spacer", previews=False)
    with pytest.raises(ProjectError):
        st.create("s", "spacer", previews=False)
    with pytest.raises(ProjectError):
        st.open("ghost")
    with pytest.raises(ProjectError):
        st.open("s").design("rev_099")
    with pytest.raises(ProjectError):
        st.open("s").design("../../etc")


def test_failed_create_leaves_no_project(tmp_path):
    st = ProjectStore(tmp_path)
    with pytest.raises(ConfigError):
        st.create("bad", "spacer", overrides={"inner_diameter": 500}, previews=False)
    assert not (tmp_path / "bad").exists()


def test_diff_params_added_removed():
    d = diff_params({"a": 1, "n": {"x": 1}}, {"a": 2, "n": {"x": 1, "y": 3}})
    assert d["changed"] == {"a": {"from": 1, "to": 2}} and d["added"] == {"n.y": 3} and d["removed"] == {}


def test_cli_project_flow(tmp_path, capsys):
    r = str(tmp_path)
    assert main(["project", "--root", r, "create", "sp", "--template", "spacer", "--no-previews"]) == 0
    assert main(["project", "--root", r, "revise", "sp", "--set", "height=12", "--no-previews", "--note", "taller"]) == 0
    capsys.readouterr()
    assert main(["project", "--root", r, "history", "sp"]) == 0
    out = capsys.readouterr().out
    assert "rev_001" in out and "rev_002" in out and "height" in out
    assert main(["project", "--root", r, "diff", "sp", "--from", "rev_001", "--to", "rev_002"]) == 0
    assert json.loads(capsys.readouterr().out)["parameters"]["changed"]["height"]["to"] == 12
    assert main(["project", "--root", r, "revise", "sp", "--set", "height=-1", "--no-previews"]) == 2
    assert main(["project", "--root", r, "diff", "sp", "--from", "rev_001", "--to", "rev_077"]) == 6
    assert main(["project", "--root", r, "verify", "sp", "--rev", "rev_001"]) == 0
    assert main(["project", "--root", r, "rollback", "sp", "--to", "rev_001", "--no-previews"]) == 0
