"""Run portable tests by default. Use --full for the complete calculations."""
import argparse
import os
from pathlib import Path
import subprocess
import sys

if not __debug__:
    raise SystemExit("Run without -O so assertions remain active.")
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("--full", action="store_true")
args = parser.parse_args()
portable = ['alternating.py', 'lines.py', 'nodes.py']
additional = []
for name in portable + (additional if args.full else []):
    subprocess.run([sys.executable, "-B", name], cwd=Path(__file__).resolve().parent,
                   env={**os.environ, "OPENBLAS_NUM_THREADS": "1"},
                   stdout=None if args.full else subprocess.PIPE, check=True)
    print("PASS", name, flush=True)
