from __future__ import annotations

import json
from pathlib import Path

from ..models.enclosure import build_assembly, build_base, build_lid, build_pcb_mock, lid_print_pose
from ..params import EnclosureConfig
from ..utils.log import get_logger
from .io import export_step, export_stl

log = get_logger("enclosure")

PARAMS_FILE = "enclosure_params.json"


def generate_enclosure(cfg: EnclosureConfig, out_dir: str | Path) -> dict[str, Path]:
    out = Path(out_dir)
    out.mkdir(parents=True, exist_ok=True)
    base, lid, pcb = build_base(cfg), build_lid(cfg), build_pcb_mock(cfg)
    files = {
        "base.step": export_step(base, out / "base.step"),
        "base.stl": export_stl(base, out / "base.stl"),
        "lid.step": export_step(lid_print_pose(cfg, lid), out / "lid.step"),
        "lid.stl": export_stl(lid_print_pose(cfg, lid), out / "lid.stl"),
        "lid_assembly_pose.step": export_step(lid, out / "lid_assembly_pose.step"),
        "pcb_mock.step": export_step(pcb, out / "pcb_mock.step"),
        "pcb_mock.stl": export_stl(pcb, out / "pcb_mock.stl"),
        "assembly.step": export_step(build_assembly(cfg, base, lid, pcb), out / "assembly.step"),
    }
    pj = out / PARAMS_FILE
    pj.write_text(json.dumps(cfg.model_dump(), indent=2), encoding="utf-8")
    files[PARAMS_FILE] = pj
    return files
