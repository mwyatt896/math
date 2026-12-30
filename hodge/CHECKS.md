# Reproducing the Hodge calculations

[Research overview](README.md) · **Work in progress**

The four suites passed locally with Python 3.12.16, NumPy 2.3.5 and SymPy 1.14.0 on Linux. The cover calculation also uses a C++17 compiler. From the repository root, in a POSIX shell, run

```sh
cd hodge
python3 -m venv .venv
. .venv/bin/activate
python3 -m pip install -r requirements.txt
python3 check.py
```

To run one suite, use a command from the table below. Leave Python assertions enabled. The driver copies the notes and code to a temporary directory because some scripts regenerate tables. It exits on a failed command, assertion or output comparison. The period suite runs up to four programs concurrently and can take several minutes before it prints results.

| Command | What the suite checks |
| --- | --- |
| `python3 check.py periods` | Compares the output of [19 programs](sextics/Run.py) with the recorded text, then runs a [second compact trace computation](sextics/compact/Compact511.py) and compares [its output](sextics/compact/Compact511.txt). Expected absolute pairings are $27/14$ and $27/10$. |
| `python3 check.py geometry` | Runs degree and jet calculations, local polynomial identities, matrix tests, lattice arithmetic and marking checks. The [determinant script](sextics/Hodge50/G/determinant50.py) also compares generated Lean source with the stored file. |
| `python3 check.py profiles` | Checks the [census](dwork/Hodge66/E.py), regenerates the [degree-12](dwork/Hodge68/Coverage.csv) and [degree-18](dwork/Hodge69/Coverage.csv) tables using the included inputs, and compares all rows. Also runs tests for the reductions, the two degree families and [six planes](dwork/Hodge70/D.py) over $\mathbf F_{101}$ in a supplied restriction basis. |
| `python3 check.py covers` | Regenerates the [companion inputs](dwork/Hodge70/E.py), builds the [orbit search](dwork/Hodge70/E.cpp) and compares [12 output rows](dwork/Hodge70/orbits.txt). The second row records rank five and minimum orbit size 80. Set `CXX` to a compiler executable if `c++` is unavailable. |

The two coverage tables contain 40 and 45 profiles. Their dimension columns sum to 2,941,369,200 and 41,627,933,723,376,000 respectively. These totals count ordered characters. A single construction can account for many characters.

## What a passing run establishes

The [driver](check.py) tests selected computations against assertions and recorded outputs. A matching output shows reproducibility under those inputs. A reader still needs to check that the mathematical argument identifies the computed quantities with the claimed geometric objects. For example, see the [compact comparison](sextics/compact/Compact511.md), the [marked-scheme argument](reconstruction/Reverse.md) and the [monodromy assumptions](dwork/Hodge70/E.md).

This folder collects selected working notes and supporting files. The H-numbers are notebook identifiers. Older notes sometimes cite earlier drafts or computations outside this selection. “Independent” in a note can mean a separate calculation within the same project. The work has yet to receive external verification.

The included Lean files cover selected identities or conditional steps. They are outside the repository’s main Lean project and were not compiled for this snapshot. No suite verifies the full geometric arguments, establishes novelty or resolves the general conjecture.
