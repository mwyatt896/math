"""Run the finite checks bundled with Wilson note X. No downloads."""
from pathlib import Path
import os
import subprocess
import sys
if not __debug__:
    raise RuntimeError("Enable assertions.")
root=Path(__file__).resolve().parent
env=dict(os.environ,OPENBLAS_NUM_THREADS='1',MKL_NUM_THREADS='1',OMP_NUM_THREADS='1',PYTHONOPTIMIZE='')
for name in ['preflight','perimeter','fisher','strands','amplitude','messages','pin','shells','rate']:
    print('--- '+name+'.py ---',flush=True)
    subprocess.run([sys.executable,'-B',name+'.py'],cwd=root,check=True,env=env)
print('All nine suites passed.')

