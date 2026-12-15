# Robust local repair on the cubic tree

[Paper](paper.pdf) · [Build source](build/main.tex) · [Checks](code/check.py) · [BibTeX](CITATION.bib) · [Manuscript map](../../CONTENTS.md#family-015)

Matt Wyatt · Paper 015 · December 15, 2026 · Research draft

The uniform projection capacity of the infinite cubic tree with a two-step repair collar and one arbitrary erroneous helper lies in [7/10, 11/15]. The 11/15 construction is sharp on one chain of windows only. The exact unrestricted value remains open. The 7/10 result takes a supremum over alphabets. The tagged construction first certifies a rate above 2/3 at 24 payload triples per site. The faster fixed-rule decoder achieves 2/3 and uses a separate construction. All proof arguments in the paper are analytic.

## Build

Keep main.tex, block.pdf and arms.pdf together. Run the following commands in this directory with pdfLaTeX and Latin Modern installed.

    pdflatex -no-shell-escape -halt-on-error main.tex
    pdflatex -no-shell-escape -halt-on-error main.tex
    pdflatex -no-shell-escape -halt-on-error main.tex

The two figures are supplied as vector PDFs. To redraw them, run `python3 code/figures.py` with ReportLab and TeX Live's kpsewhich on the path.

## Check

Use Python 3.10 or later with assertions enabled. The tests use the standard library and fixed seeds. The window and chain scripts rewrite the small JSON reports alongside them when run from the code directory.

    cd code
    python3 -B inspect_code.py
    python3 -B verify_windows.py
    python3 -B verify_chain.py
    python3 -B decode.py

- The first test checks 2,916 singleton, 1,728 edge and 864 longer-path systems over the field of order 65,537.
- The second tests 37,346 windows on representatives of hulls through 12 sites plus 1,300 larger samples. It tests the group counts, cuts, tag equations and dimension estimates.
- The third checks the projection argument at selected lengths through 1,000 blocks. It rules out 65,535 nonempty difference supports at four blocks and checks 1,946,569 subsets of changed sites for the matching binary code.
- The last tests the fixed-scale linear decoder on 40 clean and 1,158 single-site error trials. It implements the separate rate-2/3 construction from Section 4.1. The tagged union achieving the higher lower bound has no claimed efficient decoder.

## Provenance and review

This version consolidates the earlier Tree Repair, Tree Modes, Seven Tenths and Eleven of Fifteen notes. It replaces the earlier field of order 1,009 and its local matrices with triangular checks over the field of order 65,537. The resulting determinant argument is self-contained. Earlier formal checks of different matrices do not apply to this version. The supplied programs have been adapted to the current parameters. They test finite examples and do not constitute formal verification of the infinite-tree arguments.

Prepared with AI assistance. Independent proof and priority review are outstanding.

## Related open problems

- [Constant-Query Locally Decodable Codes with Polynomial Blocklength](../../README.md#open-problems-and-related-work) · Related model

## Repository checks

From this directory run `python3 -B code/check.py` with Python 3.10 or later. Compare the results with the [recorded output](code/expected.txt). These finite checks leave the general proofs and priority for independent review.
