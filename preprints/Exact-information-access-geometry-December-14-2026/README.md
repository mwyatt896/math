# [Exact Information-Access Geometry for Linear and Quadratic Boolean Observations](paper.pdf)

[Family 006](../../CONTENTS.md#family-006) · [14 December 2026](../../history.md#december-14-2026) · AI-assisted research preprint

*Query complexity · Coding theory · Computational algebra*

Lightweight private clients motivate separating retained data, source acquisition and computation. The paper gives exact linear and quadratic access frontiers, isotropic coordinate discovery and an affine transport rank identity. The acquisition models do not by themselves imply a private retrieval protocol or efficient general SAT.

## What to check

Sections 2–3: weighted coordinate access and quadratic parity-query frontiers. Sections 4–6: isotropic fibers, intrinsic charts and affine transport. Sections 7–8: scope, reproducibility and open directions.

Covering-radius theory, query-with-sketch models, the unsketched quadratic parity-tree bound and centroid decomposition are established. The two-stage access frontier and the explicitly charged combinations of structural algorithms merit further review.

See the [targeted novelty and proof review](../../reviews/Computational-information-geometry-December-14-2026.md). This is not independent human peer review, a formal proof certificate, or a definitive claim of priority. No new Lean verification is claimed. The cryptographic applications motivate the models; they are not security guarantees. None of these papers resolves P versus NP.

## Reproduce the examples

Run `python3 experiments/check_access.py` from this directory. The [recorded review checks](experiments/review_checks.json) cover quadratic frontiers, weighted access, one-read syndrome checks and isotropic codimension. Earlier chart-discovery code and recorded results are under [cig_v13](experiments/cig_v13/).

## Build the paper

The [LaTeX source](build/main.tex), [bibliography](build/references.bib) and compiled bibliography are included. With TeX Live and latexmk:

```sh
cd build
latexmk -pdf -halt-on-error -interaction=nonstopmode main.tex
cp main.pdf ../paper.pdf
```

If the bibliography requires bibtex8, use `latexmk -pdf -e '$bibtex = "bibtex8 %O %B";' -halt-on-error -interaction=nonstopmode main.tex`.

## Citation

```bibtex
@misc{wyatt:exact-information-access-2026,
  author = {Matt Wyatt},
  title  = {Exact Information-Access Geometry for Linear and Quadratic Boolean Observations},
  year   = {2026},
  note   = {AI-assisted research preprint, 14 December 2026},
  url    = {https://github.com/mwyatt896/math/tree/main/preprints/Exact-information-access-geometry-December-14-2026}
}
```
