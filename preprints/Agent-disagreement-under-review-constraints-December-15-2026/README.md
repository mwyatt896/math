# Agent Disagreement Under Review Constraints

Matt Wyatt · Paper 012 · Research draft · December 15, 2026 · 12 pages

[Read the paper](paper.pdf) · [LaTeX](main.tex) · [Python checks](code/check.py) · [Lean proofs](../../lean/December-15-2026/Routing.lean) · [Citation](CITATION.bib)

Seven agents read the same failure report and ask for the test to be rerun. An eighth spots a different build identifier in the deployment log. When the team can afford only occasional follow-up, how much of its review capacity should the conflicting log receive?

[Anthropic’s governance experiments](https://www.anthropic.com/research/multi-agent-governance) illustrate how agents can repeat a mistaken conclusion. [Anthropic’s study of oversight at scale](https://www.anthropic.com/institute/scaling-agents) estimates the effort agents spend checking work. [OpenAI’s monitoring report](https://openai.com/safety-alignment/how-we-detect-frontier-model-misalignment/) gives a practical example of sampling cases for further review. The eight agents and 1% rate in the paper are hypothetical. In that example, replacing averaging with the minimax rule raises the dissenting check’s share of reviews from one eighth to one half. Section 7 gives the exact change in expected resolutions when both checks can work or both can fail. Section 8 proposes a paired test and asks how reliably the team can combine near-duplicate requests or plan with limited information about later decisions.

Figure 1 compares averaging with the allocation that minimizes the largest proportional loss. Theorem 1.1 gives the sharp factor under a shared review limit, taking account of the rank of the proposal matrix. Theorem 4.1 solves the corresponding problem on a known finite action tree. Figure 2 shows why optimizing the first decision in isolation can cost probability later. Theorem 6.1 bounds the effect of paths with few reviews.

This paper develops the [original research note](https://github.com/mwyatt896/math/blob/e4635a5b2b0bae6388a8df7d781592de66381271/notes/agent-disagreement.md). The [published benchmark](https://github.com/mwyatt896/math/tree/e4635a5b2b0bae6388a8df7d781592de66381271/experiments/agent-disagreement) supplies the initial examples. This edition adds the proof of the rank-dependent bound, the decision-tree algorithm, and additional checks under [code](code/).

[Figure 1](paper.pdf#page=2) · [Sharp bound](paper.pdf#page=3) · [Tree algorithm](paper.pdf#page=7) · [Effect on resolved cases](paper.pdf#page=9) · [Future work](paper.pdf#page=11)

## Reproduce the examples

Use Python 3.10 or later with assertions enabled. The checks need only the standard library. From the directory containing this README run

~~~sh
python3 -B code/check.py
~~~

Compare the output with [expected.txt](code/expected.txt). The driver runs ten unit tests, regenerates and compares three published example outputs, then checks the exact quarter-grid maxima, extremal constructions, binary trees, repeated panels, binomial tail and 858 comparisons of paired outcomes. [tree.py](code/tree.py) implements the recursion with positive caps and a common fallback. The more general linear program in §4.1 is given analytically.

## Check the formal statements

With Lean managed by elan, run

~~~sh
(cd ../../lean/December-15-2026 && lean Routing.lean)
~~~

The [proof catalogue](../../lean/README.md) lists the full scope. The pinned version is Lean 4.33.0-rc1. Only the standard library is imported. The theorem `Routing.threshold` proves the exact feasibility threshold for a weighted binary decision over the rationals. `Routing.two_stage` composes two such decisions. `Routing.three_leaves` and `Routing.fair_root` cover Example 4.2. The general tree theorem, rank argument and probability tail estimate are proved on paper.

## Build the paper

The included PDF figures are vector drawings. No Python packages are required for the LaTeX build. From this directory run

~~~sh
cd build
for pass in 1 2 3
do
  pdflatex -no-shell-escape -interaction=nonstopmode -halt-on-error main.tex
done
~~~

The result is `build/main.pdf`. Alternatively, run the same three LaTeX passes in the parent directory. To regenerate both figures before compiling, run `python3 draw.py` in the directory containing this README with ReportLab 4 installed.

## Scope and review

The probability comparison is against a policy that may switch agents at every history. The constraints are conditional limits on optional review. A fixed number of review slots would require a separate model. The numerical examples and paired outcomes are synthetic. The draft contains no live-agent evaluation or claim about training cost, accuracy or safety.

For review, check the trace argument for the rank bound, the two different panels attaining the two terms in Theorem 1.1, the fallback assumption in Theorem 4.1 and the difference between rare path ratios and event probabilities. This independent research draft was prepared with AI assistance. The mathematical arguments await independent review, and priority has not been established.
