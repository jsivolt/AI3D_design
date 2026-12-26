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


def _parse_set(items) -> dict:
    import yaml
    out = {}
    for item in items or []:
        if "=" not in item:
            raise ConfigError(f"--set expects key=value, got {item!r}")
        k, v = item.split("=", 1)
        out[k.strip()] = yaml.safe_load(v)
    return out


def _generate_template(args, raw) -> int:
    from .templates import generate_design

    t = time.perf_counter()
    res = generate_design(args.config, args.output, overrides=_parse_set(args.set), validate=args.validate,
                          build_volume=args.build_volume)
    log.info("generated template %s: %d files in %s (%.1fs)", res.template, len(res.export.files), args.output, time.perf_counter() - t)
    for name in res.export.files:
        print(Path(args.output) / name)
    if res.validation:
        print(f"overall={res.validation.overall} " + " ".join(f"{k}={v}" for k, v in res.validation.counts.items()))
        return 4 if not res.ok else 0
    return 0


def cmd_generate(args) -> int:
    from .exporters.enclosure_export import generate_enclosure
    from .params import load_config
    from .schemas.params import is_design_config, load_raw

    raw = load_raw(args.config)
    if is_design_config(raw):
        return _generate_template(args, raw)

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


def cmd_templates(args) -> int:
    from .templates import get_template, list_templates

    if args.tcmd == "list":
        for t in list_templates():
            print(f"{t.name:22s} {t.title:24s} {t.description}")
    elif args.tcmd == "describe":
        d = get_template(args.name).describe()
        print(f"{d['name']} - {d['title']} (schema_version {d['schema_version']})\n{d['description']}")
        if d["notes"]:
            print(f"Note: {d['notes']}")
        print(f"\n{'parameter':34s}{'type':9s}{'default':>10s} {'unit':5s}{'min':>7s}{'max':>7s}  description")
        for r in d["parameters"]:
            print(f"{r['name']:34s}{str(r['type']):9s}{str(r['default']):>10s} {r['unit']:5s}{str(r['min'] if r['min'] is not None else ''):>7s}"
                  f"{str(r['max'] if r['max'] is not None else ''):>7s}  {r['description']}")
    elif args.tcmd == "schema":
        print(json.dumps(get_template(args.name).config_schema(), indent=2))
    elif args.tcmd == "default":
        import yaml
        print(yaml.safe_dump(get_template(args.name).default_config(), sort_keys=False))
    return 0


def cmd_project(args) -> int:
    from .projects import ProjectStore

    st = ProjectStore(args.root)
    if args.pcmd == "create":
        p = st.create(args.name, args.template, args.config, _parse_set(args.set), args.description, previews=not args.no_previews)
        print(f"created project {p.name}: {p.revisions()}")
    elif args.pcmd == "list":
        for n in st.list():
            print(n)
    else:
        p = st.open(args.name)
        if args.pcmd == "revise":
            print(p.revise(_parse_set(args.set), args.note or "", args.base, previews=not args.no_previews))
        elif args.pcmd == "rollback":
            print(p.rollback(args.to, args.note or "", previews=not args.no_previews))
        elif args.pcmd == "history":
            for e in p.history():
                ch = ", ".join(f"{k}: {v['from']}->{v['to']}" for k, v in e.get("param_changes", {}).get("changed", {}).items())
                print(f"{e['rev']}  {e['status']:6s} {e['action']:9s} {e['created']}  {e.get('validation') or e.get('error', '')}  {ch}")
        elif args.pcmd == "diff":
            print(json.dumps(p.diff(args.rev_from, args.rev_to), indent=2))
        elif args.pcmd == "verify":
            r = p.verify(args.rev)
            print(json.dumps(r, indent=2))
            return 0 if r["ok"] else 3
    return 0


