# Strict marginal thresholds in bipartite graphs and cubic exact-one systems

Companion checks for the accompanying paper. The work does not prove P = NP or P ≠ NP.

## Reproduce

Run `python3 -B check.py` for the finite tests and compare with [expected.txt](expected.txt). Run `sh check.sh` to include the full repository Lean build. The [Lean catalogue](../../../lean/README.md#recovery-and-counting) records the toolchain, scope and remaining hypotheses. Proof files live in [Recovery](../../../lean/Recovery/).

## What each file checks

- PhaseLift.lean proves the global classification for connected systems, injectivity, the description of the image, invariance of the signed margin and the majority comparison.
- Gates.lean checks the local six-row copy gate and two auxiliary Boolean relations.
- Margin.lean checks the AND gate, safety of the sign on a live system, path counts for the PP machine, the two-slot test and arithmetic for biased counts.
- Off-grid-choice.py compares raw and multilinear evaluation and checks the count identity on 574 systems.
- sign_checks.py tests the circuit encodings, three extra solutions and projections on small truth tables.
- sign_graphs.py tests poset arithmetic and the marked-vertex sign. It also exercises a separate recovery method on small bipartite graphs.
- sign_bias.py enumerates small controls, verifies explicit covering solutions, and computes large multiplicities using the product formula.
- sign_extras.py tests interpolation, two marked slots and the cyclic examples. Keep it together with sign_bias.py.
- Threshold.lean checks the correction term for all rational cutoffs and the arithmetic for complements and edge slack.
- rational_thresholds.py checks 340 comparisons at seventeen rational cutoffs, then enumerates 320 marked graphs with a two-edge path attached.
- graph_recovery.py reconstructs 50 scrambled graph lifts both with and without a supplied cover, then compares all flat solutions and checks the marginal bounds. The test uses the prime 65537, larger than each test instance.
- vanishing.py checks the two-control gadget, the counting identities and tests the failure of unrestricted replies after a challenge. It computes both branch counts for two marks in the same 69-variable system by a syndrome trellis.

## Scope

The complexity reductions, running times, global wiring of the degree-three construction, graph and interpolation arguments, and general approximation bounds are mathematical arguments in the note. They have not been formalized end to end. The finite examples are consistency checks. They do not establish asymptotic bounds or provide a polynomial-time SAT selector.
