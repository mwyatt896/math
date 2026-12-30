"""Run the H501–510 exact checks with Python 3.11+, SymPy and NumPy."""
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import sys,subprocess,os
assert __debug__
here=Path(__file__).resolve().parent
logs=here/'reference'
if '--record' in sys.argv: logs.mkdir(exist_ok=True)

def run(f):
    q=subprocess.run([sys.executable,'-B',f.name],cwd=f.parent,env=dict(os.environ,PYTHONHASHSEED='0',OPENBLAS_NUM_THREADS='1'),stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
    print(f.name,"PASS" if not q.returncode else "FAILED",flush=True)
    if q.returncode:
        print(q.stdout.decode()[-1400:],flush=True)
    elif '--record' in sys.argv:
        (logs/(f.stem+'.txt')).write_bytes(q.stdout)
    elif '--compare' in sys.argv:
        assert q.stdout==(logs/(f.stem+'.txt')).read_bytes(), f.name
    return q.returncode

if __name__=='__main__':
    jobs=[here/'r491'/'Verify491.py']+sorted((here/'r501').glob('*.py'))
    with ThreadPoolExecutor(4) as pool:
        codes=list(pool.map(run,jobs))
    assert codes and not any(codes)
    print(len(codes),'programs passed.')
