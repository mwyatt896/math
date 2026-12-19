# Conic exclusion on an exceptional Dwork fourfold

Matthew Wyatt · Research preprint 029 · 18 December 2026 · Draft for review

[Paper](paper.pdf) · [LaTeX](main.tex) · [Citation](CITATION.bib) · [Family 029](../../CONTENTS.md#family-029)

## Which cycles on the Dwork fourfold can have nonzero primitive diagonal-invariant projection?

Every plane conic satisfying the stated cyclic descent condition has an odd monomial symmetry. The resulting surface has zero primitive diagonal-invariant projection.

The argument leaves open higher degrees and other covers.

[Theorem 1](paper.pdf#page=1) · [Corollary 2](paper.pdf#page=2) · [Scope of descent](paper.pdf#page=8)

## Reproduction

The three scripts check the alternating equation, finite grid enumeration and intersecting line pairs. All use the standard library.

From this directory, use Python 3.12 with assertions enabled. The first command runs the standard-library checks used in continuous integration. The remaining commands run the full suite in a Python environment of your choice.

```sh
python3 code/check.py
python3 code/check.py --full
```

For the PDF, run `pdflatex -no-shell-escape -halt-on-error main.tex` twice with TeX Live. The output is `main.pdf`.

The author used AI assistance in preparing the draft and checks. The programs test specific calculations. Independent mathematical review remains pending.
