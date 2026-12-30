"""Run all four offline checks, keeping each random stream independent."""
import subprocess
import sys
from pathlib import Path
if not __debug__:
    raise RuntimeError("Please enable assertions")
base=Path(__file__).resolve().parent
for name in ('reflection.py','score_test.py','chain.py','fourier.py'):
    print(name, flush=True)
    subprocess.run([sys.executable, '-B',str(base/name)],cwd=base,check=True)
print("All four finite checks passed. The analytic claims need independent review.")
