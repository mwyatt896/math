"""Reproduce finite checks from the source archive."""
from pathlib import Path
import subprocess, sys
root=Path(__file__).resolve().parent
for child in ['parity.py','stress.py','scalar.py','verify.py','common.py']:
    print(child, flush=True)
    subprocess.run([sys.executable,'-B',str(root/child)],check=True,cwd=root)
