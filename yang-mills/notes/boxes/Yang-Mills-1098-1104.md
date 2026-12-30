# Yang–Mills §§1098–1104 | One bound for all polynomial degrees

Finite periodic spatial SU(2) Wilson lattice in temporal gauge with normalized plaquette weight exp(β Re Tr U_p/2), finite β≥0. This calculation addresses the degree quantifier only. It is a finite-volume positivity argument with no priority claim.

## 1098. Repair the combinatorial dependency

WilsonFactor.completeFactor proves directly for any list with a three-bit tag per entry and zero total XOR that it permutes to the flattening of nonempty zero-charge blocks of length ≤4. The proof checks the fifteen possible nonempty subsets of the first four positions by a kernel computation and uses explicit permutations and length descent. ShortExtraction is discharged. WilsonLength.fourTriples handles four words of length ≤3, the case needed in §1094. These do not yet prove tree gauge fixing, orbit separation or density in Lean.

## 1099. Average every parallel sheet before estimating

Use the stationary transition of §1085. Write spatial periods L_d, transverse areas A_d and number of sites V. For a fixed starting slice x and target y, partition all spatial links into the L_d sections perpendicular to each direction d. Put s_dk equal to the sum of the quaternion dot products x_e·y_e on section k. Its absolute value is bounded by A_d.

For center-even physical readings all individual section flips of y preserve the reading, by the slab gauge equivalence. They also preserve the spatial Boltzmann factor, Haar measure and positive Perron vector h. Average independently over the flips of y. This gives the same prediction on these readings, with a new probability kernel

    Pbar(x,dy) = W(x,y) ν(dy) / ∫ W(x,z) ν(dz),
    W(x,y) = Π_{d,k} cosh(β s_dk),
    ν(dy) = D(y) h(y) dy.

D is the spatial half-weight. Normalization follows by testing 1. In particular 1≤W≤R=Π_d cosh(β A_d)^{L_d}. This estimate uses all three directions. No gauge-fixed change of Haar coordinates is required.

## 1100. Reapply the estimate to event odds

For an event B, set p=Pbar(x,B) and q=Pbar(x′,B). In p(1−q) and q(1−p) both row normalizers cancel. Compare the two integrands on B times its complement using the bounds on W. This gives

    p(1−q) ≤ R² q(1−p).

For d=p−q and s=p+q−1, four times the two products are (1+d)²−s² and (1−d)²−s². Hence (1+d)²≤R²(1−d)², so d≤(R−1)/(R+1). Swap x and x′. WilsonOdds.tv checks this scalar implication over ordered commutative rings without division. The common-reference minorization alone gives 1−1/R, a weaker contraction when R>1.

## 1101. Transfer from oscillation to Gram matrices

Layer-cake integration gives osc(Tf)≤c osc(f) on bounded center-even physical readings, c=(R−1)/(R+1). At fixed volume the original transfer is compact and self-adjoint on the stationary L² space by conjugation to the continuous symmetric kernel on a compact product of spheres. The strictly positive continuous h has positive minimum. Every nonzero eigenvalue therefore has continuous eigenfunctions. On the centered physical invariant subspace a nonzero eigenfunction is nonconstant. The oscillation bound gives |λ|≤c there, and the compact spectral theorem gives the same norm bound. This step uses the original transfer restricted to the sector, without asserting that the row-averaged kernel acts identically outside it.

For every d and n≥1 the centered Gram matrices of §1095 consequently satisfy

    H_d(n) ≤ c^(2n) G_d.

This holds even for singular G_d and needs no density argument since it bounds the entire sector. The analytic transfer proof has not been machine checked. At β=0, c=0 as expected.

## 1102. Why the bound fails to settle scaling

On a cube of side L, R=cosh(β L²)^(3L). For fixed β>0, log R=3βL³−3L log 2+o(1). Thus 1−c=2/(R+1) tends to zero. This is degeneration of a sufficient estimate, not evidence of a vanishing physical gap. The earlier conditional strong-coupling estimate uses different hypotheses. This round does not change its endpoint.

## 1103. A test for the next obstruction

A global event-odds estimate may deteriorate even for independent spins. Take N independent signs each kept with probability 3/4 and reversed otherwise. Products of k distinct signs are an orthogonal basis with eigenvalues 2^(−k), so the centered norm is 1/2 for every N. From all-plus and all-minus starts the event of a positive sum has probabilities tending to 1 and 0 by Chebyshev. Indeed the sums have means ±N/2 and variance 3N/4. This rules out a uniform all-event contraction as a necessary condition. The next target is a variance or layer-energy estimate on local and winding readings, retaining a uniform diagonal floor and controlling omitted layers. WilsonDegree checks a scalar loss budget only.

## 1104. Lean ledger

Run sh CheckWilson1097.sh in this bundle with leanprover/lean4:v4.33.0-rc1. The earlier script discovers all Wilson Lean files. The 23 additional declarations include a repeated four-tag dependency check in the self-contained factorization module. Counts include helpers and are not a percentage of the proof.

| Module | Added | Scope |
|---|---:|---|
| WilsonFactor | 6 | Charge, permutations, extraction and factorization |
| WilsonLength | 4 | Recursive length budget, including four triples |
| WilsonMinor | 3 | Scalar and finite minorization consequences |
| WilsonHaar | 3 | Finite weighted Jensen, no continuous integral |
| WilsonRatio | 2 | Denominator-cleared finite Perron comparison |
| WilsonDegree | 4 | Scalar finite product and geometric losses |
| WilsonOdds | 1 | Event odds to contraction |

Outstanding Lean work includes continuous integration, Wilson kernel symmetry and stationary law, the compact spectral argument, the full §1094 density argument, and the older conditional β=.443 analytical chain. The uniform continuum inequalities themselves remain open.
