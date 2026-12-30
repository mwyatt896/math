# Yang–Mills 1140–1146 | Finite Wilson probability

The previous continuous Cauchy–Schwarz result now applies to an explicitly constructed finite Wilson law. This closes the normalization step. No new numerical threshold or continuum gap follows.

## 1140. Plaquettes

YMAction proves continuity of each plaquette and of the action. For finite edges E and plaquettes P choose four edge maps a,b,c,d from P to E. For a continuous real reading τ on G use

S(U) = β ∑ₚ τ(Uₐ₍ₚ₎ Uᵦ₍ₚ₎ U꜀₍ₚ₎⁻¹ Uᵈ₍ₚ₎⁻¹).

The edge maps specify the oriented product. No conjugation invariance is needed for continuity. Gauge invariance needs additional structure.

## 1141. Reference measure

YMHaar supplies normalized Haar probability on a compact group. Apply this on the configuration group E → G for compact Hausdorff second-countable topological G with its Borel measurable structure.

## 1142. Weight

YMWeight proves integrability of exp S and strict positivity of Z = ∫ exp S dμ for continuous S on a compact Borel probability space. This removes the need to postulate a nonzero normalizing constant.

## 1143. Integration

YMMeasure constructs dν = (exp S / Z) dμ. The theorem wilsonProbability proves total mass one. The theorem wilsonCS applies HaarBackfill's continuousCS to ν for continuous real observables. A concrete SU(2) trace and the single-link conditional distribution still need to be identified.

## 1144. Response

YMDerivative.normalized proves the quotient rule in covariance form given derivatives M and R of N and Z at t and Z(t) ≠ 0. The derivative is M/Z − (N/Z)(R/Z).

The next Wyatt step isolates the two derivative hypotheses. For continuous F,A,S on a compact space take N(t) = ∫ F exp(S+tA) dμ and Z the same integral with F=1. If |A| ≤ B, Taylor's theorem bounds the absolute remainder after subtracting 1+hA from exp(hA) by h² B² exp(|h|B)/2. After multiplying by |F| exp(S+tA), integrating and dividing by |h|, the bound tends to zero. This gives M = ∫ FA exp(S+tA) dμ and similarly R with F=1. This argument remains to be formalized and specialized to conditional link perturbations.

## 1145. Transfer

YMKernel checks balance, row normalization, stationarity and normalization of the squared eigenfunction density under the stated kernel and eigenfunction hypotheses. The Wilson transfer eigenpair and a uniform spectral separation remain open.

## 1146. Limits and audit

YMDecay passes Gram, covariance and exponential inequalities through assumed scalar convergence. A nontrivial continuum limit and uniform physical decay still require proof. The tilted sphere, elliptic and compression estimates and numerical certificate from the earlier route remain outstanding.

Run sh CheckWilson1132.sh and MATH_PROJECT=/absolute/path/to/project sh CheckYM1146.sh from the extracted directory. Use Lean 4.33.0-rc1 and a prebuilt Lake project with Mathlib revision 5eec30bc56ed5a23be2e27c544a949ba0bceddeb and dependencies in .lake/packages. Dependencies are external. The two logs report 184 and 20 declarations respectively across 60 modules, including helpers and instances. The index records axiom output, not a claim that all manuscript statements have been formalized.
