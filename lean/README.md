# Lean proofs

[Manuscript map](../CONTENTS.md) · [Edition history](../history.md)

The project checks selected lemmas used in the two manuscripts. Neither manuscript has an end-to-end formal proof.

## Rebuild

From this directory with [elan](https://github.com/leanprover/elan) and Git installed, run

```sh
lake exe cache get
lake build
```

The first command fetches the compiled mathlib cache. The [toolchain](lean-toolchain), [project](lakefile.toml) and [manifest](lake-manifest.json) pin Lean and dependencies. [Evidence.lean](Evidence.lean) imports all seven modules. Warnings in the project are errors. The 29 `#print axioms` reports use only propositional extensionality, classical choice and quotient soundness, or no axioms at all.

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
