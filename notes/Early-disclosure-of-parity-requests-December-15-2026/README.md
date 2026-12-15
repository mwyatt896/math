# Early disclosure of parity requests in a bounded-storage wallet

[Paper](paper.pdf) · [Build source](build/main.tex) · [Checks](code/check.py) · [BibTeX](CITATION.bib) · [Manuscript map](../../CONTENTS.md#family-003)

Matt Wyatt · Companion 003A · Research draft · December 15, 2026

This follow-up to [Bounded Storage for Ethereum Wallets](https://github.com/mwyatt896/math/tree/main/preprints/Bounded-storage-for-Ethereum-wallets-December-14-2026) studies several output bits. An early hint can reveal the sum of two requested masks while each mask remains uniform. Grouping equal masks across all output combinations gives a conditional row-space bound that can improve substantially on separate estimates.

The experiment uses one temporary uniform source independent of the masks and hint. All source information retained past the deadline counts toward the classical storage budget. The seed-length restrictions apply to the displayed bounds. They give no lower bound on actual leakage or conclusion about a deployed wallet.

## Reproduce the checks

    python3 -B code/masks.py
    python3 -B code/wallet_check.py

Use Python 3.10 or newer with assertions enabled. Both programs use only the standard library. The first checks the three coordinate examples, five two-row disclosure rules, the grouped and separate bounds, a small finite-field family and the numerical seed example. The second independently verifies the five exact optima and the sum of guessing probabilities, which is half the final table column when one bit is stored.

## Build

Run the following command three times from this folder with TeX Live. The resulting main.pdf is the working copy of paper.pdf.

    pdflatex -no-shell-escape -halt-on-error main.tex

This draft was prepared with AI assistance.

## Repository checks

From this directory run `python3 -B code/check.py` with Python 3.10 or later. Compare the results with the [recorded output](code/expected.txt). These finite checks leave the general proofs and priority for independent review.
