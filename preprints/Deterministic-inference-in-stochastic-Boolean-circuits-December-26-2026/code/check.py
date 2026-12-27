"""Reproduce the finite checks for preprint 033, with optional Z3 arithmetic."""
import argparse
from fractions import Fraction as Q
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parent


def check_margins():
    assert Q(24, 25)**50 < Q(1, 7) < Q(8, 25)
    assert 7**5 > 120
    for h in range(2, 129):
        b = Q(8, 25)**h
        p = Q(3, 5) + b/1000
        a = 1 - p
        q = a/p
        assert h*b <= 1
        assert q >= Q(2, 3) - b/360
        assert (2*a*a)**h / (48*a) >= b/20
        assert 4*a*p <= Q(24, 25)
        tail = Q(1, 7)**(h+5)
        assert tail < b/120
        done = q + (1-q)*b/20 - tail
        assert done > Q(2, 3) + b/180
        assert done*b/1000 + (1-done)/2 < Q(1, 6)
    print("Endpoint and weighted error bounds passed for h = 2..128.", flush=True)


def main():
    if not __debug__:
        raise SystemExit("Use Python with assertions enabled.")
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--full", action="store_true", help="also run Z3")
    args = parser.parse_args()
    check_margins()
    for name in ("explore", "restoration", "uniform", "quadratic", "compose"):
        print(f"=== {name} ===", flush=True)
        subprocess.run([sys.executable, "-E", "-s", "-B", name + ".py"],
                       cwd=ROOT, check=True)
    if args.full:
        print("=== algebra ===", flush=True)
        cmd = [sys.executable, "-E", "-s", "-B", "algebra.py"]
        result = subprocess.check_output(cmd + ["--emit"], text=True, cwd=ROOT)
        assert result == (ROOT / "inequalities.smt2").read_text(encoding="utf-8")
        subprocess.run(cmd, cwd=ROOT, check=True)


if __name__ == "__main__":
    main()
