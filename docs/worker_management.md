# Worker, resource management and project locking

`configs/worker.yaml` (initial values, tune from measurements):
```yaml
worker: {concurrency: 1, max_memory_mib: 2048, min_available_memory_mib: 2048, task_timeout_seconds: 120,
         complex_task_timeout_seconds: 300, recycle_after_jobs: 100, temp_pause_c: 85, temp_resume_c: 75}
```

* `ai_cad.worker.queue.JobQueue` – file-based queue (flock-protected claim). `Worker` runs every job in its own subprocess, with a timeout and RSS limit, removes the job work directory, isolates failures, re-queues orphaned jobs after a crash (`recover`; `interrupted` after `max_attempts`), and recycles after `recycle_after_jobs`.
* `ResourceGuard`: defers jobs (recoverable `deferred`, nothing claimed) when MemAvailable is too low or the CPU is above `temp_pause_c` until it falls below `temp_resume_c` (temperature read only from `/sys`).
* Job kinds: `generate`, `validate`, `pipeline` (+ `selftest.*`).
* **Project locking** (`projects/lock.py`): `fcntl.flock` on `<project>/.lock`, re-entrant per thread, timeout → `ProjectLockTimeout`. Revision creation and slice recording take it, so concurrent processes get unique revision numbers and an intact `history.json`.

The worker never touches swap, other processes, fans, BIOS or services. Job RSS monitoring covers the job process, not slicer child processes.

CLI: `python -m ai_cad queue submit|run|list|stats|cancel`.
