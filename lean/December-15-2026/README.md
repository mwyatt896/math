# Lean companions to the six manuscripts

These files check selected lemmas. Each is a standalone proof using Lean 4.33.0-rc1 and its standard library. The statements quantify over arbitrary admissible inputs, so replay checks more than the numerical examples. The larger manuscript arguments remain outside the formalization.

## Replay

With the specified elan toolchain installed, run the following from the directory containing this README.

```sh
set -eu
lean="$HOME/.elan/toolchains/leanprover--lean4---v4.33.0-rc1/bin/lean"
"$lean" --version
for file in Cones.lean Entropy.lean Flows.lean Lookup.lean Routing.lean Shifts.lean
do
  "$lean" "$file"
done
```

The tested compiler reports commit `62eed1db4d67327ec8120be05f1a1b0847d74561`. A successful run produces no diagnostics from the six files. No project build or external package is needed. Dependency checks on the public theorems reported only Lean's standard foundations `propext`, `Classical.choice` and `Quot.sound` or subsets of these.

## Proof scope

- **Cones.lean** defines a rational two-by-two PSD test by nonnegativity of the quadratic form at every rational vector. `HiddenCone.projection` eliminates the lower-right entry exactly. At off-diagonal value one, `cap_bound` and `cap_attained` give the minimum first diagonal entry under the trace cap. `chain` and `chain_sharp` prove the sharp lower bound \((1/2)^{2^n}\) for the final entry of the squaring chain. The real optimization algorithms and bit bounds require separate arguments.
- **Entropy.lean** checks the double-flip recovery argument for Boolean functions with a choice of successful certificates. `Pivotal.recover` gives the two successive certificate entries that recover the failed input and the unordered pair. `Pivotal.second_moment` derives the factor five from the successful width bound, edge balance and the aggregate pair estimate, using integer lists of sensitivities. The aggregate counting argument linking the two results and the Fourier estimates remain in the paper.
- **Flows.lean** derives the cut test after reversing the negative lifted arcs. `FlowCuts.obstruction_table` proves an equivalence with precisely the four possible failing rows, including the original cut sizes, under modular balance and at most three distinguished crossings. Graph connectivity, existence of the lift and selection of an orientation remain separate.
- **Lookup.lean** proves the rational finite sum estimate \(Q\,\mathbb E\sum_{i\text{ hit}}p_i\le A+B D_d\) in `Lookup.adaptive_bound`. It takes the marginal and joint incidence bounds, column budgets and pointwise forecast upper bound as hypotheses. Self-containing witnesses may have zero weight. Interpolation and conversion to logarithmic loss are outside this lemma.
- **Routing.lean** proves the optimal threshold for a binary choice with nonnegative rational weights and a positive review cap. `Routing.two_stage` composes the threshold on a three-leaf tree. The examples check the factors 2, 3/2 and 5/3 in [Example 4.2](../../preprints/Agent-disagreement-under-review-constraints-December-15-2026/paper.pdf#page=7). The arbitrary-tree recursion and the rank and probability bounds use written proofs.
- **Shifts.lean** proves existence of nonnegative integer factors for the one-ordinary-letter moves of both signs. `SignedSwap.every_label` and `every_positive_label` verify both matrix products, the new label range and the modular relation for any divisor represented by \(m=ph\) with \(p>1\). The general shift conjugacy argument is outside these lemmas.
