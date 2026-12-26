"""Phase C CLI subcommands (engine, thickness, printability, orient, toolpath, review, suggest, patch, queue, materials-compare).
Registered from cli.build_parser; existing commands are untouched. Nothing here contacts a printer."""
from __future__ import annotations

import json
from pathlib import Path

from .errors import ConfigError


def _ctx(args):
    from .validation.context import ValidationContext
    from .validation.material_validation import context_for_material
    mat = getattr(args, "material", None)
    nominal = getattr(args, "profile", "printerbot") == "nominal"
    if mat:
        return context_for_material(mat, None, not nominal)
    return ValidationContext.nominal_context() if nominal else ValidationContext.from_printerbot()


def _mesh(path):
    import trimesh
    m = trimesh.load(path, force="mesh")
    if len(m.faces) == 0:
        raise ConfigError(f"{path}: empty or unreadable mesh")
    return m


def cmd_engine(args) -> int:
    from .validation.engine import ValidationEngine
    rep = ValidationEngine(_ctx(args), mode=args.mode).validate_directory(args.input)
    out = Path(args.output or args.input)
    rep.write(out)
    print(json.dumps({"overall": rep.overall, "counts": rep.counts(), "mode": rep.mode, "report": str(out / "engineering_validation.json")}, indent=2))
    return 4 if rep.overall == "FAIL" else 0


def cmd_thickness(args) -> int:
    from .validation.thickness import analyze_thickness, render_thickness_png, thickness_findings
    m = _mesh(args.input)
    ctx = _ctx(args)
    r = analyze_thickness(m, ctx, max_samples=args.samples)
    f = thickness_findings(r, ctx, Path(args.input).stem)
    if args.png:
        render_thickness_png(m, r, args.png)
    print(json.dumps({"summary": r.summary(), "regions": [g.to_dict() for g in r.regions[:20]], "findings": [x.to_dict() for x in f]}, indent=2, default=str))
    return 4 if any(x.status == "FAIL" for x in f) else 0


def cmd_printability(args) -> int:
    from .validation.fdm import analyze_printability, printability_findings, render_risk_png, rotation_down
    m = _mesh(args.input)
    ctx = _ctx(args)
    R = rotation_down(args.orient) if args.orient else None
    r = analyze_printability(m, ctx, R)
    f = printability_findings(r, ctx, Path(args.input).stem)
    if args.png:
        render_risk_png(m, r, ctx, args.png, R)
    print(json.dumps({"risk_rating": r.risk_rating, "risks": [x.to_dict() for x in r.risks[:30]], "findings": [x.to_dict() for x in f]}, indent=2, default=str))
    return 4 if any(x.status == "FAIL" for x in f) else 0


def cmd_orient(args) -> int:
    from .slicer import BambuSlicer, ProfileSet
    from .validation.orientation import optimize_orientation
    from .exporters.io import step_shape
    from .core.geometry import Geometry
    src = Path(args.input)
    part = _mesh(src) if src.suffix.lower() == ".stl" else Geometry(step_shape(src))
    ctx = _ctx(args)
    kw = {}
    if args.slice_top > 0:
        prof = ProfileSet.from_printerbot()
        kw = dict(slicer=BambuSlicer(), slice_top=min(args.slice_top, 3), output_dir=args.output)
        res = optimize_orientation(part, prof, None, args.max_candidates, user_orientations=args.orientation or (), **kw)
    else:
        res = optimize_orientation(part, ctx, None, args.max_candidates, user_orientations=args.orientation or ())
    Path(args.output).mkdir(parents=True, exist_ok=True)
    (Path(args.output) / "orientation.json").write_text(json.dumps(res.to_dict(), indent=2, default=str))
    for c in res.candidates:
        print(f"{c.rank}. {c.name:12s} cost={c.cost:.3f} feasible={c.feasible} " + ", ".join(f"{k}={v:.3g}" for k, v in c.scores.items() if k in ("support_volume_mm3", "height_mm", "first_layer_mm2")))
    print("recommended:", res.recommended.name if res.recommended else None, "-", res.reason)
    return 0


def cmd_toolpath(args) -> int:
    from .validation.toolpath import check_integrity, cross_check, parse_gcode
    ctx = _ctx(args)
    st = parse_gcode(args.gcode)
    bounds = _mesh(args.mesh).bounds if args.mesh else None
    f = check_integrity(args.gcode, args.threemf, st) + cross_check(st, ctx, bounds, None, args.log)
    print(json.dumps({"stats": st.to_dict(), "findings": [x.to_dict() for x in f]}, indent=2, default=str))
    return 4 if any(x.status == "FAIL" for x in f) else 0


def cmd_materials_compare(args) -> int:
    from .validation.material_validation import compare_materials
    print(json.dumps(compare_materials(printer_profile=False), indent=2))
    return 0


