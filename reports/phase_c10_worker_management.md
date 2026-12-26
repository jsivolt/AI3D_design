# Phase C10 – Worker, resource management & project locking

`ai_cad.worker` and `projects/lock.py` (`docs/worker_management.md`, `configs/worker.yaml`).

Initial settings (as specified): concurrency 1 (1–2 allowed), max_memory 2048 MiB, min available 2048 MiB, task timeout 120 s, complex 300 s, recycle after 100 jobs; my additions: temperature pause 85 °C / resume 75 °C, max_attempts 2. These are initial values; measured behaviour is in C11.

* File-based queue with flock claim; each job runs in its own subprocess (`runjob`) with timeout and an RSS limit enforced by terminating that job process; failures (crash, timeout, memory excess, unreadable result) are isolated; workdirs are removed; orphaned running jobs are re-queued (`interrupted` after max attempts); recycle after N jobs; a resource shortage returns a recoverable `deferred` job without claiming anything.
* Temperature: read-only `/sys/class/thermal` (x86_pkg_temp); pause above 85 °C, resume below 75 °C (hysteresis tested). Nothing else is touched: no fan/BIOS/swap/service/other-process control.
* Project lock: `flock` on `<project>/.lock`, re-entrant, timeout → `ProjectLockTimeout`; revision creation and `record_slice` use it; history is written through a pid-unique temp file + atomic rename; project creation is an atomic `mkdir`.

Tests (`tests/test_c10_worker.py`, 14): spec defaults; success and cleanup; crash/timeout/bad input isolated while the worker continues; memory-limit enforcement; low-memory deferral; temperature hysteresis; orphan recovery; cancel rules; recycle; probes; real template job; lock re-entrancy/timeout; lock blocks another process and is released when the holder dies; **4 processes concurrently creating revisions → unique numbers, intact `history.json`, all revisions verify**.

Known limit: RSS monitoring covers the job process only, not the Bambu Studio child. Swap and other services were only observed.
