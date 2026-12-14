# [When Partial SAT Solutions Agree](paper.pdf)

[Family 002](../../CONTENTS.md#family-002) · [14 December 2026](../../history.md#december-14-2026) · Research draft

Delete one clause from a Boolean formula and solve the remainder. Suppose somebody has already done this for **every** clause. Can we combine the answers?

For the formula $(x \lor y \lor z) \land \neg x \land \neg y$, a valid table of deletion witnesses is `000`, `100`, `010` in clause order. All three rows agree that $z=0$. The unique full solution is `001`. Even unanimous agreement can point in the wrong direction.

## Results and limits

The paper builds on [Burjons et al.](https://doi.org/10.1007/s00453-023-01204-1) by imposing distance bounds on the supplied assignments. Their storage counts toward the input size.

| Sections | Statement | Code |
| --- | --- | --- |
| 1–2 | Maximum pairwise distance three permits at most eight dual-Horn calls. Distance four permits a reduction from arbitrary SAT. | [Solver and reduction](code/neighbors.py) |
| 3–4 | For width-three clauses the leading term of the radius threshold about a given center is $\log_2 M$ for $M$ clauses. The bounds differ by $O(\log\log M)$. | [Potential search](code/walk.py) · [Grid reduction](code/grid.py) |
| 5–6 | For the specified sequence of searches, expanding the time budget can produce endless gains if $P\ne NP$. A stronger, uniform speedup principle is equivalent to $P=NP$. | [Conditional descent in Lean](../../lean/PartialSolutions/Descent.lean) |

The speedup principle remains unproved. The [Lean catalogue](../../lean/README.md#partial-solutions) describes which parts of the reductions and the descent argument have been checked.

## Run the examples

From this directory with Python 3.10 or later, run

```sh
python3 code/grid.py
python3 code/neighbors.py
python3 code/walk.py
```

Compare with the [expected results](code/expected.txt). The tests use the standard library. To try the three-clause example, start Python in [code](code/) and run

```python
from neighbors import solve

clauses = [(1, 2, 3), (-1,), (-2,)]
rows = [set(), {1}, {2}]
assert solve(clauses, rows) == {3}
```

A row lists the variables set to true. An empty set is a valid assignment. The exact solver in `neighbors.py` can take exponential time outside the stated range. In `walk.py` a return value of `(None, [])` may simply indicate that the sufficient condition failed.

## Build the paper

The [LaTeX source](build/main.tex) includes the bibliography. From this directory with TeX Live and latexmk, run

```sh
cd build
latexmk -pdf -halt-on-error -interaction=nonstopmode main.tex
cp main.pdf ../paper.pdf
```

## Citation

```bibtex
@misc{mwyatt896:partial-solutions-2026-12-14,
  title = {When Partial {SAT} Solutions Agree},
  year  = {2026},
  note  = {mwyatt896/math, research draft 002, 14 December 2026},
  url   = {https://github.com/mwyatt896/math/tree/main/preprints/When-partial-SAT-solutions-agree-December-14-2026}
}
```
