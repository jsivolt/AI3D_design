"""Phase C10: job queue, resource guard, failure isolation and cross-process project locking."""
import json
import subprocess
import sys
import time
from pathlib import Path

import pytest

from ai_cad.errors import ConfigError
from ai_cad.projects.lock import ProjectLockTimeout, project_lock
from ai_cad.projects.store import ProjectStore
from ai_cad.worker import JobQueue, ResourceGuard, Worker, WorkerConfig, snapshot
from ai_cad.worker.resources import mem_available_mib, read_cpu_temp_c

FAST = dict(poll_seconds=0.05, resource_wait_seconds=0.3, min_available_memory_mib=64)


def _worker(tmp_path, **kw):
    cfg = WorkerConfig(**{**FAST, **kw})
    return JobQueue(tmp_path / "q"), cfg


def test_default_config_matches_spec_and_validates():
    c = WorkerConfig().validate()
    assert (c.concurrency, c.max_memory_mib, c.min_available_memory_mib, c.task_timeout_seconds, c.complex_task_timeout_seconds, c.recycle_after_jobs) == (1, 2048, 2048, 120, 300, 100)
    for bad in ({"concurrency": 0}, {"concurrency": 64}, {"task_timeout_seconds": 0}, {"complex_task_timeout_seconds": 10}, {"temp_resume_c": 99}, {"bogus": 1}):
        with pytest.raises(ConfigError):
            WorkerConfig.from_dict({"worker": bad})


def test_job_success_and_workdir_cleanup(tmp_path):
    q, cfg = _worker(tmp_path)
    q.submit("selftest.tempfile")
    done = Worker(q, cfg).run_until_empty()
    assert [j.state for j in done] == ["done"] and done[0].duration_s > 0 and done[0].rss_peak_mib is not None
    assert list((q.work_dir).iterdir()) == []          # temp dir removed


def test_crash_timeout_and_bad_input_are_isolated_and_worker_continues(tmp_path):
    q, cfg = _worker(tmp_path, task_timeout_seconds=60, complex_task_timeout_seconds=60)
    q.submit("selftest.crash")
    q.submit("selftest.sleep", {"seconds": 30}, timeout_s=1)
    q.submit("generate", {"config": str(tmp_path / "missing.yaml")})
    ok = q.submit("selftest.sleep", {"seconds": 0.1})
    t0 = time.monotonic()
    Worker(q, cfg).run_until_empty()
    st = [j.state for j in q.list()]
    assert st == ["failed", "timeout", "failed", "done"], st
    assert q.get(ok.id).state == "done" and time.monotonic() - t0 < 15
    crashed, timed, bad = q.list()[:3]
    assert "without a result" in crashed.error and timed.recoverable and "missing" in bad.error or "ConfigError" in bad.error
    assert q.stats()["done"] == 1 and list(q.work_dir.iterdir()) == []


def test_memory_limit_kills_job(tmp_path):
    q, cfg = _worker(tmp_path, max_memory_mib=150)
    q.submit("selftest.alloc", {"mib": 600, "hold_seconds": 10})
    t0 = time.monotonic()
    (j,) = Worker(q, cfg).run_until_empty()
    assert j.state == "memory_exceeded" and j.recoverable and j.rss_peak_mib > 150 and time.monotonic() - t0 < 8


def test_low_memory_defers_without_claiming(tmp_path):
    q, cfg = _worker(tmp_path, min_available_memory_mib=10 ** 9)
    job = q.submit("selftest.sleep", {"seconds": 0})
    (d,) = Worker(q, cfg).run_until_empty()
    assert d.state == "deferred" and d.recoverable and "MemAvailable" in d.error
    assert q.get(job.id).state == "queued"


def test_temperature_pause_with_hysteresis(monkeypatch):
    import ai_cad.worker.resources as r
    g = ResourceGuard(0, 85.0, 75.0)
    temps = iter([70.0, 86.0, 80.0, 74.0])
    monkeypatch.setattr(r, "read_cpu_temp_c", lambda: next(temps))
    assert g.check()[0] is True
    assert g.check()[0] is False
    ok, why = g.check()
    assert ok is False and "cooling" in why
    assert g.check()[0] is True
    monkeypatch.setattr(r, "read_cpu_temp_c", lambda: None)
    assert ResourceGuard(0, 85.0, 75.0).check()[0] is True       # unreadable sensor never blocks


