# Yang–Mills 1161–1167 | Single-link influence

## 1161. Fiber normalization
YMSlice.disintegrate proves the continuous-observable Fubini identity for an exponential tilt of a compact product probability. The marginal is weighted by the inner partition function. YMColumn.link defines the frozen-link law directly by inserting the free variable into the full action and tilting normalized Haar on the group. The explicit identification of configuration Haar with the split product and the corresponding regular conditional kernel remains to be formalized.

## 1162. Locality
YMShiftLaw.shift cancels additive constants. YMComparison.restrictLaw removes exactly those terms whose face excludes the free edge i. This is valid even when the four listed edges are not distinct.

## 1163. Comparison
YMUnitCov bounds absolute covariance by the product of pointwise bounds M and B. YMComparison.compareLaw interpolates S+t(T−S), using the verified derivative under the integral and YMInterpolate.endpoint_bound. If |T−S| ≤ B and |f| ≤ M then the two expectations differ by at most MB.

## 1164. Perturb one boundary edge
Let Nᵢⱼ count faces containing both i and j. If U,V agree away from j, YMLink.change_bound gives a local score difference at most 2|β|Nᵢⱼ for readings bounded by one. YMComparison.single thus bounds the change by |β|Nᵢⱼ for continuous tests with |f| ≤ 1/2. The base probability is arbitrary and compact. An update overwrites its own edge.

## 1165. Count incidences
Each face at j contributes at most three other edges. YMIncidence.column derives ∑ᵢ≠ⱼ Nᵢⱼ ≤ 18 assuming at most six faces at j and at most four edges per face. These are explicit geometric hypotheses.

## 1166. Wilson specialization
YMColumn.wilson uses the actual four-edge oriented product, compact group Haar probability and a continuous real reading bounded by one. For any family of continuous tests fᵢ with |fᵢ| ≤ 1/2, the sum over i ≠ j of absolute differences of their frozen-link expectations is at most 18|β|. The bound is independent of lattice size. It is strictly below one for |β| < 1/18. This sufficient threshold uses the action convention β times the sum of readings. It is not a critical coupling or a proof of a global spectral gap.

## 1167. Next obstruction and audit
At β=0.447 the upper bound is 8.046. An upper bound above one gives no lower bound on the actual influence. A next test is to center each local score difference by its midrange before applying compareLaw. For extreme boundary data the range may still be maximal. A useful improvement must then exploit the tilted measure or compatible simultaneous plaquette constraints. No such gain is claimed here.

Replay sh CheckWilson1132.sh and MATH_PROJECT=/absolute/path/to/project sh CheckYM1167.sh with Lean 4.33.0-rc1 and prebuilt Mathlib revision 5eec30bc56ed5a23be2e27c544a949ba0bceddeb. The Wilson column specialization was checked separately after the cumulative build and included in the replay script. Counts include helper declarations. Further work includes the explicit SU(2) conditional representation, global comparison inequality, elliptic and compression estimates, numerical certificate and nontrivial continuum limit.
