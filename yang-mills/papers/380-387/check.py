"""Run all checks in a fixed order with one BLAS thread."""
import os
from pathlib import Path
import subprocess
import sys

if not __debug__:
    raise RuntimeError("Enable assertions")
directory = Path(__file__).resolve().parent
env = dict(os.environ, OPENBLAS_NUM_THREADS="1", OMP_NUM_THREADS="1", MKL_NUM_THREADS="1")
for filename in ("schur_check.py", "thermal_check.py", "spatial.py", "nonlinear.py", "controls.py", "previous.py"):
    print("==", filename, "==", flush=True)
    subprocess.run([sys.executable, "-B", filename], cwd=directory, env=env, check=True)
print("All finite checks passed.")
