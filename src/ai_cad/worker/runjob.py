"""Job subprocess entry: python -m ai_cad.worker.runjob <job.json> <result.json> <workdir>"""
from __future__ import annotations

import json
import sys
import traceback
from pathlib import Path


def main(argv: list[str]) -> int:
    job_file, result_file, work = Path(argv[0]), Path(argv[1]), Path(argv[2])
    try:
        job = json.loads(job_file.read_text())
        from . import jobs
        res = jobs.run(job["kind"], job.get("params", {}), work)
        out = {"ok": True, "result": res}
        code = 0
    except BaseException as e:  # noqa: BLE001 - the parent needs a structured error for every failure
        out = {"ok": False, "error": f"{type(e).__name__}: {e}", "exit_code": getattr(e, "exit_code", 1), "trace": traceback.format_exc(limit=6)}
        code = 1
    tmp = result_file.with_suffix(".tmp")
    tmp.write_text(json.dumps(out, default=str))
    tmp.replace(result_file)
    return code


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
