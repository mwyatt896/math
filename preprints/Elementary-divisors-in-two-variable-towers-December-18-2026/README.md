# Elementary divisors and rank stability in two-variable towers

Matthew Wyatt · Research preprint 031 · 18 December 2026 · Draft for review

[Paper](paper.pdf) · [LaTeX](main.tex) · [Citation](CITATION.bib) · [Family 031](../../CONTENTS.md#family-031)

## Which two-variable Selmer modules admit an integral description at every finite layer?

For a specified quadratic matrix presentation, an adapted basis gives all elementary divisors of the coinvariants for every open subgroup.

The rank and Tate–Shafarevich conclusions require the arithmetic presentation and exact control. The example does not establish those inputs.

[Theorem 1](paper.pdf#page=1) · [Arithmetic hypotheses](paper.pdf#page=3) · [Example](paper.pdf#page=4)

## Reproduction

The portable check compares the recursion, closed formula and lengths. The full run adds Smith normal forms for scalar examples.

From this directory, use Python 3.12 with assertions enabled. The first command runs the standard-library checks used in continuous integration. The remaining commands run the full suite in a Python environment of your choice.

```sh
python3 code/check.py
python3 -m pip install -r code/requirements.txt
python3 code/check.py --full
```

For the PDF, run `pdflatex -no-shell-escape -halt-on-error main.tex` twice with TeX Live. The output is `main.pdf`.

The author used AI assistance in preparing the draft and checks. The programs test specific calculations. Independent mathematical review remains pending.
