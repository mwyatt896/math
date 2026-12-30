# Yang–Mills 1203–1209 | Pair costs and signed plaquette tests

## 1203. Local geometry
YMPairCount checks the explicit integer-lattice star around one central link. Its 21 listed two-square patches are distinct and each contains seven distinct links. Each of the 18 plaquette neighbors occurs four times, giving 72 pair incidences. The enumeration does not establish a periodic identification for short periods.

## 1204. Weighted overlap
YMWeights assigns weight one to an outer link and two to the middle link. Weighted membership is at most 24. Charging each adjacent ordered pair one quarter of its cost gives a conditional row loss 3ρ/4 relative to this weight, hence 18ρ globally. The original unweighted 1/21 test concerns a different local loss. Neither loss has been measured for the Wilson projections here.

## 1205. Limit of pairwise charging
YMAngle bounds the adverse cross term by ρ/2 times the sum of squared norms under an angle assumption after removing a common component. YMMinimax proves a finite 18-regular graph charging obstruction. If each undirected edge costs at least 2ρ and charges are nonnegative, some vertex carries at least 18ρ. This limits that proof method only. YMCommute proves Fubini commutation for coordinate updates when neither changes the other's law. The actual conditional independence hypothesis must still be checked.

## 1206. Change the object being bounded
For link residuals Qᵢf, allocate ordered cross terms to single plaquettes with coefficients aₚᵢⱼ and let Eₚ be the sum of weighted residual squares on p. Retain signs. Seek vectors vₚᵢ in a common real inner product space satisfying

    ∑ᵢ ‖vₚᵢ‖² ≤ ρ Eₚ
    ∑ᵢ≠ⱼ (aₚᵢⱼ ⟨Qᵢf,Qⱼf⟩ − ⟨vₚᵢ,vₚⱼ⟩) ≥ −ε Eₚ.

The Gram cross sum is bounded below by minus its diagonal sum, since the squared norm of the vector sum is nonnegative. YMFace.certificate combines this with the prior assembly theorem. Under sixfold coverage, the pair accounting inequality, self-adjoint idempotence, nonnegative budgets and 6(ρ+ε)<1, it gives

    (1−6(ρ+ε))‖x‖² ≤ ∑ᵢ ‖Qᵢx‖²

on the range of the summed residuals. This uses an unnormalized sum. The new ρ is a Gram diagonal budget, not the previous pair angle. No factor-three Wilson improvement follows without constructing the vectors and controlling ε.

## 1207. Test before scaling
For a frozen boundary and test vector, form the four-by-four symmetric matrix of assigned off-diagonal terms. Seek a positive semidefinite completion of minimal trace. Its diagonal trace is a candidate budget. Compare against the signed aggregate directly. If unrestricted residuals make the test tautological, require a common linear feature map across test vectors and certify the remainder separately. Include central flips. A finite sample cannot prove the uniform inequality.

## 1208. Quaternion bridge
YMSpin and YMSpinMap check the explicit quaternion matrix, determinant, special-unitary membership, trace, multiplication and injectivity. Every matrix satisfying determinant one and conjugate transpose equal to inverse has a unit quaternion preimage. The normalized Haar pushforward and full half-trace density are outstanding, as are earlier numerical and elliptic backfill.

## 1209. Replay
Run sh CheckWilson1132.sh and MATH_PROJECT=/absolute/path/to/project sh CheckYM1209.sh. Lean 4.33.0-rc1 and prebuilt Mathlib 5eec30bc56ed5a23be2e27c544a949ba0bceddeb are required. Dependencies are external. Checks ran in batches, yielding 184 Std and 192 Mathlib declaration reports including helpers. No uniform Wilson bound, physical transfer comparison or continuum mass gap is claimed.
