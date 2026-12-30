"""Run selected finite computations and inspect two stored Lean transcripts."""
from pathlib import Path
import argparse
import os
import shutil
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parent
SUITES = {
    "spectra": [(f"papers/{vol}", "check.py") for vol in
                ("463-476", "552-564", "565-577", "578-595")],
    "pinned": [("checks/coupling", "Wilson-Pinned-Check.py")],
    "spin": [("formal/1536", "Check.py"), ("formal/1572", "Check.py"),
             ("formal/1572", "Scales.py"), ("formal/1584", "Check.py"),
             ("formal/1584", "Larger.py")],
    "reports": [(f"formal/{n}", f"Replay{n}.py", "--check-only")
                for n in (1236, 1242)],
}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--suite", choices=SUITES, help="default runs all four suites")
    args = parser.parse_args()
    if not __debug__:
        parser.error("Run with assertions enabled.")
    env = dict(os.environ, PYTHONOPTIMIZE="", OPENBLAS_NUM_THREADS="1",
               OMP_NUM_THREADS="1", MKL_NUM_THREADS="1", PYTHONDONTWRITEBYTECODE="1")
    selected = [args.suite] if args.suite else list(SUITES)
    count = 0
    with tempfile.TemporaryDirectory() as tmp:
        for suite in selected:
            for directory, script, *flags in SUITES[suite]:
                dest = Path(tmp) / directory
                if not dest.exists():
                    shutil.copytree(ROOT / directory, dest)
                print(f"\n[{suite}] {directory}/{script}", flush=True)
                subprocess.run([sys.executable, "-B", script, *flags], check=True,
                               cwd=dest, env=env)
                count += 1
    print(f"\n{count} selected runs passed. No fresh Lean build or analytic proof review.")


if __name__ == "__main__":
    main()