def _rm(args):
    from .projects import ProjectStore
    from .readiness import ReadinessManager
    return ReadinessManager(ProjectStore(args.root).open(args.name), _ctx(args), getattr(args, "material", None))


def cmd_review(args) -> int:
    from .projects import ProjectStore
    from .validation.engine import ValidationEngine
    rm = _rm(args)
    c = args.rcmd
    if c == "validate":
        p = ProjectStore(args.root).open(args.name)
        rep = ValidationEngine(_ctx(args), mode=args.mode).validate_directory(p.root / "revisions" / args.rev / "models")
        print(json.dumps(rm.record_validation(args.rev, rep)))
    elif c == "slice":
        from .slicer import BambuSlicer, ProfileSet
        p = ProjectStore(args.root).open(args.name)
        prof = ProfileSet.from_printerbot()
        stl = sorted((p.root / "revisions" / args.rev / "models").glob(f"{args.part}.stl"))
        if not stl:
            raise ConfigError(f"no STL named {args.part}.stl in {args.rev}")
        r = BambuSlicer().slice(stl[0], prof.printer, prof.process, prof.filament, p.root / "slices" / args.rev, timeout_s=args.timeout)
        p.record_slice(args.rev, r.to_dict())
        print(json.dumps({"ok": r.ok, "time_s": r.time_s, "filament_g": r.filament_g}))
        return 0 if r.ok else 5
    elif c == "status":
        print(json.dumps(rm.status(args.rev).to_dict(), indent=2, default=str))
    elif c == "add":
        print(json.dumps(rm.add_review(args.rev, args.rule, args.decision, args.by, args.comment, args.part, args.evidence, args.residual_risk), indent=2, default=str))
    elif c == "approve":
        print(json.dumps(rm.approve_for_test_print(args.rev, args.by, args.comment, args.residual_risk), indent=2, default=str))
    elif c == "withdraw":
        print(json.dumps(rm.withdraw(args.rev, args.event, args.by, args.reason), indent=2, default=str))
    elif c == "physical":
        data = json.loads(Path(args.file).read_text())
        print(json.dumps(rm.record_physical(args.rev, args.by, data.get("print_info", {}), data.get("measurements", [])), indent=2, default=str))
    return 0


def cmd_suggest(args) -> int:
    import yaml
    from .correction.patch import patch_from_suggestions
    from .correction.suggest import suggest
    rm = _rm(args)
    d = rm.p.design(args.rev)
    s = suggest(rm.findings(args.rev), d.get("template"), d.get("parameters"), _ctx(args))
    patch = patch_from_suggestions(s, d.get("template"), args.rev)
    if args.write_patch and patch:
        Path(args.write_patch).write_text(yaml.safe_dump(patch.to_dict(), sort_keys=False))
    print(json.dumps({"suggestions": [x.to_dict() for x in s], "patch": patch.to_dict() if patch else None, "applied": False,
                      "note": "nothing was changed; apply with 'patch apply' after review"}, indent=2, default=str))
    return 0


def cmd_patch(args) -> int:
    from .correction.patch import apply_patch, load_patch
    from .projects import ProjectStore
    p = ProjectStore(args.root).open(args.name)
    r = apply_patch(p, load_patch(args.patch), args.confirm_by, _ctx(args), mode=args.mode)
    print(json.dumps(r, indent=2, default=str))
    return 4 if r["overall"] == "FAIL" else 0


def cmd_queue(args) -> int:
    from .worker import JobQueue, Worker, WorkerConfig
    q = JobQueue(args.queue)
    cfg = WorkerConfig.load(args.config)
    c = args.qcmd
    if c == "submit":
        params = json.loads(args.params) if args.params else {}
        j = q.submit(args.kind, params, args.complex, args.timeout)
        print(j.id)
    elif c == "run":
        done = Worker(q, cfg).run_until_empty(args.max_jobs)
        print(json.dumps([{"id": j.id, "state": j.state, "duration_s": j.duration_s, "rss_peak_mib": j.rss_peak_mib, "error": j.error} for j in done], indent=2))
        return 0 if all(j.state == "done" for j in done) else 7
    elif c == "list":
        for j in q.list():
            print(f"{j.id} {j.kind:12s} {j.state:16s} {j.duration_s or '':>8} {j.error or ''}")
    elif c == "stats":
        print(json.dumps(q.stats()))
    elif c == "cancel":
        print(q.cancel(args.id).state)
    return 0


