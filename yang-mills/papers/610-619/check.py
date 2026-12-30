from pathlib import Path
import sys,subprocess
if not __debug__:
    raise RuntimeError("Enable assertions")
for check in ("test_filter","test_geometry","pairs","radial"):
    print("---",check,"---",flush=True)
    subprocess.run([sys.executable,"-B",str(Path(__file__).with_name(check+".py"))],check=True)
