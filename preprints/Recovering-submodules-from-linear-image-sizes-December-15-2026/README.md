# Recovering submodules from linear image sizes

[Paper](paper.pdf) · [Build source](build/main.tex) · [Checks](code/check.py) · [BibTeX](CITATION.bib) · [Manuscript map](../../CONTENTS.md#family-014)

Matt Wyatt · Paper 014 · Independent research draft · December 15, 2026

Which hidden relations can a sequence of aggregate queries disclose?

For two coordinates over the integers modulo 256, the optimal worst-case counts are 10 adaptive queries and 384 fixed queries.

## Scope and checks

The linear image oracle reports the cardinality of its entire image. This assumption is essential. The unrestricted counts apply both to the module and to its size. Section 6 distinguishes different restrictions on possible projections.

Run the Python scripts from the paper folder with Python 3.10 or newer and assertions enabled.

    python3 -B code/rings.py > replay.json
    cmp code/results.json replay.json
    python3 -B code/cardinality.py
    python3 -B code/subspace.py > space.json
    cmp code/subspace.json space.json
    python3 -B code/promise.py

The first two calculations independently minimize decision depth for the two targets across 46 settings. The subspace calculation covers 57 kernels over each of two rings. The revised theorem in Section 6 covers every dimension t of the known subspace at length two. The program promise.py verifies the new scan, disjoint lift tests and the minimum separating set of negative lines on all admissible annihilators for (h,t) = (3,2), (3,3) and (4,3) over both binary length-two rings. In the last case the worst rank is two, with 15 adaptive and 56 fixed queries.

Two Lean files check the hidden prefix lower bound and the conditional scan arithmetic. The [Lean project](../../lean/README.md#recovery-and-counting) builds both modules with the pinned version of mathlib. The full reconstruction procedure and its algebraic hypotheses are written proofs.

## Build

Run `pdflatex -no-shell-escape -halt-on-error main.tex` three times from this folder with TeX Live installed. The resulting main.pdf is the working copy of paper.pdf. Leave Python assertions on for the checks. Only the standard library is needed for these Python scripts.

## Review priorities

The pivot accounting, the answer model and the length-two projection promise. This draft was prepared with AI assistance. Human peer review and priority assessment remain open.

## Repository checks

From this directory run `python3 -B code/check.py` with Python 3.10 or later. Compare the results with the [recorded output](code/expected.txt). These finite checks leave the general proofs and priority for independent review.
