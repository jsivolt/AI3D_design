"""Command line interface: python -m ai_cad {generate,validate,calibration,info}."""
from __future__ import annotations

import argparse
import json
import sys
import time
from pathlib import Path

from . import __version__
from .errors import AiCadError, ConfigError, GeometryError
from .utils.log import get_logger, setup_logging

log = get_logger("cli")


def cmd_generate(args) -> int:
    from .exporters.enclosure_export import generate_enclosure
    from .params import load_config

    cfg = load_config(args.config)
    if args.set:
        import yaml

        from .params import config_from_dict
        data = cfg.model_dump()
        for item in args.set:
            if "=" not in item or "." not in item.split("=", 1)[0]:
                raise ConfigError(f"--set expects section.key=value, got {item!r}")
            k, v = item.split("=", 1)
            sec, key = k.split(".", 1)
            if sec not in data or key not in data[sec]:
                raise ConfigError(f"unknown parameter {k!r}")
            data[sec][key] = yaml.safe_load(v)
        cfg = config_from_dict(data)
    t = time.perf_counter()
    try:
        files = generate_enclosure(cfg, args.output)
    except AiCadError:
        raise
    except Exception as exc:
        raise GeometryError(f"model generation failed: {exc}") from exc
    log.info("generated %d files in %s (%.1fs)", len(files), args.output, time.perf_counter() - t)
    for name in files:
        print(Path(args.output) / name)
    if args.validate:
        return _validate(args.output, None, args.build_volume)
    return 0


def _validate(inp, out, build_volume=None) -> int:
    from .validation.printability import PrinterProfile
    from .validation.runner import validate_directory

    prof = PrinterProfile()
    if build_volume:
        prof.build_volume_mm = tuple(float(x) for x in build_volume)
    res = validate_directory(inp, out, prof)
    counts = {}
    for r in res["files"].values():
        for k, v in r["counts"].items():
            counts[k] = counts.get(k, 0) + v
    print(f"overall={res['overall']} " + " ".join(f"{k}={v}" for k, v in counts.items()))
    print(f"report: {Path(out or inp) / 'validation.json'}")
    return 4 if res["overall"] == "FAIL" else 0


def cmd_validate(args) -> int:
    return _validate(args.input, args.output, args.build_volume)


def cmd_calibration(args) -> int:
    from .exporters.calibration_export import generate_calibration

    files = generate_calibration(args.output)
    for f in files:
        print(f)
    return 0


def cmd_info(args) -> int:
    from .exporters.io import step_shape

    p = Path(args.input)
    if p.suffix.lower() in (".stl",):
        from .validation.mesh import load_mesh
        m = load_mesh(p)
        info = {"file": str(p), "type": "stl", "faces": len(m.faces), "watertight": bool(m.is_watertight),
                "bbox_mm": [round(float(x), 4) for x in m.extents], "volume_mm3": round(float(m.volume), 4) if m.is_watertight else None}
    else:
        sh = step_shape(p)
        from .validation.brep import tight_bbox
        lo, hi = tight_bbox(sh)
        info = {"file": str(p), "type": "step", "valid": bool(sh.isValid()), "solids": len(sh.Solids()), "faces": len(sh.Faces()),
                "bbox_min": [round(v, 4) for v in lo], "bbox_max": [round(v, 4) for v in hi],
                "bbox_mm": [round(h - l, 4) for l, h in zip(lo, hi)], "volume_mm3": round(sh.Volume(), 4),
                "surface_area_mm2": round(sum(f.Area() for f in sh.Faces()), 4)}
    print(json.dumps(info, indent=2))
    return 0


def build_parser() -> argparse.ArgumentParser:
    ap = argparse.ArgumentParser(prog="python -m ai_cad", description="AI parametric Code-CAD toolkit")
    ap.add_argument("--version", action="version", version=f"ai_cad {__version__}")
    ap.add_argument("-v", "--verbose", action="store_true")
    ap.add_argument("--log-file")
    sub = ap.add_subparsers(dest="cmd", required=True)
    g = sub.add_parser("generate", help="generate the parametric enclosure from a YAML config")
    g.add_argument("--config", required=True)
    g.add_argument("--output", default="outputs")
    g.add_argument("--set", action="append", metavar="SECTION.KEY=VALUE", help="override a parameter, e.g. enclosure.width_mm=70")
    g.add_argument("--validate", action="store_true", help="run validation after generation")
    g.add_argument("--build-volume", nargs=3, type=float, metavar=("X", "Y", "Z"))
    g.set_defaults(fn=cmd_generate)
    v = sub.add_parser("validate", help="validate STEP/STL files in a directory")
    v.add_argument("--input", required=True)
    v.add_argument("--output", help="report directory (default: input directory)")
    v.add_argument("--build-volume", nargs=3, type=float, metavar=("X", "Y", "Z"))
    v.set_defaults(fn=cmd_validate)
    c = sub.add_parser("calibration", help="generate FDM tolerance calibration models")
    c.add_argument("--output", default="outputs/calibration")
    c.set_defaults(fn=cmd_calibration)
    i = sub.add_parser("info", help="print geometry facts of a STEP or STL file")
    i.add_argument("--input", required=True)
    i.set_defaults(fn=cmd_info)
    return ap


def main(argv=None) -> int:
    ap = build_parser()
    try:
        args = ap.parse_args(argv)
    except SystemExit as e:
        return int(e.code) if e.code is not None else 0
    setup_logging(args.verbose, args.log_file)
    try:
        return int(args.fn(args))
    except AiCadError as exc:
        log.error("%s", exc)
        return exc.exit_code
    except Exception as exc:  # unexpected
        log.exception("unexpected error: %s", exc)
        return 1


if __name__ == "__main__":
    sys.exit(main())
