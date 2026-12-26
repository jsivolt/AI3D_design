"""Template base class, registry and the config -> geometry -> export -> validation pipeline."""
from __future__ import annotations

import json
import time
from dataclasses import dataclass, field
from pathlib import Path
from typing import Any, ClassVar, Optional, Type

from pydantic import ValidationError

from ..assembly import Assembly
from ..core.types import ExportResult, Part, ValidationResult
from ..errors import AiCadError, ConfigError, GeometryError, TemplateError
from ..exporters.io import export_step, export_stl
from ..schemas.params import SCHEMA_VERSION, ParamModel, apply_overrides, check_header, load_raw
from ..utils.log import get_logger

log = get_logger("template")


@dataclass
class TemplateOutput:
    parts: dict[str, Part]
    assembly: Optional[Assembly] = None
    notes: list[str] = field(default_factory=list)
    # instance pairs where overlap is intended (e.g. press fits); reported, not failed
    allowed_overlaps: list[tuple[str, str]] = field(default_factory=list)


@dataclass
class GenerationResult:
    template: str
    params: dict[str, Any]
    export: ExportResult
    validation: Optional[ValidationResult] = None
    assembly_checks: list[dict] = field(default_factory=list)
    timings: dict[str, float] = field(default_factory=dict)
    output: Optional[TemplateOutput] = None

    @property
    def ok(self) -> bool:
        return self.export.ok and (self.validation is None or self.validation.passed) and all(c["status"] != "FAIL" for c in self.assembly_checks)


class Template:
    """Subclass, set the class attributes and implement `build`. Register with `@register`."""

    name: ClassVar[str] = ""
    title: ClassVar[str] = ""
    description: ClassVar[str] = ""
    params_model: ClassVar[Type[ParamModel]]
    schema_version: ClassVar[int] = SCHEMA_VERSION
    notes: ClassVar[str] = ""

    # ---- to implement
    def build(self, params: Any) -> TemplateOutput:  # pragma: no cover - abstract
        raise NotImplementedError

    # ---- config handling
    def parse(self, parameters: dict) -> Any:
        try:
            return self.params_model.model_validate(parameters or {})
        except ValidationError as exc:
            raise ConfigError(f"invalid parameters for template {self.name!r}: " + "; ".join(
                f"{'.'.join(map(str, e['loc'])) or '<root>'}: {e['msg']}" for e in exc.errors())) from exc

    def default_config(self) -> dict:
        return {"schema_version": self.schema_version, "template": self.name, "units": "mm",
                "parameters": json.loads(self.params_model().model_dump_json())}

    def config_schema(self) -> dict:
        return {"$schema": "https://json-schema.org/draft/2020-12/schema", "title": f"ai_cad design config: {self.name}",
                "type": "object", "required": ["schema_version", "template", "parameters"], "additionalProperties": False,
                "properties": {"schema_version": {"const": self.schema_version}, "template": {"const": self.name},
                               "units": {"const": "mm", "default": "mm"},
                               "parameters": self.params_model.model_json_schema()}}

    def describe(self) -> dict:
        return {"name": self.name, "title": self.title, "description": self.description, "schema_version": self.schema_version,
                "notes": self.notes, "parameters": flatten_parameters(self.params_model)}

    # ---- output
    def export(self, out: TemplateOutput, params: Any, out_dir: Path) -> dict[str, Path]:
        files: dict[str, Path] = {}
        for pname, part in out.parts.items():
            g = part.printable()
            files[f"{pname}.step"] = export_step(g.native, out_dir / f"{pname}.step")
            files[f"{pname}.stl"] = export_stl(g.native, out_dir / f"{pname}.stl")
        if out.assembly is not None and len(out.assembly.instances) > 1:
            files["assembly.step"] = out.assembly.export_step(out_dir / "assembly.step")
        return files

    def expected_solids(self, out: TemplateOutput) -> dict[str, int]:
        d = {n: p.geometry.solid_count for n, p in out.parts.items()}
        if out.assembly is not None:
            d["assembly"] = sum(i.part.geometry.solid_count for i in out.assembly.instances.values())
        return d


# --------------------------------------------------------------------------- registry
_REGISTRY: dict[str, Template] = {}


def register(cls: Type[Template]) -> Type[Template]:
    if not cls.name:
        raise TemplateError("template class needs a name")
    if cls.name in _REGISTRY:
        raise TemplateError(f"template {cls.name!r} already registered")
    _REGISTRY[cls.name] = cls()
    return cls


def _load_builtin() -> None:
    from . import builtin  # noqa: F401


def get_template(name: str) -> Template:
    _load_builtin()
    if name not in _REGISTRY:
        raise TemplateError(f"unknown template {name!r}; available: {sorted(_REGISTRY)}")
    return _REGISTRY[name]


def list_templates() -> list[Template]:
    _load_builtin()
    return [_REGISTRY[k] for k in sorted(_REGISTRY)]


