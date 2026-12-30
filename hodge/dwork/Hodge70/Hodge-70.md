# Hodge 70 | When the first reduction can be repeated

> **Work in progress** · [Research overview](../../README.md) · [Verification scope](../../CHECKS.md)

## Findings and scope

In the degree-n Dwork pencil Σ x_i^n=nt∏x_i in projective (n−1)-space over the complex numbers, assume n even, n≥4 and t finite with t^n≠1. A pure profile is a sorted list of n nonzero Fermat residues modulo n with sum n²/2 after every unit multiplication and every common shift avoiding zero. Let h count missing residues, including zero. Each profile represents n!/2^h ordered characters.

The principal proposed result is a uniform first reduction to a weighted hypersurface in at most min(2h,7n/10+1) variables. B §§3–6 prove this by a truncated reciprocal of the elementary symmetric polynomial and an averaging bound for the doubled residues. The product coupling eliminates two more variables when the row uses the full symmetric group. There is a separate correction for every even block size, including multiples of four. A smaller weighted hypersurface need not be a Dwork hypersurface. The estimate therefore cannot simply be iterated.

## Two families with a proposed endpoint proof

| Degree | Profile count | Argument |
|---|---:|---|
| 2^r, r≥2 | 2^(r+1)−3r | C §§2–5,8. Halve the degree or use an explicit terminal complete intersection |
| 2p, p odd prime | 2p plus six for p=5 or 7 | Prime.md. The midpoint condition forces a short list and points or surfaces suffice |

For powers of two the key step is that a nonzero translation subgroup contains the half turn. For twice a prime the midpoint argument rules out 4≤h<p using one coefficient of a polynomial vanishing on a grid. These are different termination mechanisms. The proofs depend on written comparisons and require independent review, including the cycle pullbacks, residue determinant and specialization arguments. No claim is made for all even degrees by induction.

A §4 gives a Dwork-specific period argument for why the pure part exhausts rational primitive Hodge classes away from a countable exceptional set, following the generic coset idea of [rStation 270](https://rstation.ai/problems/hodge_conjecture/papers/270). If the realization and comparison arguments hold, the two families yield rational Hodge for very general members. The transported pure part is the only target on every smooth finite fibre. Extra classes at exceptional parameters remain outside this argument. [Zheng, Theorem C](https://hexagonmath.org/pdf/2612.04681v1#page=3) reports a broader very-general result for products. Our aim is to isolate direct constructions and lower-dimensional reductions. No priority claim or independent certification of that preprint is made.

## Independent checks and stress tests

* A reconstructed all 45 degree-18 profiles and checked the proposed constructions, including a new ideal-rank test on the last six. It reconstructed the 186 degree-30 profiles with one point, 83 surface and 102 fourfold cases. The degree-30 geometric transfer remains written.
* C checked 232 degree-36 profiles with 80 point, 146 surface and six fourfold cases, and 132 degree-42 profiles with 64 point, 44 surface and 24 fourfold cases. These counts describe quotient reductions. They do not provide 364 explicit cycle families.
* D uses adjacent multiplication maps to split a residue functional. In a sextic example it recovers six disjoint planes even though the usual common-zero tests fail. When two planes share a line the algebra is scalar. A separate carrier recovers this example. Existence of a productive operation for arbitrary inputs remains open.
* E obtains a conditional minimum of 80 sheets in the ten-profile (9,6,2,1) sector over the original degree-18 parameter line. This bounds the degree of the parameter cover. The lower bound uses the companion monodromy comparison, and attainment also needs algebraicity. See E for the other eleven cases and source comparisons.

## Verification and replay

See the [check guide](../../CHECKS.md). The proofs of geometric transfer, period comparison, classification, general recognition and existence of further productive refinements remain open to review.

## Next decisive tests

1. Independently challenge C's terminal determinant and Prime's grid and endpoint arguments. Check each geometric implication on the original ordinary variety.
2. For the weighted residual polynomial of B §5, classify operations that preserve its nonzero character projection. B §7 gives a graph whose chosen projection vanishes.
3. For D, characterize the case of a local endomorphism algebra and no useful carrier. Seek a geometric source of a new summand or a precise obstruction. This is the outstanding discovery question beyond structured pencils.
