"""Cross-process advisory write lock for a design project (fcntl.flock on <project>/.lock).

Re-entrant inside one thread; other threads/processes block until `timeout_s`, then ProjectLockTimeout (a ProjectError) is raised.
flock is released by the kernel if the holder dies, so a crashed worker cannot leave a stale lock.
"""
from __future__ import annotations

import fcntl
import json
import os
import threading
import time
from contextlib import contextmanager
from pathlib import Path
from typing import Iterator

from ..errors import ProjectError


class ProjectLockTimeout(ProjectError):
    pass


_local = threading.local()
_thread_locks: dict[str, threading.Lock] = {}
_guard = threading.Lock()


@contextmanager
def project_lock(root: Path, timeout_s: float = 600.0, poll_s: float = 0.05) -> Iterator[None]:
    key = str(Path(root).resolve())
    held = getattr(_local, "held", None)
    if held is None:
        held = _local.held = {}
    if key in held:
        held[key] += 1
        try:
            yield
        finally:
            held[key] -= 1
            if held[key] == 0:
                del held[key]
        return
    with _guard:
        tl = _thread_locks.setdefault(key, threading.Lock())
    deadline = time.monotonic() + timeout_s
    if not tl.acquire(timeout=max(0.0, timeout_s)):
        raise ProjectLockTimeout(f"timed out after {timeout_s:.0f}s waiting for project lock {key}")
    fd = None
    try:
        Path(root).mkdir(parents=True, exist_ok=True)
        fd = os.open(Path(root) / ".lock", os.O_RDWR | os.O_CREAT, 0o644)
        while True:
            try:
                fcntl.flock(fd, fcntl.LOCK_EX | fcntl.LOCK_NB)
                break
            except BlockingIOError:
                if time.monotonic() >= deadline:
                    raise ProjectLockTimeout(f"timed out after {timeout_s:.0f}s waiting for project lock {key}") from None
                time.sleep(poll_s)
        os.ftruncate(fd, 0)
        os.write(fd, json.dumps({"pid": os.getpid(), "since": time.time()}).encode())
        held[key] = 1
        try:
            yield
        finally:
            held.pop(key, None)
            fcntl.flock(fd, fcntl.LOCK_UN)
    finally:
        if fd is not None:
            os.close(fd)
        tl.release()
