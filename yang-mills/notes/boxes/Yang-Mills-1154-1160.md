# Yang–Mills 1154–1160 | Local response and gauge symmetry

## 1154. Localization
YMSum.covariance expands the covariance against the total action into contributions Cₚ = Cov(F,Aₚ). Compactness and continuity ensure integrability. The Wilson derivative identity from 1153 therefore gives a finite sum of Cₚ.

## 1155. Shells
YMShell groups this sum by any natural-number label r(p) ≤ n. In the intended application r is distance to the support of F. Define sᵢ = |∑_{r(p)=i} Cₚ|. Taking absolute values after grouping retains cancellation within a shell. The total absolute response is at most ∑ sᵢ.

## 1156. Error budget
YMRecurrence sums sᵢ₊₁ ≤ q sᵢ + eᵢ for 0 ≤ q < 1 and i < n. Rearrangement gives (1−q)∑₀ⁿ sᵢ ≤ s₀ + ∑₀ⁿ⁻¹ eᵢ − q sₙ. YMLocal.bound composes the Wilson derivative, covariance sum, shell bound and recurrence to give |d Eβ[F]/dβ| ≤ (s₀+B)/(1−q) if ∑ eᵢ ≤ B. A volume-independent conclusion needs uniform bounds on s₀ and B with q bounded away from one.

## 1157. Tail
YMTail checks the finite tail bound C qᴿ/(1−q) under a geometric envelope. A bounded total error alone does not supply that envelope. A single unit error arbitrarily far from the origin can create a unit shell there.

## 1158. Alternative via influence
YMInfluence.total bounds ∑ u by ∑ b/(1−q) when u ≥ 0, u ≤ b + A u and each column sum is at most q < 1. The absolute version uses nonnegative A. To apply it, construct A from local conditional changes and control the source b independently of global response. Taking the residual eᵢ from already computed shells would merely repackage the problem.

## 1159. Gauge backfill
YMHaarShift proves two-sided translations preserve normalized configuration Haar measure. YMGaugeLaw.tilted lifts a measure-preserving map through an invariant density. YMGaugeLaw.wilson applies this to vertex gauge transformations for compatible oriented faces, continuous conjugation-invariant readings and compact second-countable Borel topological groups. This statement does not require any shell or contraction assumptions.

## 1160. Verification
The two builds cover 184 Std and 48 Mathlib declarations, including helpers. The final gauge module was rechecked after adding the Wilson specialization. Run sh CheckWilson1132.sh and MATH_PROJECT=/absolute/path/to/project sh CheckYM1160.sh with Lean 4.33.0-rc1 and prebuilt Mathlib revision 5eec30bc56ed5a23be2e27c544a949ba0bceddeb. Dependencies are external.

Open backfill includes the conditional SU(2) law, elliptic and compression bounds and numerical certificate. The uniform influence estimate, physical scaling limit and continuum mass gap are unproved.