def cmd_slice(args) -> int:
    from .slicer import BambuSlicer, ProfileSet

    prof = ProfileSet.from_printerbot(args.profile_dir)
    r = BambuSlicer().slice(args.input, prof.printer, prof.process, prof.filament, args.output, support=True if args.support else None, timeout_s=args.timeout)
    print(json.dumps({k: v for k, v in r.to_dict().items() if k not in ("extra",)}, indent=2, default=str))
    return 0 if r.ok else 5


def cmd_materials(args) -> int:
    from .materials import MaterialStore, analyse, import_measurements, write_record_template

    st = MaterialStore(args.root)
    if args.mcmd == "init":
        print("added:", st.init_defaults())
    elif args.mcmd == "list":
        for k in st.keys():
            m = st.load(k)
            print(f"{k:45s} v{m.version} {m.status.value:20s} awaiting_calibration={m.awaiting_calibration}")
    elif args.mcmd == "template":
        print(write_record_template(args.output))
    elif args.mcmd == "import":
        rep = import_measurements(args.file)
        print(json.dumps({"accepted": len(rep.accepted), "rejected": rep.rejected, "skipped_blank": rep.skipped_blank,
                          "stats": analyse(rep.accepted)}, indent=2))
        return 0 if rep.ok else 2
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
    g.add_argument("--set", action="append", metavar="KEY=VALUE", help="override a parameter, e.g. enclosure.width_mm=70 (legacy) or width=90 (templates)")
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
    tp = sub.add_parser("templates", help="list/describe design templates and export their JSON schema")
    tsub = tp.add_subparsers(dest="tcmd", required=True)
    tsub.add_parser("list")
    for nm in ("describe", "schema", "default"):
        x = tsub.add_parser(nm)
        x.add_argument("name")
    tp.set_defaults(fn=cmd_templates)
    pj = sub.add_parser("project", help="design projects with immutable revisions")
    pj.add_argument("--root", default="projects")
    psub = pj.add_subparsers(dest="pcmd", required=True)
    x = psub.add_parser("create"); x.add_argument("name"); x.add_argument("--template", default="electronic_enclosure")
    x.add_argument("--config"); x.add_argument("--description", default="")
    psub.add_parser("list")
    for nm in ("revise", "rollback", "history", "diff", "verify"):
        y = psub.add_parser(nm); y.add_argument("name")
        if nm == "revise":
            y.add_argument("--base", help="revision to base on (default: latest ok)")
        if nm == "rollback":
            y.add_argument("--to", required=True)
        if nm == "diff":
            y.add_argument("--from", dest="rev_from", required=True); y.add_argument("--to", dest="rev_to", required=True)
        if nm == "verify":
            y.add_argument("--rev", required=True)
    for nm in ("create", "revise", "rollback"):
        psub.choices[nm].add_argument("--note"); psub.choices[nm].add_argument("--no-previews", action="store_true")
    for nm in ("create", "revise"):
        psub.choices[nm].add_argument("--set", action="append", metavar="KEY=VALUE")
    pj.set_defaults(fn=cmd_project)
    sl = sub.add_parser("slice", help="offline slice an STL/3MF with Bambu Studio (never contacts a printer)")
    sl.add_argument("--input", required=True); sl.add_argument("--output", required=True); sl.add_argument("--profile-dir")
    sl.add_argument("--support", action="store_true"); sl.add_argument("--timeout", type=float, default=300)
    sl.set_defaults(fn=cmd_slice)
    mt = sub.add_parser("materials", help="material/tolerance profile database")
    mt.add_argument("--root", default="data/materials")
    msub = mt.add_subparsers(dest="mcmd", required=True)
    msub.add_parser("init"); msub.add_parser("list")
    z = msub.add_parser("template"); z.add_argument("--output", default="outputs/tolerance_record_template.csv")
    z = msub.add_parser("import"); z.add_argument("file")
    mt.set_defaults(fn=cmd_materials)
    from . import cli_c
    cli_c.register(sub)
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
