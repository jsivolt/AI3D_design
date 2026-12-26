"""Local file-based job queue and single-worker executor.

queue_dir/jobs/<id>.json carries the state; claims happen under an flock so two workers never run the same job.
Each job runs in its own subprocess with a wall-clock timeout and an RSS limit; failures are isolated and recorded.
"""
from __future__ import annotations

import fcntl
import json
import os
import shutil
import subprocess
import sys
import time
import uuid
from concurrent.futures import ThreadPoolExecutor
from contextlib import contextmanager
from dataclasses import asdict, dataclass, field
from datetime import datetime, timezone
from pathlib import Path
from typing import Any, Iterator, Optional

from ..errors import AiCadError, ConfigError
from .config import WorkerConfig
from .jobs import HANDLERS
from .resources import ResourceGuard, proc_rss_mib

STATES = ("queued", "running", "done", "failed", "timeout", "memory_exceeded", "cancelled", "interrupted")
TERMINAL = {"done", "failed", "timeout", "memory_exceeded", "cancelled", "interrupted"}


def _now() -> str:
    return datetime.now(timezone.utc).isoformat(timespec="seconds")


@dataclass
class Job:
    id: str
    kind: str
    params: dict[str, Any] = field(default_factory=dict)
    complex: bool = False
    timeout_s: Optional[float] = None       # may only shorten the configured limit
    state: str = "queued"
    attempts: int = 0
    created: str = ""
    started: Optional[str] = None
    finished: Optional[str] = None
    pid: Optional[int] = None
    worker_pid: Optional[int] = None
    duration_s: Optional[float] = None
    rss_peak_mib: Optional[float] = None
    result: Optional[dict[str, Any]] = None
    error: Optional[str] = None
    recoverable: bool = False
    note: str = ""

    def to_dict(self) -> dict[str, Any]:
        return asdict(self)


class JobQueue:
    def __init__(self, root: str | Path):
        self.root = Path(root)
        self.jobs_dir = self.root / "jobs"
        self.work_dir = self.root / "work"
        self.jobs_dir.mkdir(parents=True, exist_ok=True)
        self.work_dir.mkdir(parents=True, exist_ok=True)

    @contextmanager
    def _lock(self) -> Iterator[None]:
        fd = os.open(self.root / ".queue.lock", os.O_RDWR | os.O_CREAT, 0o644)
        try:
            fcntl.flock(fd, fcntl.LOCK_EX)
            yield
        finally:
            fcntl.flock(fd, fcntl.LOCK_UN)
            os.close(fd)

    def _path(self, jid: str) -> Path:
        return self.jobs_dir / f"{jid}.json"

    def _write(self, job: Job) -> None:
        tmp = self.jobs_dir / f".{job.id}.{os.getpid()}.tmp"
        tmp.write_text(json.dumps(job.to_dict(), indent=1, default=str))
        os.replace(tmp, self._path(job.id))

    def get(self, jid: str) -> Job:
        try:
            return Job(**json.loads(self._path(jid).read_text()))
        except (OSError, ValueError, TypeError) as e:
            raise ConfigError(f"job {jid!r} not found or unreadable: {e}") from e

    def list(self, state: Optional[str] = None) -> list[Job]:
        out = []
        for p in sorted(self.jobs_dir.glob("*.json")):
            try:
                j = Job(**json.loads(p.read_text()))
            except (OSError, ValueError, TypeError):
                continue
            if state is None or j.state == state:
                out.append(j)
        return sorted(out, key=lambda j: j.id)

    def submit(self, kind: str, params: Optional[dict[str, Any]] = None, complex: bool = False, timeout_s: Optional[float] = None) -> Job:
        if kind not in HANDLERS:
            raise ConfigError(f"unknown job kind {kind!r}; known: {sorted(HANDLERS)}")
        job = Job(id=f"{time.time_ns():019d}-{uuid.uuid4().hex[:6]}", kind=kind, params=params or {}, complex=complex, timeout_s=timeout_s, created=_now())
        with self._lock():
            self._write(job)
        return job

    def cancel(self, jid: str) -> Job:
        with self._lock():
            j = self.get(jid)
            if j.state != "queued":
                raise ConfigError(f"only queued jobs can be cancelled; {jid} is {j.state}")
            j.state, j.finished = "cancelled", _now()
            self._write(j)
        return j

    def claim(self, worker_pid: int) -> Optional[Job]:
        with self._lock():
            for j in self.list("queued"):
                j.state, j.started, j.worker_pid, j.attempts = "running", _now(), worker_pid, j.attempts + 1
                self._write(j)
                return j
        return None

    def update(self, job: Job) -> None:
        with self._lock():
            self._write(job)

    def recover(self, max_attempts: int) -> list[str]:
        """Jobs left 'running' by a dead worker are re-queued (or marked interrupted after max_attempts)."""
        fixed = []
        with self._lock():
            for j in self.list("running"):
                if j.worker_pid and _alive(j.worker_pid) and j.worker_pid != os.getpid():
                    continue
                if j.pid and _alive(j.pid):
                    try:
                        os.kill(j.pid, 9)                    # orphaned job subprocess of the dead worker
                    except OSError:
                        pass
                shutil.rmtree(self.work_dir / j.id, ignore_errors=True)
                if j.attempts >= max_attempts:
                    j.state, j.finished, j.error, j.recoverable = "interrupted", _now(), "worker died while running this job", True
                else:
                    j.state, j.started, j.pid, j.worker_pid = "queued", None, None, None
                    j.note = f"re-queued after worker crash (attempt {j.attempts})"
                self._write(j)
                fixed.append(j.id)
        return fixed

    def stats(self) -> dict[str, int]:
        c: dict[str, int] = {s: 0 for s in STATES}
        for j in self.list():
            c[j.state] = c.get(j.state, 0) + 1
        return c