def test_recover_requeues_orphaned_running_jobs(tmp_path):
    q, cfg = _worker(tmp_path)
    j = q.submit("selftest.sleep", {"seconds": 0})
    c = q.claim(worker_pid=2 ** 22 + 12345)        # a pid that does not exist
    assert c.state == "running"
    assert q.recover(2) == [j.id] and q.get(j.id).state == "queued"
    q.claim(worker_pid=2 ** 22 + 12345)
    assert q.recover(2) == [j.id] and q.get(j.id).state == "interrupted"      # second attempt exhausted


def test_cancel_only_queued_and_unknown_kind(tmp_path):
    q, _ = _worker(tmp_path)
    j = q.submit("selftest.sleep")
    assert q.cancel(j.id).state == "cancelled"
    with pytest.raises(ConfigError):
        q.cancel(j.id)
    with pytest.raises(ConfigError):
        q.submit("rm -rf /")


def test_recycle_limit_stops_loop(tmp_path):
    q, cfg = _worker(tmp_path, recycle_after_jobs=2)
    for _ in range(3):
        q.submit("selftest.tempfile")
    w = Worker(q, cfg)
    assert len(w.run_until_empty()) == 2 and w.needs_recycle and q.stats()["queued"] == 1


def test_probes_are_readable():
    s = snapshot()
    assert s.rss_mib and s.threads and s.fds and mem_available_mib() > 0
    t = read_cpu_temp_c()
    assert t is None or 0 < t < 130


def test_generate_job_runs_real_template(tmp_path):
    q, cfg = _worker(tmp_path)
    q.submit("generate", {"config": str(Path(__file__).parent.parent / "configs" / "spacer.yaml"), "validate": False}, complex=True)
    (j,) = Worker(q, WorkerConfig(**{**FAST, "task_timeout_seconds": 100, "complex_task_timeout_seconds": 100})).run_until_empty()
    assert j.state == "done", j.error
    assert any(f.endswith(".step") for f in j.result["files"])


# --------------------------------------------------------------------------------------------- project locking
def test_lock_is_reentrant_and_times_out_across_threads(tmp_path):
    import threading
    with project_lock(tmp_path):
        with project_lock(tmp_path):
            pass
        err = []
        def other():
            try:
                with project_lock(tmp_path, timeout_s=0.3):
                    pass
            except ProjectLockTimeout as e:
                err.append(e)
        t = threading.Thread(target=other)
        t.start(); t.join()
        assert err
    with project_lock(tmp_path, timeout_s=0.3):    # released afterwards
        pass


def test_lock_blocks_other_process_and_is_released_when_holder_dies(tmp_path):
    code = ("import sys,time;from ai_cad.projects.lock import project_lock\n"
            "with project_lock(sys.argv[1]):\n print('held',flush=True); time.sleep(60)\n")
    import os
    p = subprocess.Popen([sys.executable, "-c", code, str(tmp_path)], stdout=subprocess.PIPE, text=True)
    assert p.stdout.readline().strip() == "held"
    with pytest.raises(ProjectLockTimeout):
        with project_lock(tmp_path, timeout_s=0.4):
            pass
    p.kill(); p.wait()
    with project_lock(tmp_path, timeout_s=2):      # kernel dropped the dead holder's flock
        pass


def test_concurrent_revisions_get_unique_numbers_and_history_is_intact(tmp_path):
    store = ProjectStore(tmp_path / "projects")
    cfg = Path(__file__).parent.parent / "configs" / "spacer.yaml"
    store.create("cc", config=cfg, previews=False)
    code = ("import sys;from ai_cad.projects.store import ProjectStore\n"
            "p=ProjectStore(sys.argv[1]).open('cc');print(p.revise({'height':float(sys.argv[2])},note='c'+sys.argv[2],previews=False))\n")
    procs = [subprocess.Popen([sys.executable, "-c", code, str(tmp_path / "projects"), str(10 + i)], stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True) for i in range(4)]
    outs = [(p.communicate(timeout=240), p.returncode) for p in procs]
    assert all(rc == 0 for _, rc in outs), outs
    revs = sorted(o[0].strip() for (o, _), _ in [(x, 0) for x in outs])
    assert len(set(revs)) == 4
    pr = store.open("cc")
    hist = pr.history()
    assert [h["rev"] for h in hist] == sorted(h["rev"] for h in hist) and len({h["rev"] for h in hist}) == 5
    assert pr.revisions() == [f"rev_{i:03d}" for i in range(1, 6)]
    assert all(pr.verify(r)["ok"] for r in pr.revisions())
    assert not list((tmp_path / "projects" / "cc" / "revisions").glob(".tmp_*"))
    json.loads((tmp_path / "projects" / "cc" / "history.json").read_text())
