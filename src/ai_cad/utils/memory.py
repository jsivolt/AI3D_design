"""Memory housekeeping for long-running workers."""
from __future__ import annotations

import ctypes
import gc


def release_memory() -> bool:
    """Run the garbage collector and ask glibc to return free heap pages to the OS.

    OCC allocations are retained by the glibc heap between jobs, so a long-lived worker's RSS keeps growing without this call
    (measured in reports/phase_b9). Returns False where malloc_trim is unavailable (non-glibc platforms).
    """
    gc.collect()
    try:
        return bool(ctypes.CDLL("libc.so.6").malloc_trim(0))
    except (OSError, AttributeError):
        return False
