# Lean proofs

[Manuscript map](../CONTENTS.md) · [Edition history](../history.md)

The project checks selected lemmas from eleven manuscripts. The full arguments remain in the papers.

## Rebuild

From this directory with [elan](https://github.com/leanprover/elan) and Git installed, run

```sh
lake exe cache get
lake build
```

The first command fetches the compiled mathlib cache. The [toolchain](lean-toolchain), [project](lakefile.toml) and [manifest](lake-manifest.json) pin Lean and dependencies. [Evidence.lean](Evidence.lean) imports all 26 modules. Warnings in the project are errors. The 90 `#print axioms` reports use only propositional extensionality, classical choice and quotient soundness, or no axioms at all.

## Recovery and counting

The repository build includes the following thirteen modules. The [manuscript map](../CONTENTS.md) links the written proofs and computations.

| Paper | Formal statements | Remaining inputs |
| --- | --- | --- |
| [013 · Hat recovery](../CONTENTS.md#family-013) | [Frozen](Recovery/Frozen.lean) and [Components](Recovery/Components.lean) give conditional rigidity. [Collar](Recovery/Collar.lean), [HatRepair](Recovery/HatRepair.lean) and [OneLayer](Recovery/OneLayer.lean) give recovery and error bounds. [Information](Recovery/Information.lean) and [Redundancy](Recovery/Redundancy.lean) control disagreement and disjoint observations. | The tiling classifications, triangle enumeration, geometric path hypothesis and Spectre application remain outside Lean. |
| [014 · Submodule queries](../CONTENTS.md#family-014) | [Prefix](Recovery/Prefix.lean) checks the hidden prefix bound. [Scan](Recovery/Scan.lean) checks conditional query accounting. | The algebraic reconstruction and subspace analysis are written proofs. |
| [017 · Strict thresholds](../CONTENTS.md#family-017) | [PhaseLift](Recovery/PhaseLift.lean) proves a lift classification and margin invariance under its connectivity assumptions. [Gates](Recovery/Gates.lean), [Margin](Recovery/Margin.lean) and [Threshold](Recovery/Threshold.lean) check gates, bias and threshold arithmetic. | Complexity reductions, graph reconstruction, running times and polynomial verification are outside these proofs. |

## December 15 companions

The [standalone instructions](December-15-2026/README.md) explain how to check these six modules with Lean and its standard library alone. The default Lake build checks them alongside the earlier modules.

| Paper | Checked statement | Hypotheses and scope |
| --- | --- | --- |
| [007 · Shift equivalence](../preprints/Strong-shift-equivalence-December-15-2026/paper.pdf) | [Shifts](December-15-2026/Shifts.lean) constructs nonnegative integer factors for both signs and checks the new label and congruence. | The factorization has `m = p h` with `p > 1` and an admissible input label. The extension to shift conjugacy remains in the paper. |
| [008 · Wide DNFs](../preprints/Fourier-entropy-of-wide-DNFs-December-15-2026/paper.pdf) | [Entropy](December-15-2026/Entropy.lean) checks recovery after two bit flips and a second-moment inequality. | Recovery uses valid certificates. The inequality assumes a width bound, edge balance and an aggregate pair estimate. The counting and Fourier arguments remain in the paper. |
| [009 · Petersen minors](../preprints/Four-flows-and-Petersen-minors-December-15-2026/paper.pdf) | [Flows](December-15-2026/Flows.lean) derives the cut test and characterizes its four failing cases. | The arithmetic requires a conserved lift or the stated modular balance and at most three distinguished crossings. The graph reductions and choice of orientation remain in the paper. |
| [010 · Exact conic feasibility](../preprints/Exact-conic-feasibility-December-15-2026/paper.pdf) | [Cones](December-15-2026/Cones.lean) checks a projection, a sharp trace bound and a repeated-squaring example. | The examples use rational two-by-two positive semidefinite matrices. The trace bound fixes the off-diagonal entry at one. The real optimization algorithm and bit bounds remain in the paper. |
| [011 · Polynomial lookup](../preprints/Forecasting-sparse-hits-December-15-2026/paper.pdf) | [Lookup](December-15-2026/Lookup.lean) bounds the sum of forecasts at hits. | The bound assumes nonnegative weights, marginal and joint incidence bounds, column budgets and a pointwise forecast bound. Interpolation and the conversion to log loss remain in the paper. |
| [012 · Agent disagreement](../preprints/Agent-disagreement-under-review-constraints-December-15-2026/paper.pdf) | [Routing](December-15-2026/Routing.lean) proves the exact threshold for a binary choice and its composition on a three-leaf tree. | The weights are nonnegative rationals and the review limit is positive. The general recursion, rank bound and tail estimate remain written proofs. |

## Parity search

[Paper](../preprints/Deterministic-search-for-MaxLin2-above-average-December-14-2026/paper.pdf) · [Code and build instructions](../preprints/Deterministic-search-for-MaxLin2-above-average-December-14-2026/)

| Module | Checked statement | What it assumes |
| --- | --- | --- |
| [Mean](ParitySearch/Mean.lean) | `Mean.from_zero` reaches the desired average in at most the target number of conditioning steps. | A witness and a regrouped orthogonal expansion on each allowed domain |
| [Avoid](ParitySearch/Avoid.lean) | `Avoid.separate` finds an evaluation point that is injective on a set and separates it from specified outsiders. | A difference-closed polynomial set and explicit degree and field-size bounds |
| [Transfer](ParitySearch/Transfer.lean) | `Transfer.transfer` gives a successful sample from a positive weighted sum. | An exact expansion whose component means are preserved |

The Boolean expansion, identification of the transpose maps, the complete algorithms, kernel sizes and running times remain written arguments.

## Partial solutions

[Paper](../preprints/When-partial-SAT-solutions-agree-December-14-2026/paper.pdf) · [Code and build instructions](../preprints/When-partial-SAT-solutions-agree-December-14-2026/)

| Module | Checked statement | What it assumes |
| --- | --- | --- |
| [Diameter](PartialSolutions/Diameter.lean) | `Diameter.three` and `Diameter.four` bound discrepancies outside a farthest pair. | A finite nonempty set of binary words with bounded diameter |
| [Lock](PartialSolutions/Lock.lean) | `Lock.rigid` counts the coordinates needed to obtain radius one. | A zero row and witnesses containing every selector pair |
| [Neighborhood](PartialSolutions/Neighborhood.lean) | `Neighborhood.equiv` checks solution projection and extension. The four `drop` lemmas check deletion witnesses. | A relation describing incompatible choices and the demands they must meet, with the stated graph hypotheses |
| [Descent](PartialSolutions/Descent.lean) | `Descent.descend` iterates a one-step improvement on successively filtered infinite subfamilies. | Closure under filtering and the speedup property |

The CNF encodings, complexity bounds, local search analysis, grid construction and application to universal searches remain written arguments. The last module takes the crucial speedup as a hypothesis.
