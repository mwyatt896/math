# Yang–Mills 1175–1181 | Testing the single-link obstruction

## 1175. Shared exterior
YMFlip enumerates the star of the origin edge along axis zero in the four-dimensional integer lattice. Six incident plaquettes produce 18 distinct neighboring edges. Flipping just the central sign changes each neighbor's sum of signed staples from 6 to 4. The calculation is local. Periodic identification has not been formalized.

## 1176. Finite certificate for the response
For normalized SU(2) trace x, the unit quaternion model gives the tilted marginal proportional to exp(tx)√(1−x²) on [−1,1]. Let mₖ denote its normalized kth moment. Integrate the derivative of xᵏ exp(tx)(1−x²)^(3/2). Both boundary terms vanish, giving

    t(mₖ−mₖ₊₂) + k mₖ₋₁ = (k+3)mₖ₊₁.

The term with k=0 and negative subscript is zero. This derivation and the identification with the group law are handwritten. YMMoment takes only the first 15 identities, m₀=1 and 0≤m₁₆≤1. Exact linear arithmetic gives 0.53073505 < m₁(2.682) < 0.53073506 and 0.39726938 < m₁(1.788) < 0.39726939. YMWitness.joint composes these assumptions with the actual neighbor list for the test x/2. The absolute responses sum to a number strictly between 1.20119 and 1.20120 at β=0.447. Moment1181.py explores the recurrence with rational arithmetic. Lean independently checks the interval.

This excludes a uniform bound below one for that summed response under the stated identification. The individual link test is gauge dependent. No spectral conclusion about the physical sector follows.

## 1177. Quotient
YMQuot proves equality of algebraic quotient classes exactly for gauge-related configurations and descends the plaquette reading. A quotient measure and physical Hilbert space remain to be built.

## 1178. Loop algebra
YMLoop.skein proves 2τ(X)τ(Y)=τ(XY)+τ(XY⁻¹) for normalized trace of two by two matrices over a characteristic-zero field with det Y=1. The next test is a Gram matrix of based loops using this identity to reduce products. This is not yet a positivity certificate for a spectral bound.

## 1179. Block dynamics
YMBlock.dirichlet identifies the quadratic form of the identity minus an average of self-adjoint idempotents with the mean squared projection residual. A lower bound for this form on centered physical observables and its relation to physical time evolution are open.

## 1180. Temporal comparison
The earlier script Wilson-1133-1139.py reproduced weighted cost 2.998495129 at 0.447 and a negative interior margin at 0.448. YMTemporal checks a continued-fraction interval, temporal inequalities under two grouped cell bounds and weighted cost below three under explicit input bounds. The branch checked 500 cells separately in Python. A Lean derivation of all cell bounds, spatial cost, cosh enclosure and analytical transfer is still needed. This conditional strip test uses a different quantity from the single-link sum.

## 1181. Compression audit
YMLeak proves an accumulated projection error bound and n ε ‖x‖ under the stated nonexpansiveness, invariance and one-step error assumptions. A fixed positive ε gives no useful long-time control by itself. The next task is to bound the actual omitted loop components or absorb their return into a coercive estimate.

Replay with sh CheckWilson1132.sh and MATH_PROJECT=/absolute/path/to/project sh CheckYM1181.sh. Lean 4.33.0-rc1 and a prebuilt external Mathlib project at 5eec30bc56ed5a23be2e27c544a949ba0bceddeb are required. Prior modules and additions were checked in batches. The logs index 184 Std and 104 Mathlib declarations including helpers. Historical backfill, uniform physical scaling and the continuum mass gap remain incomplete.
