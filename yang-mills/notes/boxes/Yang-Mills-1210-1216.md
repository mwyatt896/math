# Yang–Mills 1210–1216 | A test for signed local interactions

## 1210. Exact completion discards a useful sign
For a four-by-four matrix with common off-diagonal c > 0 the minimum positive semidefinite completion trace is 4c. For common entry −c it is 12c. YMPositive and YMNegative prove the optima. The ordered off-diagonal sums are respectively +12c and −12c. The first requires no adverse-error allowance.

## 1211. Isolated Wilson plaquette
YMOneFace proves that each of the four single-link conditional means of the plaquette reading is the same Haar tilt mean, by translation and inversion. YMReject proves the four residuals therefore have identical products. Whenever their common square c is positive, exact completion costs at least 4c, exceeding the desired one-sixth of the total energy 4c. The signed interaction is favorable. This rules out mandating exact low-trace completion for this test. It does not rule out the signed criterion or a completion with a one-sided remainder. Neighboring staples change the conditional laws.

## 1212. Direct test
Let Qᵢ be the four conditional residual projections, R=∑ Qᵢf and D=∑(Qᵢf)². YMLocalSquare expands the squared norm. For a face, the aggregate cross bound with deficit δ is equivalent to ‖R‖² ≥ (1−δ)∑‖Qᵢf‖². YMFree checks the commuting baseline. The interacting residuals need not commute.

## 1213. Reapply the comparison on a single face
For a compact probability μ let ν be the exponential tilt by S with |S|≤B. Suppose continuous real functions f,R,D satisfy D≥0, ∫f² dμ ≤ ∫D dμ and ∫fR dν = ∫D dν. YMTiltGap proves

    ∫R² dν ≥ exp(−2B) ∫D dν.

First compare nonnegative integrals under the bounded tilt. Then integrate (R−gf)²≥0 with g=exp(−2B). This argument does not require completing the off-diagonal matrix.

## 1214. Wilson application still to formalize
Freeze all links outside one elementary face on a nondegenerate hypercubic lattice. Check that every other face touches at most one free link. Absorb its contribution into a one-link weight. The intended μ is the resulting product and S the remaining plaquette term. Center f under μ. Product tensorization and least-squares minimization should bound the reference variance by the squared residuals formed with the tilted conditional means, since these are candidate predictors depending only on other links. Orthogonality under ν should give the second identity. These steps, integration over the exterior and the global projection identification remain to be connected in Lean.

## 1215. Conditional window
If the preceding hypotheses hold uniformly with B=|β| and the six-face assembly assumptions hold, the unnormalized stochastic lower bound on the specified range is 6 exp(−2|β|)−5. It is positive for |β| < log(6/5)/2 ≈ 0.09116078. YMWindow verifies the signs at 0.091 and 0.447. This is a sufficient comparison threshold only. It is not a measured spectral gap or a critical coupling.

## 1216. Backfill
YMTransport proves the unit quaternion to matrix SU(2) topological group isomorphism and normalized Haar measure preservation. The real-coordinate density, temporal and elliptic backfill, physical transfer comparison and continuum construction are separate obligations. Run sh CheckWilson1132.sh and MATH_PROJECT=/absolute/path/to/project sh CheckYM1216.sh with Lean 4.33.0-rc1 and external prebuilt Mathlib 5eec30bc56ed5a23be2e27c544a949ba0bceddeb. Logs combine successive batches and include helper declarations.