def _alive(pid: int) -> bool:
    try:
        os.kill(pid, 0)
    except ProcessLookupError:
        return False
    except PermissionError:
        return True
    try:
        return Path(f"/proc/{pid}/stat").read_text().split()[2] != "Z"
    except OSError:
        return False


class Worker:
    def __init__(self, queue: JobQueue, config: Optional[WorkerConfig] = None, keep_workdirs: bool = False, python: Optional[str] = None):
        self.q = queue
        self.cfg = (config or WorkerConfig()).validate()
        self.keep = keep_workdirs
        self.python = python or sys.executable
        self.guard = ResourceGuard(self.cfg.min_available_memory_mib, self.cfg.temp_pause_c, self.cfg.temp_resume_c)
        self.jobs_done = 0
        self.paused_reasons: list[str] = []

    def wait_for_resources(self) -> tuple[bool, str]:
        """Waits up to resource_wait_seconds; returns (ok, reason). Never frees memory or touches swap: it just waits."""
        deadline = time.monotonic() + self.cfg.resource_wait_seconds
        while True:
            ok, why = self.guard.check()
            if ok:
                return True, why
            if why not in self.paused_reasons[-1:]:
                self.paused_reasons.append(why)
            if time.monotonic() >= deadline:
                return False, why
            time.sleep(min(1.0, self.cfg.poll_seconds * 5))

    def run_once(self) -> Optional[Job]:
        ok, why = self.wait_for_resources()
        if not ok:
            return Job(id="-", kind="-", state="deferred", error=why, recoverable=True, created=_now())   # nothing claimed; queue untouched
        job = self.q.claim(os.getpid())
        if job is None:
            return None
        return self._execute(job)

    def _execute(self, job: Job) -> Job:
        work = self.q.work_dir / job.id
        shutil.rmtree(work, ignore_errors=True)
        work.mkdir(parents=True)
        jf, rf = work / "job.json", work / "result.json"
        jf.write_text(json.dumps(job.to_dict(), default=str))
        timeout = self.cfg.complex_task_timeout_seconds if job.complex else self.cfg.task_timeout_seconds
        if job.timeout_s:
            timeout = min(timeout, job.timeout_s)
        t0 = time.monotonic()
        peak = 0.0
        proc = subprocess.Popen([self.python, "-m", "ai_cad.worker.runjob", str(jf), str(rf), str(work)], stdout=subprocess.DEVNULL, stderr=subprocess.PIPE,
                                start_new_session=True)
        job.pid = proc.pid
        self.q.update(job)
        state, err = None, None
        while proc.poll() is None:
            rss = proc_rss_mib(proc.pid) or 0.0
            peak = max(peak, rss)
            if rss > self.cfg.max_memory_mib:
                state, err = "memory_exceeded", f"job RSS {rss:.0f} MiB exceeded limit {self.cfg.max_memory_mib} MiB"
                break
            if time.monotonic() - t0 > timeout:
                state, err = "timeout", f"job exceeded {timeout} s"
                break
            time.sleep(self.cfg.poll_seconds)
        if state:
            _kill_group(proc)
        stderr = b""
        try:
            stderr = proc.communicate(timeout=10)[1] or b""
        except Exception:  # noqa: BLE001
            _kill_group(proc)
        job.duration_s = round(time.monotonic() - t0, 3)
        job.rss_peak_mib = round(peak, 1)
        job.finished = _now()
        job.recoverable = state in ("timeout", "memory_exceeded")
        if state:
            job.state, job.error = state, err
        elif rf.exists():
            try:
                r = json.loads(rf.read_text())
                job.state = "done" if r.get("ok") else "failed"
                job.result = r.get("result")
                job.error = None if r.get("ok") else r.get("error")
                if not r.get("ok"):
                    job.result = {"exit_code": r.get("exit_code")}
            except ValueError:
                job.state, job.error = "failed", "unreadable result file"
        else:
            job.state = "failed"
            job.error = f"job process exited with code {proc.returncode} without a result" + (f": {stderr.decode(errors='replace')[-300:]}" if stderr else "")
        job.pid = None
        self.q.update(job)
        if not self.keep:
            shutil.rmtree(work, ignore_errors=True)
        self.jobs_done += 1
        return job

    def run_until_empty(self, max_jobs: Optional[int] = None) -> list[Job]:
        """Runs queued jobs with `concurrency` workers. Stops early (clean 'recycle') after recycle_after_jobs or when resources defer a job."""
        self.q.recover(self.cfg.max_attempts)
        limit = min(max_jobs or 10 ** 9, self.cfg.recycle_after_jobs)
        out: list[Job] = []

        def loop() -> None:
            while len(out) < limit:
                j = self.run_once()
                if j is None or j.state == "deferred":
                    if j is not None:
                        out.append(j)
                    return
                out.append(j)

        if self.cfg.concurrency == 1:
            loop()
        else:
            with ThreadPoolExecutor(self.cfg.concurrency) as ex:
                for f in [ex.submit(loop) for _ in range(self.cfg.concurrency)]:
                    f.result()
        return out

    @property
    def needs_recycle(self) -> bool:
        return self.jobs_done >= self.cfg.recycle_after_jobs


def _kill_group(proc: subprocess.Popen) -> None:
    try:
        os.killpg(proc.pid, 15)
        try:
            proc.wait(timeout=3)
        except subprocess.TimeoutExpired:
            os.killpg(proc.pid, 9)
            proc.wait(timeout=5)
    except (ProcessLookupError, PermissionError):
        pass
