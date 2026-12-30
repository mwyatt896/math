# Yang–Mills §§1126–1132 | Localizing the shifted field

Conditional calculation for SU(2) Wilson strips in four dimensions under §§993–1125. Same normalization exp(β Re Tr U_p/2), even spatial periods ≥4, free time boundaries. Numerical certificates check sufficient inequalities. They do not independently verify the inherited estimates.

## 1126. Preserve the asymmetry

Orient the unused pair so the smaller external field h satisfies |h|≤bu in the cell ending at u, with β=b. Keep |k|≤5b on the other side. In the §1017 shifted law the auxiliary six-vector has first four coordinates Z and conditional tilt (h+bV,0,0). Use the inherited shifted mean bound |E′V|≤A and set

    L=b²(u²+1+2uA),   D_u=6+b²(u+1)²/8.

Then E′|h+bV|²≤L. Each discarded coordinate has conditional second moment ≥1/D_u by the transverse continued fraction. Thus E′|Z|²≤1−2/D_u. The reciprocal identity of §1017 allows D_u instead of 6+36b²/8 in its lower denominator since |h+bV|≤b(u+1).

## 1127. Apply the same step to the hidden mean

By the §1045 concavity estimate for the actual six-dimensional mean, followed by the continued fraction upper bound, use

    H_u=√L / [6+L/(8+L/(10+L/(12+L/14)))].
    l_u=b²(26−2/D_u+10H_u),   p_u=G(√l_u).

Indeed E′|k+bZ|²≤l_u by expanding the square, using |E′Z|≤H_u and keeping the full bound on k. G is the §1065 upper mean. For each cell freeze p_u,D_u before maximizing over that cell as in §§1017,1023. The script checks b/2≤p_u<.55. The alignment derivative for the opposite term has sign 4D_u+b²(1−2y²−2v−4p_u²/3)>0 for y≤5 and |v|≤yp_u. For the adjacent term the corresponding sign is 4D_u+b²(y²+1+2v)−2b²(y²p_u²+1+2v)>0. At alignment the remaining y derivatives are positive using 4D_u≥24, b≤.45 and p_u≥b/2, exactly as in §1017. The temporal estimate still uses the global p.

## 1128. Refine the opposite-link error separately

For U=36b² and D=6+U/8 the independent-copy identity applied to the 1/4-Lipschitz conditional mean q gives Var′ q≤b²(1−2/D)/16. For w=k+bZ and x=|w|² use concavity of x/(24+x) after the pointwise coefficient comparison of §1067. With l=l_5 and ρ still evaluated at U, the resulting global remainder is

    R=b²(1−2/D)/24 + (1−2/(3ρ))l/(24+l).

In particular the pointwise bound on ρ is not evaluated at a mean. In the intermediate run this change alone gave an interior margin of −.00496917 at .446. The cell-dependent changes in §§1126–27 are essential to the positive margin in this run.

## 1129. Results at 300 cells

Run python3 Wilson-1126-1132.py. All decision arithmetic uses rational bounds. Values shown are rounded.

| β | Spatial cost | Interior margin | Pinned margin | Direct variance factor |
|---|---:|---:|---:|---:|
| .446 | 2.240714407 | .009958891 | .179094963 | .991113149 |
| .447 | 2.251944454 | −.003141562 | .166901847 | inconclusive |

At .446 the separate weighted test with α=.140 gives 2.997536492<3. The conditional lattice rate ≥.140 uses §1005, not the direct variance quotient. No conclusion follows from the quotient at .447. This is not a continuum bound.

## 1130. Connect previously separate Lean modules

WilsonLinked.prediction imports WilsonPoisson, WilsonBoundary and WilsonPhysical. It derives V(N)≤q^N V(0) from the squared Poisson Cauchy estimate, energy floor, score estimate and scalar parameter constraints. The one-step contraction is derived inside this proof. The theorem assumes the analytic inputs, including the score estimate at every step. It does not prove the existence of the underlying Wilson semigroup.

## 1131. Formalization scope

Run sh CheckWilson1132.sh with leanprover/lean4:v4.33.0-rc1. Use the new script because the linked module requires compiled imports. The log and index list all declarations including helpers.

- WilsonIntegral proves variance and Cauchy algebra assuming a normalized positive linear functional on all sample functions. This domain assumption is stronger than ordinary integration on continuous or integrable functions.
- WilsonCopies proves a variance contraction given the independent-copy identities and monotonicity.
- WilsonProjection checks the discarded-coordinate arithmetic given moment bounds.
- WilsonTangent proves the concave tangent inequality and finite weighted version.
- WilsonEnergy derives the multiscale energy floor given a Schur estimate.
- WilsonLinked combines three earlier modules.

## 1132. Remaining work

The concrete Haar measure and its admissible function space, sphere and strip differential identities, conditional compression and weighted transfer reconstruction remain outside the machine-checked chain. A useful next test is to establish the projection variance reduction in a common continuous-function setting and certify the conditional law used in §1126. For the numerical branch, retain local l_u in the concavity part of R only after checking all uniformity requirements. The multiscale Wilson estimate and nontrivial continuum construction remain open.
