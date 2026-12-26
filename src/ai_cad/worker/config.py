"""Worker settings. Defaults are initial software settings for AI-05 (4C/4T N97, ~16 GiB), to be tuned from measurements."""
from __future__ import annotations

from dataclasses import asdict, dataclass, fields
from pathlib import Path
from typing import Any, Optional

import yaml

from ..errors import ConfigError


@dataclass
class WorkerConfig:
    concurrency: int = 1
    max_memory_mib: int = 2048               # per-job RSS limit; the job process is killed above it
    min_available_memory_mib: int = 2048     # below this MemAvailable no job is started (job stays queued)
    task_timeout_seconds: int = 120
    complex_task_timeout_seconds: int = 300
    recycle_after_jobs: int = 100            # the worker loop exits cleanly after N jobs; a supervisor restarts it
    max_attempts: int = 2                    # attempts for jobs interrupted by a crashed worker
    temp_pause_c: Optional[float] = 85.0     # N97 Tjmax is 105 C; pause new jobs above this (only if a sensor is readable)
    temp_resume_c: float = 75.0
    poll_seconds: float = 0.2
    resource_wait_seconds: float = 30.0      # how long to wait for resources before returning a recoverable 'deferred' state

    def validate(self) -> "WorkerConfig":
        if not 1 <= self.concurrency <= 2:
            raise ConfigError("worker.concurrency must be 1 or 2 (unbounded concurrency is not allowed)")
        for k in ("max_memory_mib", "min_available_memory_mib", "task_timeout_seconds", "complex_task_timeout_seconds", "recycle_after_jobs", "max_attempts"):
            if getattr(self, k) <= 0:
                raise ConfigError(f"worker.{k} must be > 0")
        if self.complex_task_timeout_seconds < self.task_timeout_seconds:
            raise ConfigError("complex_task_timeout_seconds must be >= task_timeout_seconds")
        if self.temp_pause_c is not None and self.temp_resume_c >= self.temp_pause_c:
            raise ConfigError("temp_resume_c must be below temp_pause_c")
        return self

    @classmethod
    def from_dict(cls, d: dict[str, Any]) -> "WorkerConfig":
        d = d.get("worker", d)
        known = {f.name for f in fields(cls)}
        bad = set(d) - known
        if bad:
            raise ConfigError(f"unknown worker setting(s): {sorted(bad)}")
        return cls(**d).validate()

    @classmethod
    def load(cls, path: Optional[str | Path] = None) -> "WorkerConfig":
        if path is None:
            return cls().validate()
        try:
            return cls.from_dict(yaml.safe_load(Path(path).read_text()) or {})
        except OSError as e:
            raise ConfigError(f"cannot read worker config {path}: {e}") from e

    def to_dict(self) -> dict[str, Any]:
        return asdict(self)
