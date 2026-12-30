# Hodge classes on Dwork hypersurfaces

> **Work in progress.** These AI-assisted research notes present eight candidate results and the computations behind them. The geometric arguments await independent review. We make no claim of priority or of a proof of the general Hodge conjecture.

The central question is constructive. Given a rational Hodge class, can we write down an algebraic cycle whose primitive projection represents it? The [two sextic surfaces](sextics/Hodge-Wyatt-Two-Dwork-Sextics.md) are the most concrete place to start.

We use the smooth complex Dwork family

$$
X_{n,t}\colon \sum_{j=0}^{n-1} x_j^n = nt\prod_{j=0}^{n-1} x_j,\qquad n\ge 4\text{ even},\quad t^n\ne 1.
$$

The sextic notes use $c=6t$. A **pure profile** is a sorted list of $n$ nonzero Fermat residues modulo $n$ whose sum stays $n^2/2$ after every unit multiplication and common shift avoiding zero. These profiles track classes that remain of middle Hodge type throughout the smooth family. Special fibres can have additional classes.

## Results under review

### 1. A proposed geometric evaluation of a series for $1/\pi^2$

The [surface at $c=10$](sextics/Hodge-Wyatt-Dwork-10.md) gives a proposed route to [Almkvist and Guillera’s equation (1)](https://arxiv.org/pdf/1009.5202#page=2), entry 8 in [Cohen and Guillera, §5](https://arxiv.org/pdf/2101.12592#page=10).

$$
\sum_{k\ge 0}\frac{(6k)!\,(532k^2+126k+9)}{(k!)^6\,10^{6k}}
\stackrel{?}{=}\frac{375}{4\pi^2}.
$$

The [compact residue calculation](sextics/compact/Compact511.md) returns an absolute pairing of $27/14$. Nonvanishing would detect a primitive class once the comparison with the surface is justified. The series evaluation also requires the [class direction $(1,84,532)$](sextics/r501/Ordinary501.md), the intersection divisibility argument and the [period normalization](sextics/r501/Period501.md).

### 2. Recovering a complete intersection from a Hodge class

The [proposed converse](reconstruction/Reverse.md) starts with a nonzero rational primitive class on a smooth degree-$d$ hypersurface of dimension $2m$, with $m\ge2$, $d\ge3$ and $(m-1)(d-2)\ge2$. Suppose its period annihilator $I$ is an Artinian complete intersection. The proposed implication takes second-order lifts of every tangent in the full marked Hodge scheme to $F\in I^2$, then recovers a cycle up to rational scale. The [internal review](reconstruction/Review47.md) examines the hypotheses and their limits.

### 3–8. Special fibres, families and reconstruction methods

| Candidate | Evidence and remaining question |
| --- | --- |
| **3. Exceptional sextics** | The [two surfaces](sextics/Hodge-Wyatt-Two-Dwork-Sextics.md) give computed pairing magnitudes $27/14$ and $27/10$ at $c=10$ and $8i$. A [signed cycle](sextics/Hodge50/Hodge-50-Exceptional-Fiber.md) gives another route at the phase-equivalent $-8i$. A [quadric construction](sextics/Hodge44/Hodge-44.md) at $t^2=-80$ proposes an [integral class of square 174,150](sextics/Hodge45/Core/Integral.md). The sheaf comparison and integral lift need review. |
| **4. Explicit cycle families** | The tables assign constructions to [40 of 40 degree-12 profiles](dwork/Hodge68/Hodge-68.md) and [45 of 45 degree-18 profiles](dwork/Hodge69/Hodge-69.md). The geometric lifts, period comparisons and specialization still need checking. |
| **5. Two infinite families** | For [powers of two](dwork/Hodge70/C.md) and [twice an odd prime](dwork/Hodge70/Prime.md), different arguments aim to construct cycles for every transported pure profile. The terminal constructions and pullbacks need review. |
| **6. Splitting a period functional** | [Adjacent multiplication maps](dwork/Hodge70/D.md) aim to recover mixed complete intersections under degree and interpolation hypotheses. A finite test separates six disjoint planes. Intersecting planes can defeat the split. |
| **7. Minimum cover degree** | For ten degree-18 profiles the [rank-five orbit computation](dwork/Hodge70/E.md) gives 80 sheets of a parameter cover. The lower bound requires the monodromy comparison. Attainment also requires algebraicity. |
| **8. A first reduction** | The [weighted hypersurface construction](dwork/Hodge70/B.md) proposes at most $\min(2h,7n/10+1)$ variables, where $h$ counts missing residues including zero. The output need not be Dwork, so iteration remains open. |

The [family overview](dwork/Hodge70/Hodge-70.md) discusses related very-general results and further reductions. Finding supports for arbitrary classes remains open.

## Reproduce or review

Follow the [setup and verification guide](CHECKS.md). From this directory, run `python3 check.py` for all four suites. Corrections are welcome in [Issues](https://github.com/mwyatt896/math/issues). Please identify the note, section and calculation or implication in question.
