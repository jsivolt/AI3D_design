"""Read-only host resource probes (/proc, /sys). Nothing here changes system state: no swap control, no fan/BIOS access, no process killing
except the worker's own job subprocesses."""
from __future__ import annotations

import os
import time
from dataclasses import asdict, dataclass
from pathlib import Path
from typing import Optional


def _meminfo() -> dict[str, int]:
    out = {}
    try:
        for line in Path("/proc/meminfo").read_text().splitlines():
            k, v = line.split(":", 1)
            out[k] = int(v.split()[0])
    except OSError:
        pass
    return out


def mem_available_mib() -> Optional[float]:
    v = _meminfo().get("MemAvailable")
    return v / 1024 if v is not None else None


def swap_used_mib() -> Optional[float]:
    m = _meminfo()
    return (m["SwapTotal"] - m["SwapFree"]) / 1024 if "SwapTotal" in m else None


def swap_io() -> dict[str, int]:
    out = {}
    try:
        for line in Path("/proc/vmstat").read_text().splitlines():
            if line.startswith(("pswpin", "pswpout")):
                k, v = line.split()
                out[k] = int(v)
    except OSError:
        pass
    return out


def proc_rss_mib(pid: int = 0) -> Optional[float]:
    try:
        for line in Path(f"/proc/{pid or 'self'}/status").read_text().splitlines():
            if line.startswith("VmRSS:"):
                return int(line.split()[1]) / 1024
    except (OSError, ValueError):
        return None
    return None


def proc_threads(pid: int = 0) -> Optional[int]:
    try:
        for line in Path(f"/proc/{pid or 'self'}/status").read_text().splitlines():
            if line.startswith("Threads:"):
                return int(line.split()[1])
    except (OSError, ValueError):
        return None
    return None


def proc_fds(pid: int = 0) -> Optional[int]:
    try:
        return len(os.listdir(f"/proc/{pid or 'self'}/fd"))
    except OSError:
        return None


def read_cpu_temp_c() -> Optional[float]:
    """Hottest readable CPU-package-like sensor in C, or None. Prefers x86_pkg_temp / coretemp."""
    best = None
    for z in sorted(Path("/sys/class/thermal").glob("thermal_zone*")):
        try:
            typ = (z / "type").read_text().strip()
            t = int((z / "temp").read_text().strip()) / 1000.0
        except (OSError, ValueError):
            continue
        if typ in ("x86_pkg_temp", "cpu-thermal", "TCPU") or typ.startswith("coretemp"):
            best = t if best is None else max(best, t)
    if best is not None:
        return best
    for h in sorted(Path("/sys/class/hwmon").glob("hwmon*")):
        try:
            if (h / "name").read_text().strip() != "coretemp":
                continue
            for f in h.glob("temp*_input"):
                t = int(f.read_text().strip()) / 1000.0
                best = t if best is None else max(best, t)
        except (OSError, ValueError):
            continue
    return best


@dataclass
class ResourceSnapshot:
    t: float
    mem_available_mib: Optional[float]
    swap_used_mib: Optional[float]
    cpu_temp_c: Optional[float]
    rss_mib: Optional[float]
    threads: Optional[int]
    fds: Optional[int]
    pswpin: Optional[int] = None
    pswpout: Optional[int] = None
    load1: Optional[float] = None

    def to_dict(self):
        return asdict(self)


def snapshot(pid: int = 0) -> ResourceSnapshot:
    io = swap_io()
    try:
        load1 = os.getloadavg()[0]
    except OSError:
        load1 = None
    return ResourceSnapshot(time.time(), mem_available_mib(), swap_used_mib(), read_cpu_temp_c(), proc_rss_mib(pid), proc_threads(pid), proc_fds(pid),
                            io.get("pswpin"), io.get("pswpout"), load1)


class ResourceGuard:
    """Decides whether a new job may start. Pausing is hysteretic for temperature (pause above `temp_pause_c`, resume below `temp_resume_c`)."""

    def __init__(self, min_available_mib: float, temp_pause_c: Optional[float], temp_resume_c: float):
        self.min_available_mib, self.temp_pause_c, self.temp_resume_c = min_available_mib, temp_pause_c, temp_resume_c
        self._hot = False

    def check(self) -> tuple[bool, str]:
        avail = mem_available_mib()
        if avail is not None and avail < self.min_available_mib:
            return False, f"MemAvailable {avail:.0f} MiB < required {self.min_available_mib:.0f} MiB"
        if self.temp_pause_c is not None:
            t = read_cpu_temp_c()
            if t is not None:
                if self._hot and t > self.temp_resume_c:
                    return False, f"cooling: CPU {t:.0f} C still above resume threshold {self.temp_resume_c:.0f} C"
                if t >= self.temp_pause_c:
                    self._hot = True
                    return False, f"CPU {t:.0f} C >= pause threshold {self.temp_pause_c:.0f} C"
                self._hot = False
        return True, "ok"
