# Hodge classes on Dwork hypersurfaces

> **Work in progress.** These AI-assisted notes contain proposed proofs and reproducible calculations. Independent review of the geometry and novelty is pending. We claim neither priority nor a proof of the general Hodge conjecture.

## Publication candidates and potential significance

**The strongest publication target is the proposed geometric proof of the Almkvist–Guillera series.** The proposed reconstruction theorem has the broadest scope because it applies beyond the Dwork family. The exceptional sextics offer a shorter paper that could stand on its own even if the series evaluation remains unresolved.

**Rank** reflects suggested publication priority, weighing impact, evidence and how independently each argument can be checked. **Source dates** come from the drafts or, for candidates 4–8, the Hodge 68–70 verification archives. The [first GitHub upload](https://github.com/mwyatt896/math/commit/bcfe4c87272b005bd97a9ab0f57f1057e86836cd) was on 30 December 2026.

| Rank | Publication candidate | Source dates | Potential significance if proved | What still needs review |
| ---: | --- | --- | --- | --- |
| **1** | [A geometric proof of a series for $1/\pi^2$](sextics/Hodge-Wyatt-Dwork-10.md) | 18 Dec 2026 | The periods of an explicit surface at $c=10$ would explain both the polynomial $532k^2+126k+9$ and the value $375/(4\pi^2)$. | Identify the full cohomology class, prove the intersection divisibility and fix the period normalization. |
| **2** | [Recovering a complete intersection from a Hodge class](reconstruction/Reverse.md) | 20 Dec 2026 | A converse theorem would turn second-order deformation data into equations for a cycle representing the given primitive class up to rational scale. | Derive $F\in I^2$ from lifting every tangent in the full marked Hodge scheme under the hypotheses below. |
| **3** | [Explicit cycles on exceptional sextic fourfolds](sextics/Hodge-Wyatt-Two-Dwork-Sextics.md) | 18 & 20 Dec 2026 | Together with the Dwork decomposition, the cycles would establish the rational Hodge conjecture on specific exceptional fibres at $c=10$, $c=8i$ and $t^2=-80$. | Relate the computed residues to the surfaces and check the separate [quadric argument](sextics/Hodge44/Hodge-44.md). |
| **4** | Explicit cycles in [degree 12](dwork/Hodge68/Hodge-68.md) and [degree 18](dwork/Hodge69/Hodge-69.md) | 21 Dec 2026 | A construction for each of the **85 pure profiles** would give explicit generators spanning the transported pure subspace in both degrees. | Verify the geometric lifts, period comparisons and specialization to smooth fibres. |
| **5** | Dwork families in degrees [$2^r$](dwork/Hodge70/C.md) and [$2p$ for odd primes $p$](dwork/Hodge70/Prime.md) | 21 Dec 2026 | Two methods would cover every pure profile in these infinite families. Powers of two admit a recursive construction. Twice-prime degrees reduce to points or surfaces. | Check the classification, the final constructions and the pullbacks to the original hypersurfaces. |
| **6** | [Separating cycles from a single period functional](dwork/Hodge70/D.md) | 21 Dec 2026 | Two adjacent multiplication maps could recover several complete intersections without knowing their number or equations in advance. | Verify the degree and interpolation hypotheses. Intersecting components can prevent separation. |
| **7** | [An 80-sheet minimum in degree 18](dwork/Hodge70/E.md) | 21 Dec 2026 | For ten profiles, any family of cycles with nonzero projection would require at least 80 sheets over the original parameter line. | The lower bound needs the monodromy comparison. Attaining 80 also requires algebraicity. |
| **8** | [Reducing the number of variables in every even degree](dwork/Hodge70/B.md) | 21 Dec 2026 | A bound of $\min(2h,7n/10+1)$ variables would reduce every pure profile with $h\le 2$ to points or surfaces. Here $h$ counts missing residues, including zero. | Verify the transfer from the weighted hypersurface. It can fall outside the Dwork family, so iteration remains open. |

## Evidence and scope

We use the smooth complex Dwork family

$$
X_{n,t}\colon \sum_{j=0}^{n-1} x_j^n = nt\prod_{j=0}^{n-1} x_j,\qquad n\ge 4\text{ even},\quad t^n\ne 1.
$$

The sextic notes use $c=6t$. A **pure profile** is a sorted list of $n$ nonzero Fermat residues modulo $n$ whose sum stays $n^2/2$ after every unit multiplication and common shift avoiding zero. These profiles track classes that remain of middle Hodge type throughout the smooth family. Special fibres can have additional classes.

### Why the sextic results can stand separately

The [surface at $c=10$](sextics/Hodge-Wyatt-Dwork-10.md) gives a proposed route to [Almkvist and Guillera’s equation (1)](https://arxiv.org/pdf/1009.5202#page=2), entry 8 in [Cohen and Guillera, §5](https://arxiv.org/pdf/2101.12592#page=10).

$$
\sum_{k\ge 0}\frac{(6k)!\,(532k^2+126k+9)}{(k!)^6\,10^{6k}}
\stackrel{?}{=}\frac{375}{4\pi^2}.
$$

The 18 December notes describe both surfaces. The [compact residue calculation](sextics/compact/Compact511.md) returns absolute pairings of $27/14$ at $c=10$ and $27/10$ at $c=8i$. For **candidate 3**, nonvanishing alone would detect a primitive class once the comparison with each surface is justified. **Candidate 1** also requires the [class direction $(1,84,532)$](sextics/r501/Ordinary501.md), the intersection divisibility argument and the [period normalization](sextics/r501/Period501.md).

The 20 December notes add two constructions. A [signed cycle](sextics/Hodge50/Hodge-50-Exceptional-Fiber.md) gives another proposed route at the phase-equivalent $-8i$. At $t^2=-80$, the stronger proposal of an [integral class of square 174,150](sextics/Hodge45/Core/Integral.md) requires an additional integral lifting argument.

### When reconstruction applies

For **candidate 2**, let $F$ define a smooth degree-$d$ hypersurface of dimension $2m$, where $m\ge2$, $d\ge3$ and $(m-1)(d-2)\ge2$. Start with a nonzero rational primitive Hodge class whose period annihilator $I$ is an Artinian complete intersection. The [internal review](reconstruction/Review47.md) examines the proposed implication from second-order lifting to $F\in I^2$. The invariant primitive class on a smooth Dwork sextic at nonzero parameter fails the complete-intersection hypothesis. The exceptional sextics therefore need a separate argument.

### Computational evidence and its limits

- **Candidate 4.** The tables assign constructions to [40 of 40 degree-12 profiles](dwork/Hodge68/Coverage.csv) and [45 of 45 degree-18 profiles](dwork/Hodge69/Coverage.csv). These are counts of profiles. Several profiles can share a construction.
- **Candidates 5 and 8.** The [family overview](dwork/Hodge70/Hodge-70.md) separates a reduction that works once from the two cases where the proposed argument terminates. It also explains how this work relates to results for very general fibres.
- **Candidate 6.** A [finite-field test](dwork/Hodge70/D.py) separates six disjoint planes over $\mathbf F_{101}$ in a supplied restriction basis. The proposed theorem starts from the exact period functional alone.
- **Candidate 7.** The [orbit search](dwork/Hodge70/orbits.txt) gives a minimum orbit size of 80 in the rank-five case. The proposed geometric bound measures sheets over the parameter line, independently of the projective degree of a cycle on one fibre.

## Reproduce or review

Follow the [setup and verification guide](CHECKS.md). From this directory, run `python3 check.py` for all four suites. Corrections are welcome in [Issues](https://github.com/mwyatt896/math/issues). Please identify the note, section and calculation or implication in question.
