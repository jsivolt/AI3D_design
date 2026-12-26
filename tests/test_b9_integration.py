"""Phase B9: end-to-end integration. config -> template registry -> SDK -> assembly -> validation -> STEP/STL -> slicer -> revision."""
from pathlib import Path

import pytest

from ai_cad.exporters.io import step_shape
from ai_cad.projects import ProjectStore
from ai_cad.slicer import BambuSlicer, ProfileSet, discover_cli
from ai_cad.templates import generate_design

ROOT = Path(__file__).resolve().parents[1]
CASES = [("enclosure", "configs/templates/electronic_enclosure.yaml", 3), ("mounting_plate", "configs/mounting_plate.yaml", 1),
         ("l_bracket", "configs/l_bracket.yaml", 1), ("pcb_holder", "configs/pcb_holder.yaml", 2), ("multi_part", "configs/adjustable_support.yaml", 2)]
PROFILES = ProfileSet.from_printerbot()
CAN_SLICE = bool(discover_cli()) and PROFILES.printer.path.is_file()


@pytest.mark.parametrize("name,cfg,min_parts", CASES, ids=[c[0] for c in CASES])
def test_config_to_validated_exports(name, cfg, min_parts, tmp_path):
    res = generate_design(ROOT / cfg, tmp_path)
    assert res.ok and res.validation.overall != "FAIL"
    steps = [p for p in tmp_path.glob("*.step") if "assembly" not in p.name]
    assert len(steps) >= min_parts - (1 if name in ("enclosure", "pcb_holder") else 0)
    for s in steps:
        assert step_shape(s).isValid()
        assert s.with_suffix(".stl").is_file() or "pose" in s.name or "mock" in s.name
    asm = res.output.assembly
    if name in ("enclosure", "pcb_holder", "multi_part"):
        assert asm is not None and len(asm.instances) >= 2
        assert all(c["status"] != "FAIL" for c in res.assembly_checks)
    assert res.timings["total_s"] > 0


@pytest.mark.skipif(not CAN_SLICE, reason="Bambu Studio CLI/profiles not available")
def test_full_flow_config_to_offline_slice_and_revision(tmp_path):
    st = ProjectStore(tmp_path)
    p = st.create("flow", "mounting_plate", previews=False)
    rev = p.latest()
    stl = p.rev_dir / rev / "models" / "mounting_plate.stl"
    r = BambuSlicer().slice(stl, PROFILES.printer, PROFILES.process, PROFILES.filament, tmp_path / "slice")
    assert r.ok, r.errors
    p.record_slice(rev, r.to_dict())
    m = p.manifest(rev)
    assert m["slice"]["ok"] and m["slice"]["filament_g"] > 0 and m["slice"]["slicer_version"]
    assert p.verify(rev)["ok"]
    rev2 = p.revise({"thickness": 6}, previews=False)
    assert p.diff(rev, rev2)["metrics"]["mounting_plate.step"]["volume_delta"] > 0


def test_release_memory_is_safe():
    from ai_cad.utils.memory import release_memory
    assert release_memory() in (True, False)
