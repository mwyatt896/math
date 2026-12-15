# [Witnesses in binary archives with signed edits](paper.pdf)

**004A** · [Manuscript map](../../CONTENTS.md#family-004) · [Citation](CITATION.bib)

[Family 004](../../CONTENTS.md#family-004) · [Reading One Coefficient](../../preprints/Reading-one-coefficient-December-14-2026/paper.pdf) · 15 December 2026

A client who knows several groups of records satisfy the same query may want to retrieve one group by its index. Theorem 2.1 gives an order for making those choices. The auxiliary width rises by at most two as choices accumulate. For the hidden path of edits in the original paper, the width stays at most four.

The order requires the original decomposition and auxiliary order, supplied or recovered under the path promise. Proposition 1.1 treats externally prescribed positions. Corollary 3.1 spells out the counting consequence of the matching reduction in family 004. The mathematical arguments and priority await independent review.

## Reproduce the checks

With Python 3.10 or later, run the following commands from this directory.

```sh
python3 -B code/check.py > actual.txt
diff -u code/expected.txt actual.txt
```

The [test](code/check.py) compares each valid witness index against direct enumeration for 65 small archives. It then checks the change of center, restriction and adjacent duplication on 100 more archives. The complete-graph tables use exhaustive enumeration for these small examples. The running-time proof relies on the polynomial table construction in family 004.

## Build and cite

The [source](build/main.tex) includes the bibliography. Use the [citation](CITATION.bib) for this supplement and cite the base paper for the original signed reader.

```sh
cd build
pdflatex -no-shell-escape -halt-on-error main.tex
pdflatex -no-shell-escape -halt-on-error main.tex
pdflatex -no-shell-escape -halt-on-error main.tex
cp main.pdf ../paper.pdf
```

Prepared with assistance from ChatGPT and Codex.
