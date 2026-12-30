"""Run the finite checks locally with assertions enabled."""
from pathlib import Path
import subprocess, sys, os
if not __debug__:
    raise RuntimeError('Enable assertions')
base = Path(__file__).resolve().parent
env = {**os.environ, 'OPENBLAS_NUM_THREADS':'1', 'MKL_NUM_THREADS':'1', 'OMP_NUM_THREADS':'1','PYTHONOPTIMIZE':''}
for name in ['elliptic','nonlinear','gauge','local','short','wilson','spatial','compress','pins']:
    print('--- '+name+'.py ---',flush=True)
    subprocess.run([sys.executable,'-B',name+'.py'],cwd=base,env=env,check=True)
print('All finite checks passed.')