# --------------------------------------------------------------------------- schema description
def flatten_parameters(model: Type[ParamModel], prefix: str = "", _defs: Optional[dict] = None) -> list[dict]:
    sch = model.model_json_schema()
    defs = sch.get("$defs", {})
    rows: list[dict] = []

    def resolve(node):
        if "$ref" in node:
            return defs[node["$ref"].split("/")[-1]]
        if "allOf" in node and len(node["allOf"]) == 1 and "$ref" in node["allOf"][0]:
            return defs[node["allOf"][0]["$ref"].split("/")[-1]]
        return node

    def walk(props: dict, pre: str):
        for k, v in props.items():
            r = resolve(v)
            if r.get("type") == "object" and "properties" in r:
                walk(r["properties"], f"{pre}{k}.")
                continue
            lo = v.get("minimum", v.get("exclusiveMinimum"))
            hi = v.get("maximum", v.get("exclusiveMaximum"))
            rows.append({"name": f"{pre}{k}", "type": v.get("type", r.get("type", "string")), "default": v.get("default"),
                         "unit": v.get("x-unit", "mm" if k.endswith("_mm") else ""), "min": lo, "max": hi, "exclusive_min": "exclusiveMinimum" in v,
                         "description": v.get("description", ""), "enum": v.get("enum")})

    walk(sch.get("properties", {}), prefix)
    return rows


# --------------------------------------------------------------------------- pipeline
def build_from_config(source, overrides: Optional[dict[str, Any]] = None) -> tuple[Template, Any, TemplateOutput]:
    data = load_raw(source)
    check_header(data)
    data = apply_overrides(data, overrides)
    tpl = get_template(data["template"])
    if data.get("schema_version") != tpl.schema_version:
        raise ConfigError(f"template {tpl.name} needs schema_version {tpl.schema_version}")
    params = tpl.parse(data.get("parameters", {}))
    try:
        out = tpl.build(params)
    except AiCadError:
        raise
    except Exception as exc:
        raise GeometryError(f"template {tpl.name!r} failed to build: {exc}") from exc
    return tpl, params, out


def generate_design(source, out_dir, overrides: Optional[dict[str, Any]] = None, validate: bool = True,
                    build_volume=None) -> GenerationResult:
    """config (path or dict) -> parts -> STEP/STL (+assembly) -> validation report. Raises AiCadError on bad input."""
    from ..validation.printability import PrinterProfile
    from ..validation.runner import render_markdown, validate_directory

    t0 = time.perf_counter()
    out_dir = Path(out_dir)
    tpl, params, out = build_from_config(source, overrides)
    t1 = time.perf_counter()
    out_dir.mkdir(parents=True, exist_ok=True)
    try:
        files = tpl.export(out, params, out_dir)
    except AiCadError:
        raise
    except Exception as exc:
        raise GeometryError(f"export failed: {exc}") from exc
    pj = out_dir / "design_resolved.json"
    pj.write_text(json.dumps({"schema_version": tpl.schema_version, "template": tpl.name, "units": "mm",
                              "parameters": json.loads(params.model_dump_json())}, indent=2), encoding="utf-8")
    files["design_resolved.json"] = pj
    t2 = time.perf_counter()
    res = GenerationResult(tpl.name, json.loads(params.model_dump_json()), ExportResult(True, files, t2 - t1), output=out)
    if out.assembly is not None and len(out.assembly.instances) > 1:
        asm = out.assembly
        for a, b, v in ((r["a"], r["b"], r["volume_mm3"]) for r in asm.interference_matrix()):
            allowed = (a, b) in out.allowed_overlaps or (b, a) in out.allowed_overlaps
            res.assembly_checks.append({"constraint": "interference", "a": a, "b": b, "measured": v,
                                        "status": "WARNING" if allowed else "FAIL", "detail": f"overlap {v:.4f} mm3 ({'declared intentional' if allowed else 'unexpected'})"})
        res.assembly_checks += asm.check_constraints()
        if not any(c["constraint"] == "interference" for c in res.assembly_checks):
            res.assembly_checks.append({"constraint": "interference", "a": "*", "b": "*", "measured": 0.0, "status": "PASS", "detail": "no overlapping instance pairs"})
    if validate:
        prof = PrinterProfile()
        if build_volume:
            prof.build_volume_mm = tuple(float(x) for x in build_volume)
        not_printed = {n for n, p in out.parts.items() if p.metadata.get("kind") == "mock"}
        vr = validate_directory(out_dir, out_dir, prof, expected_solids=tpl.expected_solids(out), not_printed=not_printed)
        if res.assembly_checks:
            vr["assembly_checks"] = res.assembly_checks
            if any(c["status"] == "FAIL" for c in res.assembly_checks):
                vr["overall"] = "FAIL"
            (out_dir / "validation.json").write_text(json.dumps(vr, indent=2, default=str), encoding="utf-8")
            (out_dir / "validation.md").write_text(render_markdown(vr) + "\n## Assembly checks\n\n" + "\n".join(
                f"- {c['status']}: {c['constraint']} {c['a']}/{c['b']}: {c['detail']}" for c in res.assembly_checks) + "\n", encoding="utf-8")
        counts: dict[str, int] = {}
        for r in vr["files"].values():
            for k, v in r["counts"].items():
                counts[k] = counts.get(k, 0) + v
        res.validation = ValidationResult(vr["overall"], counts, vr, out_dir / "validation.json", vr.get("elapsed_s", 0.0))
    t3 = time.perf_counter()
    res.timings = {"build_s": round(t1 - t0, 3), "export_s": round(t2 - t1, 3), "validate_s": round(t3 - t2, 3), "total_s": round(t3 - t0, 3)}
    log.info("generated template %s -> %s in %.2fs", tpl.name, out_dir, t3 - t0)
    return res
