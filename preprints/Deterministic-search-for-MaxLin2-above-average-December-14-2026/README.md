# [Deterministic Search for MaxLin2 Above Average](paper.pdf)

[Family 001](../../CONTENTS.md#family-001) · [14 December 2026](../../history.md#december-14-2026) · Research draft

A random assignment satisfies half the total weight of a system of nonconstant parity equations on average. Can we deterministically find an assignment beating that average by $k$, whenever one exists?

A good assignment sits in an affine subspace of codimension at most $2k$ on which the **average** already meets the target. The algorithm tries a family of linear maps. One of them preserves the relevant average even though we never identify the subspace. The [four-bit example](spectrum.md) explains why preserving dimension alone can fail.

## What to check

The draft addresses the derandomization questions in [Datta, De and Sanyal, Section 7](https://doi.org/10.4230/LIPIcs.FSTTCS.2026.25). The running times below omit polynomial factors in the input size.

| Result | Evidence in this edition |
| --- | --- |
| Theorem 3. Deterministic search in $16^k$ | [Reference implementation](code/parity.py), written proof and [selected Lean lemmas](../../lean/README.md#parity-search) |
| Theorem 4. Deterministic preprocessing to $O(k^2)$ variables | Written application of the [Crowston et al. rank criterion](https://doi.org/10.4230/LIPIcs.FSTTCS.2011.229) |
| Theorem 5. Randomized preprocessing to at most $3k+2$ variables | Written proof with one-sided error at most $1/4$ |
| Theorem 7. Deterministic search in $4^{k+o(k)}$ | Written proof in Sections 4–5 |
| Theorem 8. Deterministic preprocessing to $O(k)$ variables | Written proof allowing the new parameter to grow to $2^{O(k)}$ |

The variable bounds allow more than polynomially many bits in $k$. Section 7 explains why this approach does not establish polynomial time for unrestricted SAT.

## Run the examples

From this directory with Python 3.10 or later, run

```sh
python3 code/parity.py
python3 code/spectral.py
```

[Expected results](code/expected.txt) include comparisons against exhaustive search on 420 weighted systems and 256 small clause sets. The code uses only the standard library. It implements the direct search. The fast refinement and preprocessing bounds have no implementation in this edition.

To call the solver, start Python in [code](code/) and pass triples containing a nonzero bit mask, the required parity and an integer weight.

```python
from parity import maxlin

# The low two bits must have odd parity. Weight 2, average 1, target 2.
x = maxlin(2, [(0b11, 1, 2)], k=1)
assert x in (0b01, 0b10)
```

The solver returns an integer assignment or `None` when the target is unattainable. Zero is a valid assignment.

## Edition notes

This first repository edition makes the early return in Theorem 5 explicit. When the reduced instance already fits the variable bound, there is no need to construct a large matrix for a binary-encoded $k$.

## Build the paper

The [LaTeX source](build/main.tex) includes the bibliography. From this directory with TeX Live and latexmk, run

```sh
cd build
latexmk -pdf -halt-on-error -interaction=nonstopmode main.tex
cp main.pdf ../paper.pdf
```

## Citation

```bibtex
@misc{mwyatt896:parity-search-2026-12-14,
  title = {Deterministic Search for {MaxLin2} Above Average},
  year  = {2026},
  note  = {mwyatt896/math, research draft 001, 14 December 2026},
  url   = {https://github.com/mwyatt896/math/tree/main/preprints/Deterministic-search-for-MaxLin2-above-average-December-14-2026}
}
```
