# A Conductor-25 Certificate for a Rank-Four Elliptic Curve

Matt Wyatt · Preprint 027 · 18 December 2026

[Read the PDF](paper.pdf) · [LaTeX](main.tex) · [Citation](CITATION.bib) · [Executable check](code/check.py) · [Manuscript map](../../CONTENTS.md#family-027)

For the rank-four elliptic curve 234446.a1, a character of conductor 25 and four rational points give a certificate for every finite layer of the cyclotomic tower at five. The proposed proof gives unchanged points and trivial five-primary Tate–Shafarevich groups.

Ten modular-symbol values yield the twist used in the upper bound. Four independent rational points give the lower bound. The paper explains the role of integral divisibility and control in passing to the tower.

[Theorem 1](paper.pdf#page=1) · [One-sample criterion](paper.pdf#page=2) · [Twist certificate](paper.pdf#page=5) · [Tower argument](paper.pdf#page=6) · [Sign bounds](paper.pdf#page=8) · [References](paper.pdf#page=9)

## Scope and further question

The conductor 25 belongs to the character. The curve has conductor 234446. The complex order of vanishing is constant through the tower and is either two or four. The certificate leaves that choice unresolved.

**Does the second central derivative vanish for the elliptic curve 234446.a1?**

## Reproduce

From this directory with Python 3.10 or later and a LaTeX installation, run

```sh
python3 -E -s -B code/check.py | diff -u code/expected.txt -
cd build
pdflatex -halt-on-error main.tex
pdflatex -halt-on-error main.tex
```

The script checks the independence witnesses modulo doubling, computes rational bounds for the modular symbols and twist values and reproduces three sign tests. The numbered sources on page nine identify the external arithmetic inputs.

[Expected output](code/expected.txt) · [Build entry point](build/main.tex)

Prepared with assistance from ChatGPT and Codex. Independent preprint awaiting review. No priority claim is made.
