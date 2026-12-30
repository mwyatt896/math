from pathlib import Path
import subprocess,sys
if not __debug__:
    raise RuntimeError("Please enable assertions.")
for f in ("filter", "pressurecheck", "moments", "scalecheck", "cut", "helix"):
    print("---", f, "---",flush=True)
    subprocess.run([sys.executable, "-B", str(Path(__file__).parent/(f+".py"))],check=True)
