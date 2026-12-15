"""Run the finite examples in isolation and compare their recorded outputs."""
from pathlib import Path
from tempfile import TemporaryDirectory
import json
import os
import shutil
import subprocess
import sys

HERE = Path(__file__).resolve().parent
SCRIPTS = ['Off-grid-choice', 'sign_checks', 'sign_graphs', 'sign_bias', 'sign_extras', 'rational_thresholds', 'graph_recovery', 'vanishing']
JSON_CASES = {}

def main():
    if not __debug__ or os.environ.get('PYTHONOPTIMIZE'):
        raise SystemExit("Run with Python assertions enabled.")
    with TemporaryDirectory() as tmp:
        code = Path(tmp) / "code"
        shutil.copytree(HERE, code)
        results = []
        for name in SCRIPTS:
            out = subprocess.run([sys.executable, "-B", name + ".py"], cwd=code,
                env=dict(os.environ, PYTHONHASHSEED="0"), text=True,
                stdout=subprocess.PIPE, check=True).stdout
            if name in JSON_CASES:
                record = JSON_CASES[name]
                if json.loads(out) != json.loads((HERE / record).read_text()):
                    raise ValueError("Mismatch in " + record)
                out = name + ".py matched " + record + "\n"
            results.append(out)
        report = "".join(results).strip() + "\n"
        if report != (HERE / "expected.txt").read_text():
            raise ValueError("Output differs from expected.txt\n" + report)
        print(report, end="")

if __name__ == "__main__":
    main()
