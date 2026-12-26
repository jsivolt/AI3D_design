import json

import cadquery as cq
import numpy as np
import pytest
import trimesh

from ai_cad.exporters.io import export_stl
from ai_cad.validation import brep, mesh as meshmod, printability
from ai_cad.validation.result import Report
from ai_cad.validation.runner import validate_directory


def status(rep, cid):
    return next(c.status for c in rep.checks if c.id == cid)


def test_stl_mesh_integrity(enc_dir):
    rep = Report("m")
    m = meshmod.load_mesh(enc_dir / "base.stl")
    meshmod.check_mesh(rep, m)
    for cid in ("watertight", "edge_manifold", "degenerate_faces", "normal_consistency", "connected_components"):
        assert status(rep, cid) == "PASS", cid


def test_open_mesh_is_flagged():
    box = trimesh.creation.box((10, 10, 10))
    broken = trimesh.Trimesh(box.vertices, box.faces[:-2], process=False)  # drop a face pair -> hole
    rep = Report("m")
    meshmod.check_mesh(rep, broken)
    assert status(rep, "watertight") == "FAIL" and status(rep, "edge_manifold") == "FAIL"


def test_inverted_normals_flagged():
    box = trimesh.creation.box((10, 10, 10))
    inv = trimesh.Trimesh(box.vertices, box.faces[:, ::-1], process=False)
    rep = Report("m")
    meshmod.check_mesh(rep, inv)
    assert status(rep, "normal_consistency") == "FAIL"


def test_multiple_components_need_review():
    a = trimesh.creation.box((5, 5, 5))
    b = trimesh.creation.box((5, 5, 5)); b.apply_translation((20, 0, 0))
    rep = Report("m")
    meshmod.check_mesh(rep, trimesh.util.concatenate([a, b]))
    assert status(rep, "connected_components") == "REVIEW"


def test_invalid_brep_detected():
    # self-intersecting "bow-tie" face-solid via a deliberately broken shell
    f = cq.Face.makeFromWires(cq.Wire.makePolygon([cq.Vector(0, 0, 0), cq.Vector(1, 1, 0), cq.Vector(1, 0, 0), cq.Vector(0, 1, 0)], close=True))
    rep = Report("b")
    brep.check_shape(rep, f, expect_solids=1)
    assert status(rep, "solid_count") == "FAIL"
    assert status(rep, "brep_valid") == "FAIL" or status(rep, "volume") == "FAIL"


def test_empty_shape_flagged():
    rep = Report("b")
    brep.check_shape(rep, cq.Compound.makeCompound([]), expect_solids=1)
    assert status(rep, "solid_count") == "FAIL"


def test_build_volume_and_overhang_heuristics():
    big = trimesh.creation.box((300, 10, 10))
    rep = Report("p")
    printability.check_printability(rep, big)
    assert status(rep, "build_volume") == "FAIL"
    # wide cap on a thin stem (separate bodies in one mesh) -> overhang; orientation is never auto-PASS
    stem = trimesh.creation.cylinder(radius=3, height=20, sections=32)
    cap = trimesh.creation.box((40, 40, 4)); cap.apply_translation((0, 0, 12))
    mush = trimesh.util.concatenate([stem, cap])
    rep = Report("p")
    printability.check_printability(rep, mush)
    assert status(rep, "overhangs") == "WARNING"
    assert status(rep, "orientation") == "REVIEW"


def test_validate_directory_outputs(enc_dir, tmp_path):
    res = validate_directory(enc_dir, tmp_path)
    assert res["overall"] in ("PASS", "WARNING", "REVIEW")
    data = json.loads((tmp_path / "validation.json").read_text())
    assert "enclosure_assembly" in data["files"]
    assert (tmp_path / "validation.md").read_text().startswith("# Validation report")
    kinds = {c["status"] for r in data["files"].values() for c in r["checks"]}
    assert "REVIEW" in kinds and "FAIL" not in kinds


def test_validate_flags_corrupt_files(tmp_path):
    (tmp_path / "junk.step").write_text("not a step file")
    (tmp_path / "junk.stl").write_text("garbage")
    res = validate_directory(tmp_path, tmp_path / "out")
    assert res["overall"] == "FAIL"
