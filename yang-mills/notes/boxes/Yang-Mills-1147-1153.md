# Yang–Mills 1147–1153 | Finite Wilson response

## 1147. Differentiation
YMIntegral.moment differentiates ∫ F exp(S+tA) dμ for continuous real F,S,A on a compact Borel space with finite measure. The derivative integrand F exp(S+tA) A is continuous on the product of [t−1,t+1] with the space. Compactness gives a constant integrable majorant. Dominated differentiation applies, including for F=1.

## 1148. Normalization
YMLaw.integral_law rewrites the expectation as the ratio of the two moments. YMResponse.response uses positivity of the denominator and both derivatives to prove d Eₜ[F]/dt = Eₜ[FA] − Eₜ[F] Eₜ[A] for the law proportional to exp(S+tA) dμ with probability base μ. No hypothesis on differentiability of either integral remains.

## 1149. Gauge symmetry
YMGauge proves conjugation of a composable plaquette and action invariance for conjugation-invariant readings. Invariance of the entire measure under the gauge transformation still requires the corresponding change of variables.

## 1150. Fluctuations
YMCov centers both observables under a compact Borel probability law. YMVariance.wilsonBound specializes the response to normalized compact Haar base, S=0, t=β and A the finite sum of plaquette readings. For continuous real F and continuous reading on a compact second-countable Borel topological group, the squared derivative is at most Var(F) Var(A). This is a finite-volume statement.

## 1151. Transfer
YMDirichlet proves the finite bilinear Dirichlet identity under row normalization and detailed balance. Coercivity and the identification with a Wilson transfer operator are separate requirements.

## 1152. Scaling
YMPhysical passes exponential bounds to scalar limits with converging gap/spacing and physical distance. Neither convergence nor strict positivity of a limiting mass is constructed.

## 1153. Next obstruction
A total action can fluctuate extensively. For local F, expand Cov(F,A) by plaquette and group by distance. A sufficient next estimate is an absolutely summable, volume-independent bound on the shell contributions. Test this first for single-link perturbations. The finite variance estimate alone gives no such control. This proposal is unverified. The conditional SU(2) law, elliptic and compression bounds, numerical certificate and continuum construction remain outside the completed backfill.

## Replay
Run sh CheckWilson1132.sh and MATH_PROJECT=/absolute/path/to/project sh CheckYM1153.sh. Use Lean 4.33.0-rc1 and the prebuilt Mathlib project described in the preceding note. The 184 Std and 34 Mathlib axiom reports include helper declarations. The index covers the checked declarations, not every manuscript claim.
