"""Pydantic parameter system: typed fields with unit, range, default, description and cross-field constraints."""
from __future__ import annotations

import json
from pathlib import Path
from typing import Any, Optional

import yaml
from pydantic import BaseModel, ConfigDict, Field

from ..errors import ConfigError

SCHEMA_VERSION = 1


def P(default: Any, description: str, unit: str = "mm", ge: Optional[float] = None, le: Optional[float] = None,
      gt: Optional[float] = None, lt: Optional[float] = None):
    """Field with a unit and description exported to JSON Schema (`x-unit`)."""
    kw: dict[str, Any] = {"description": description, "json_schema_extra": {"x-unit": unit}}
    for k, v in (("ge", ge), ("le", le), ("gt", gt), ("lt", lt)):
        if v is not None:
            kw[k] = v
    return Field(default, **kw)


class ParamModel(BaseModel):
    """Base for template parameters: unknown keys are errors, assignment is re-validated."""

    model_config = ConfigDict(extra="forbid", validate_assignment=True)


def load_raw(source) -> dict:
    """Load a design config from a path (.yaml/.yml/.json), a JSON/YAML string-free dict, or return the dict."""
    if isinstance(source, dict):
        return json.loads(json.dumps(source))
    p = Path(source)
    if not p.is_file():
        raise ConfigError(f"config file not found: {p}")
    try:
        text = p.read_text(encoding="utf-8")
        data = json.loads(text) if p.suffix.lower() == ".json" else yaml.safe_load(text)
    except (json.JSONDecodeError, yaml.YAMLError) as exc:
        raise ConfigError(f"invalid {p.suffix} in {p}: {exc}") from exc
    if not isinstance(data, dict):
        raise ConfigError(f"{p}: top level must be a mapping")
    return data


def apply_overrides(data: dict, overrides: Optional[dict[str, Any]]) -> dict:
    """Apply dotted-key overrides to `data['parameters']`, e.g. {'width': 90} or {'enclosure.width_mm': 70}."""
    data = json.loads(json.dumps(data))
    params = data.setdefault("parameters", {})
    for key, val in (overrides or {}).items():
        parts = key.split(".")
        cur = params
        for part in parts[:-1]:
            if not isinstance(cur.get(part), dict):
                raise ConfigError(f"unknown parameter path {key!r}")
            cur = cur[part]
        if parts[-1] not in cur:
            raise ConfigError(f"unknown parameter {key!r}")
        cur[parts[-1]] = val
    return data


def is_design_config(data: dict) -> bool:
    return isinstance(data, dict) and "template" in data


def check_header(data: dict) -> None:
    v = data.get("schema_version")
    if v != SCHEMA_VERSION:
        raise ConfigError(f"unsupported schema_version {v!r}; this SDK understands {SCHEMA_VERSION}")
    u = data.get("units", "mm")
    if u != "mm":
        raise ConfigError(f"units must be 'mm' (got {u!r}); the SDK is millimetre-only")
    if not isinstance(data.get("template"), str):
        raise ConfigError("'template' (string) is required")
    if not isinstance(data.get("parameters", {}), dict):
        raise ConfigError("'parameters' must be a mapping")
