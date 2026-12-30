from pathlib import Path
import subprocess, sys
for f in ('parity','rank','conecheck','mixedcheck','atomic','bridge'):
    print('---', f, '---',flush=True)
    subprocess.run([sys.executable, '-B', str(Path(__file__).parent / (f+'.py'))], check=True)
