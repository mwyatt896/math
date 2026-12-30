"""Replay the selected checks without modifying tracked files."""
import argparse
import csv
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parent


def run(folder, *command, data=None):
    result = subprocess.run(command, cwd=folder, text=True, input=data,
                            stdout=subprocess.PIPE, check=True,
                            env=dict(os.environ, PYTHONHASHSEED="0", OPENBLAS_NUM_THREADS="1"))
    return result.stdout


def python(folder, filename, *args):
    print(f"Checking {folder.name}/{filename}", flush=True)
    return run(folder, sys.executable, "-B", filename, *args)


def expect(ok, detail):
    if not ok:
        raise RuntimeError(detail)


def periods(base):
    path = base / "sextics"
    print(python(path, "Run.py", "--compare"), end="")
    path = path / "compact"
    out = python(path, "Compact511.py")
    expect(out == (path / "Compact511.txt").read_text(), "Compact trace mismatch")
    print(out, end="")


def geometry(base):
    for name in (
        "reconstruction/reverse46.py", "reconstruction/jets.py",
        "sextics/Hodge44/Core/Factorizations.py", "sextics/Hodge44/Core/Matrix44.py",
        "sextics/Hodge44/H44a/check.py", "sextics/Hodge44/H44e/independent.py",
        "sextics/Hodge44/H44e/probes.py", "sextics/Hodge44/H44e/translates.py",
        "sextics/Hodge45/Core/calibration.py", "sextics/Hodge45/B1/lattice45.py",
        "sextics/Hodge45/B1/marked45.py", "sextics/Hodge50/A/Toric50.py",
        "sextics/Hodge50/B/Signed50.py", "sextics/Hodge50/E/Audit50.py",
        "sextics/Hodge50/G/marking50.py", "sextics/Hodge50/G/determinant50.py",
    ):
        file = base / name
        python(file.parent, file.name)
    print("Reconstruction and special-fibre calculations passed.")


def tables(folder, filename):
    with (folder / filename).open(newline="") as f:
        return list(csv.reader(f))


def profiles(base):
    census = python(base / "dwork" / "Hodge66", "E.py").splitlines()
    for n, scripts, size, dimension in [
        (68, "A Brank Last Verify Cbinary D", 40, 2941369200),
        (69, "A B Btest Joint Finish Second D E", 45, 41627933723376000),
    ]:
        degree = 12 if n == 68 else 18
        prefix = f"d {degree} all balanced {size} {dimension} "
        expect(any(row.startswith(prefix) for row in census), f"Unexpected degree {degree} census")
        folder = base / "dwork" / f"Hodge{n}"
        for stem in scripts.split():
            python(folder, stem + ".py")
        actual = tables(folder, "Coverage.csv")
        reference = tables(ROOT / "dwork" / folder.name, "Coverage.csv")
        expect(actual == reference, f"Hodge {n} coverage changed")
        column = actual[0].index("Dimension")
        expect(len(actual) == size + 1 and sum(int(row[column]) for row in actual[1:]) == dimension,
               f"Hodge {n} dimension or profile count changed")
        print(f"{size} profiles, {dimension:,} ordered characters")
    folder = base / "dwork" / "Hodge70"
    for stem in ("A", "B", "Cpower", "Ccheck", "D", "Prime"):
        python(folder, stem + ".py")
    print("Profile, reduction and six-plane calculations passed.")


def covers(base):
    folder = base / "dwork" / "Hodge70"
    exe = base / "orbits"
    run(folder, os.environ.get("CXX", "c++"), "-std=c++17", "-O3", "E.cpp", "-o", str(exe))
    data = python(folder, "E.py")
    expect(data == (folder / "E.txt").read_text(), "Changed companion inputs")
    out = run(folder, str(exe), data=data)
    expect(out == (folder / "orbits.txt").read_text(), "Changed minimum orbit sizes")
    print(out, end="")


if __name__ == "__main__":
    if not __debug__ or os.getenv("PYTHONOPTIMIZE"):
        sys.exit("Run without -O and unset PYTHONOPTIMIZE to keep assertions enabled.")
    checks = (periods, geometry, profiles, covers)
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("suite", choices=["all"] + [x.__name__ for x in checks],
                        nargs="?", default="all")
    args = parser.parse_args()
    with tempfile.TemporaryDirectory() as tmp:
        base = Path(tmp) / "hodge"
        shutil.copytree(ROOT, base, ignore=shutil.ignore_patterns(".venv", "__pycache__", ".git"))
        for check in checks:
            if args.suite in ("all", check.__name__):
                check(base)
    print("Selected computations passed. Geometric comparisons still require review.")
