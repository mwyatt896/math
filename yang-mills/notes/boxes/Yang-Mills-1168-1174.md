# Yang–Mills 1168–1174 | Comparing frozen-link laws

## 1168. Single-edge coordinates
YMSplit.split separates edge i from the remaining coordinates by a continuous multiplicative equivalence with continuous inverse. The inverse on a fixed exterior is Function.update.

## 1169. Haar and tilted expectations
YMProduct.split pushes normalized compact Haar forward to the product probability. YMFiber.splitExpectation swaps factors to put the exterior first and proves the corresponding change of variables for a continuous observable and exponential tilt. With YMSlice.disintegrate this gives the fiber expectation formula for continuous tests. This does not package a regular conditional kernel on all measurable sets.

## 1170. Normalized amplitudes
For score S and partition Z(S), set p = exp(S/2)/√Z(S), and define q from T. YMAmplitude proves unit squared integrals and rewrites the tilted expectation using p². YMRoot applies Cauchy–Schwarz to f(p+q) and p−q for |f| ≤ 1/2. The squared difference of expectations is at most 1−(∫pq)².

## 1171. Overlap
If |T−S| ≤ B, YMOverlap bounds Z(S)Z(T) by cosh²(B/2) Z((S+T)/2)². Hence (∫pq)² ≥ 1/cosh²(B/2). YMTanh and YMSharp.compareLaw yield the absolute expectation difference bound tanh(B/2).

## 1172. Wilson column
The local score change is at most 2|β|Nᵢⱼ for Nᵢⱼ shared faces and readings bounded by one. Subadditivity gives tanh(|β|Nᵢⱼ) ≤ Nᵢⱼ tanh|β|. YMSharpColumn.wilson proves the sum of absolute frozen-link expectation changes over i ≠ j is at most 18 tanh|β| for configurations agreeing off j, arbitrary continuous tests fᵢ bounded by 1/2, and at most six four-edge faces per edge. No volume factor occurs.

## 1173. Range
YMThreshold checks strict inequalities at 0.0556 and 0.447. The elementary cutoff is atanh(1/18) = log(19/17)/2 ≈ 0.05561282. It is a sufficient threshold for this local bound only. At 0.447 the estimate is approximately 7.55. No failure of actual contraction follows. The next target is a joint estimate retaining the common exterior configuration across incident links, since the sum of separate bounds discards that constraint.

## 1174. Reproduction and remaining work
Run sh CheckWilson1132.sh and MATH_PROJECT=/absolute/path/to/project sh CheckYM1174.sh with Lean 4.33.0-rc1 and prebuilt Mathlib 5eec30bc56ed5a23be2e27c544a949ba0bceddeb. Dependencies are external. The 184 Std and 84 Mathlib axiom reports include helpers. The previous modules and new modules were checked in successive batches. The replay script includes them all. Historical gaps include explicit SU(2) sphere specialization, elliptic and compression estimates, numerical certificate and global comparison. Physical scaling and the continuum gap remain open.