def register(sub) -> None:
    def common(p, material=True):
        p.add_argument("--profile", choices=("printerbot", "nominal"), default="printerbot", help="printer profile: printerbot (effective slicer volume) or nominal")
        if material:
            p.add_argument("--material", help="PLA|PETG|ABS|ASA|TPU|PA (ASSUMED rules unless calibrated)")

    e = sub.add_parser("engine", help="unified engineering validation of a model directory (quick|full)")
    e.add_argument("--input", required=True); e.add_argument("--output"); e.add_argument("--mode", choices=("quick", "full"), default="full")
    common(e); e.set_defaults(fn=cmd_engine)
    t = sub.add_parser("thickness", help="advanced wall-thickness analysis of an STL")
    t.add_argument("--input", required=True); t.add_argument("--png"); t.add_argument("--samples", type=int, default=20000)
    common(t); t.set_defaults(fn=cmd_thickness)
    pr = sub.add_parser("printability", help="FDM printability analysis of an STL")
    pr.add_argument("--input", required=True); pr.add_argument("--png"); pr.add_argument("--orient", help="bottom face: +X -X +Y -Y +Z -Z")
    common(pr); pr.set_defaults(fn=cmd_printability)
    o = sub.add_parser("orient", help="rank print orientations (stage 1 geometry, optional stage 2 real slices of the top candidates)")
    o.add_argument("--input", required=True); o.add_argument("--output", default="outputs/orientation")
    o.add_argument("--max-candidates", type=int, default=6); o.add_argument("--slice-top", type=int, default=0, help="slice the best N candidates (max 3)")
    o.add_argument("--orientation", action="append", help="additional user orientation, e.g. +X")
    common(o); o.set_defaults(fn=cmd_orient)
    tp = sub.add_parser("toolpath", help="G-code / 3MF feedback checks against the CAD mesh (offline files only)")
    tp.add_argument("--gcode", required=True); tp.add_argument("--mesh"); tp.add_argument("--threemf"); tp.add_argument("--log")
    common(tp); tp.set_defaults(fn=cmd_toolpath)
    mc = sub.add_parser("materials-compare", help="rule values of the six supported materials")
    mc.set_defaults(fn=cmd_materials_compare)

    rv = sub.add_parser("review", help="manual review and manufacturing readiness of a project revision")
    rv.add_argument("--root", default="projects"); rv.add_argument("name")
    rsub = rv.add_subparsers(dest="rcmd", required=True)
    for nm in ("validate", "slice", "status", "add", "approve", "withdraw", "physical"):
        x = rsub.add_parser(nm); x.add_argument("--rev", required=True); common(x)
        if nm == "validate":
            x.add_argument("--mode", choices=("quick", "full"), default="full")
        if nm == "slice":
            x.add_argument("--part", default="base"); x.add_argument("--timeout", type=float, default=300)
        if nm in ("add", "approve", "withdraw", "physical"):
            x.add_argument("--by", required=True, help="reviewer/approver name")
        if nm == "add":
            x.add_argument("--rule", required=True); x.add_argument("--decision", choices=("ACCEPT_RISK", "REJECT", "NOTE"), required=True)
            x.add_argument("--comment", required=True); x.add_argument("--part"); x.add_argument("--evidence", action="append"); x.add_argument("--residual-risk", default="")
        if nm == "approve":
            x.add_argument("--comment", required=True); x.add_argument("--residual-risk", default="")
        if nm == "withdraw":
            x.add_argument("--event", required=True); x.add_argument("--reason", required=True)
        if nm == "physical":
            x.add_argument("--file", required=True, help="JSON with print_info and measurements from a real print")
    rv.set_defaults(fn=cmd_review)
    sg = sub.add_parser("suggest", help="design correction suggestions for a recorded revision validation (changes nothing)")
    sg.add_argument("--root", default="projects"); sg.add_argument("name"); sg.add_argument("--rev", required=True); sg.add_argument("--write-patch")
    common(sg); sg.set_defaults(fn=cmd_suggest)
    pt = sub.add_parser("patch", help="apply a user-confirmed parameter patch as a NEW revision, then re-validate")
    pt.add_argument("--root", default="projects"); pt.add_argument("name"); pt.add_argument("--patch", required=True)
    pt.add_argument("--confirm-by", required=True); pt.add_argument("--mode", choices=("quick", "full"), default="full")
    common(pt); pt.set_defaults(fn=cmd_patch)
    qu = sub.add_parser("queue", help="local single-worker job queue")
    qu.add_argument("--queue", default="data/queue"); qu.add_argument("--config", help="worker config yaml")
    qsub = qu.add_subparsers(dest="qcmd", required=True)
    s = qsub.add_parser("submit"); s.add_argument("kind"); s.add_argument("--params", help="JSON"); s.add_argument("--complex", action="store_true"); s.add_argument("--timeout", type=float)
    r = qsub.add_parser("run"); r.add_argument("--max-jobs", type=int)
    qsub.add_parser("list"); qsub.add_parser("stats")
    c = qsub.add_parser("cancel"); c.add_argument("id")
    qu.set_defaults(fn=cmd_queue)
