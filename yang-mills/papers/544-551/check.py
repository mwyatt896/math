"""Run deterministic diagnostics with assertions enabled."""
import os,sys,subprocess
assert sys.flags.optimize==0
os.environ['OPENBLAS_NUM_THREADS']='1'
for test in ('finitecheck','tests','flat','lagtest','residue','frame','scaling'):
    subprocess.run([sys.executable,'-B',test+'.py'],check=True)
