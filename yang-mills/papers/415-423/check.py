"""Run all comparisons under the same interpreter. Enable assertions."""
import os,subprocess,sys
from pathlib import Path
base=Path(__file__).resolve().parent
if not __debug__: raise RuntimeError("Keep assertions enabled")
env={**os.environ, "PYTHONOPTIMIZE":"","OPENBLAS_NUM_THREADS":"1","MKL_NUM_THREADS":"1","OMP_NUM_THREADS":"1"}
for name in ["sign","shell", "chess", "tail", "cylinder", "local", "gauge", "sphere"]:
    print(f"--- {name}.py ---",flush=True)
    subprocess.run([sys.executable,"-B",name+".py"],check=True,cwd=base,env=env)
print("All eight suites passed.")
