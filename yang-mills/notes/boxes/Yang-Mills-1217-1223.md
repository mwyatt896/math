# Yang–Mills 1217–1223 | Exact compatibility for finite Wilson residuals

## 1217. The question
Fix finitely many links and faces, a compact second-countable Borel topological group, a continuous real plaquette reading and real β. Let Kᵢ(x,du) be YMColumn.link, the normalized Haar tilt after updating link i to u. Write x[i←u] for the update. Given continuous real residuals rᵢ, ask whether one continuous gauge-invariant f satisfies

    rᵢ(x) = f(x) − ∫ f(x[i←u]) Kᵢ(x,du)

for every i,x. YMExact.wilsonImage in YMWilsonImage.lean answers this question pointwise. The theorem uses the explicit frozen-link kernels. It requires no separate assumption about their commutation.

## 1218. Exact test
Choose any base configuration b and define Dᵢh(x)=h(x)−h(x[i←bᵢ]). The following conditions together are necessary and sufficient.

1. DᵢDⱼrⱼ = DⱼDᵢrᵢ for every pair.
2. The integral of rᵢ(x[i←u]) against Kᵢ(x,du) is zero.
3. For any gauge transformation g, the difference rᵢ(g·(x[i←u]))−rᵢ(g·x) equals rᵢ(x[i←u])−rᵢ(x).

The first condition uses a single fixed base, all pairs and all configurations. This does not reduce the test to adjacent pairs alone. The third is a condition on increments. It does not require a gauge-invariant choice of b.

## 1219. Proof and reconstruction
The frozen kernel ignores the overwritten value, so subtracting an update average preserves the coordinate difference. The Dᵢ commute and are idempotent. Starting with zero, visit links in any order and replace f by f + Dᵢrᵢ − Dᵢf. The first condition keeps every previously matched difference unchanged. Continuity survives each update. Differences at the base give differences between arbitrary endpoints. Integrating the resulting identity and using centering recovers the prescribed residuals. Gauge increments imply f(g·x)−f(x) is constant in x. Its Haar average is zero by translation invariance. Two reconstructions differ only by a constant.

## 1220. Obstruction and stability
For continuous pointwise data the three tests leave no further obstruction to existence. This does not establish a closed range estimate in L². Evaluation at a fixed base can be unbounded on L² and need not be well-defined on equivalence classes. YMStable gives a norm-controlled lift in the commuting orthogonal case only. Do not apply it to interacting Wilson updates merely because coordinate resets commute.

## 1221. Penalizing incompatible directions
YMPenalty proves an ambient quadratic certificate with penalty C*WC yields the original floor on the image if CA=0. A relative defect ε and upper bound b on W cost at most b ε². The concrete test operator has not been shown bounded on the required Hilbert spaces. A next step is to average squared mixed differences over independent replacement values, preserving exact cancellation while avoiding point evaluation. The Wilson density comparisons and uniform coercivity of the penalized form still need proof.

## 1222. Central flip
YMProbeGauge shows an open-link reading can fail gauge invariance. Closing it with a spectator plaquette recovers the reading when the other three links are identity. These are individual probes. This does not realize or exclude all 18 adverse readings as residuals of one observable. The identity-exterior values alone do not specify a family on which to run the full compatibility test.

## 1223. Replay and open backfill
Run sh CheckWilson1132.sh and MATH_PROJECT=/absolute/path/to/project sh CheckYM1223.sh with Lean 4.33.0-rc1 and external prebuilt Mathlib 5eec30bc56ed5a23be2e27c544a949ba0bceddeb. The logs combine separate successful batches. The 184 Std and 245 Mathlib reports include helpers and the four prior sign-probe declarations. Open backfill includes the Haar radial density, conditional comparison application and historical numerical and elliptic proofs. No physical transfer gap or continuum construction is claimed.
