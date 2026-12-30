"""Run the checks of this volume with assertions enabled."""
from pathlib import Path
import sys, subprocess
if not __debug__:
    raise RuntimeError("Enable assertions.")
for name in ("product","depth","wil","messages","sector","sectorstride","block","label","su","flux","spatial"):
    print("---",name,"---",flush=True)
    subprocess.run([sys.executable,"-B",str(Path(__file__).with_name(name+".py"))],check=True)
