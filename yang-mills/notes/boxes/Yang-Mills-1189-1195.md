# Yang–Mills 1189–1195 | Two loops on an open slab

## 1189. Geometry
YMGrid defines the seven edges of two adjacent squares. The two plaquettes and outer rectangle transform by conjugation at the same vertex. Multiplication in the order right times left cancels the shared edge. A conjugation-invariant reading descends to the three loop values.

## 1190. Haar backfill
YMQuaternion proves odd cancellation under Haar translation and a quarter second moment when four unit-sphere coordinates are permuted up to sign by translations. Concrete quaternion symmetries and the full SU(2) radial pushforward still require formalization.

## 1191. A calibration model
YMNoise checks a single multiplicative update with mean matrix αI. YMFactor bounds the radial first moment at 0.447 between 0.1108 and 0.1109. YMMode assumes orthogonal centered modes of squared norm 1/4 and eigenvalues α⁴ and α⁶. Under those assumptions G=I/4 and K=diag(α⁴,α⁶)/4, with span gap 1−α⁴. This does not compute the interacting Wilson correlations.

## 1192. Omitted modes
YMThird exhibits a symmetric positive contraction diag(0,0,1) with no cross coupling. The first two coordinates have unit gap and the complement has zero gap. A two-loop result alone cannot control the full space.

## 1193. Comparison for all continuous tests
Let μ be any compact second-countable Borel probability. Weight μ×μ by exp S and normalize to ν, with continuous |S|≤B. For continuous f centered under μ, put A=f(x)²+f(y)² and D=(f(x)−f(y))². Independence gives ∫D=∫A under the product. Bounding the numerator from below and the denominator from above, or directly comparing unnormalized integrals, yields

    Eν D ≥ exp(−2B) Eν A.

YMSlab.floor checks this without dividing by an observable variance. If ν is exchange symmetric, the corresponding one-step correlation bound follows by expansion. The centering here is under the reference law. This proof does not identify a physical transfer eigenvalue.

## 1194. Seven temporal plaquettes
YMSeven.pair specializes to the two-square open grid with continuous edge maps U and continuous |τ|≤1. The interaction in temporal gauge is S(x,y)=β∑ₑ τ(Uₑ(x)Uₑ(y)⁻¹). The same reference measure is used on both slices and can include spatial weights. Take F=aτ(left)+bτ(rectangle) and f=F−EμF. The bound is exp(−14|β|), approximately 0.0019150721 at 0.447. This is a lower bound on the difference quotient, not a measured gap. Identification with a larger lattice or infinite-time vacuum measure is not assumed.

## 1195. Next obstruction and replay
For L coupled edges the direct comparison gives exp(−2L|β|), which vanishes as L grows. Next compare conditional updates on overlapping fixed-size blocks. To make this useful prove a volume-independent bound relating their summed conditional variances to the full variance. The present estimate gives no such bound.

Run sh CheckWilson1132.sh and MATH_PROJECT=/absolute/path/to/project sh CheckYM1195.sh with Lean 4.33.0-rc1 and prebuilt Mathlib 5eec30bc56ed5a23be2e27c544a949ba0bceddeb. Dependencies are external. Cumulative checks ran in batches, yielding 184 Std and 151 Mathlib declaration reports including helpers. Prior temporal numerical, elliptic, compression and Haar backfill is incomplete. No continuum mass gap follows.
