"""Run finite diagnostics for XX from this directory."""
import runpy
from pathlib import Path
if not __debug__:raise RuntimeError("Run with assertions enabled")
for script in ('third','spike','pressure','peak','spectrum','bands'):
    print("\n"+script+".py")
    runpy.run_path(str(Path(__file__).with_name(script+".py")),run_name='__main__')
print('\nFinite checks completed. They do not verify the analytic estimates.')
