# [Reading One Coefficient: Representation Width and Selective Access](paper.pdf)

[Family 004](../../CONTENTS.md#family-004) · [14 December 2026](../../history.md#december-14-2026) · AI-assisted research preprint

*Coding theory · Exact counting · Knowledge compilation*

Private wallet note discovery motivates a precise question: when can a compact archive be indexed for efficient selective queries? Matched matrix families separate polynomial-time exact coefficient access from NP-complete coefficient positivity despite matching structural statistics. A symmetric-core reader and exact trellis-width analysis isolate the limits of restricted representations.

## What to check

Sections 2–3: symmetric coefficient queries and signed local edits. Sections 4–6: fixed-matrix hardness, exact trellis width and read-once tree lower bounds. Sections 7–8: alternative readers, limitations and open directions.

The review credits classical decoding hardness, Bruck–Naor's preprocessing hardness and conventional trellis theory. The matched-family construction, signed edit reader, sparse fixed-weight reduction and exact width argument are candidate contributions requiring specialist review.

See the [targeted novelty and proof review](../../reviews/Computational-information-geometry-December-14-2026.md). This is not independent human peer review, a formal proof certificate, or a definitive claim of priority. No new Lean verification is claimed. The cryptographic applications motivate the models; they are not security guarantees. None of these papers resolves P versus NP.

## Reproduce the examples

Run `python3 experiments/check_archives.py` from this directory. The [recorded review checks](experiments/review_checks.json) compare complete-core coefficients, signed edits and exact-cover instances with finite reference calculations.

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
@misc{wyatt:reading-one-coefficient-2026,
  author = {Matt Wyatt},
  title  = {Reading One Coefficient: Representation Width and Selective Access},
  year   = {2026},
  note   = {AI-assisted research preprint, 14 December 2026},
  url    = {https://github.com/mwyatt896/math/tree/main/preprints/Reading-one-coefficient-December-14-2026}
}
```
