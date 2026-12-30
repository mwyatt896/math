# Yang–Mills 1182–1188 | What the loop Gram matrix can certify

## 1182. Radial backfill
YMRadial proves the moment recurrence for the density exp(tx)√(1−x²) on [−1,1], including mass positivity and the normalized sixteenth moment bounds. YMTime.radial composes this with the checked integer-lattice neighbor list and the exact finite moment argument. For the central flip, the sum of absolute half-trace responses in this radial model is strictly between 1.20119 and 1.20120 at β = 0.447. The previous moment hypotheses have been discharged. The pushforward of normalized SU(2) Haar under the half-trace map, its frozen-link specialization and the periodic lattice identification still require proofs.

## 1183. Centered Gram matrix
Consider finitely many based loop matrices Uᵢ with determinant one, conjugate transpose equal to inverse, and continuous half-traces on a compact Borel probability space. YMPhysicalGram.realTrace establishes reality. Write τ for the real part of half the trace. Then

    Gᵢⱼ = E[(τ(UᵢUⱼ)+τ(UᵢUⱼ⁻¹))/2] − E[τ(Uᵢ)] E[τ(Uⱼ)].

YMEntries, YMGram and YMPhysicalGram prove the reduction and cᵀGc ≥ 0 for every real coefficient vector. Centering removes constants. Redundant loops can still give null directions. The result applies to such matrix families without constructing a specific lattice loop basis.

## 1184. Adversarial test
YMStatic uses two states with switching probability d/2. The stationary law is uniform and the centered spin has unit variance and gap d. Arbitrarily small positive d leaves the entire static Gram form unchanged. This refutes a general inference from equilibrium positivity alone. It does not refute a Wilson-specific argument using additional loop or transfer equations.

## 1185. Add one time step
Use two loops at two times under a joint probability law. Take G at time zero, K the symmetrized cross-time covariance and D = G−K. YMTime.compareTime and YMPencil show that if both diagonals of D−rG are nonnegative and its determinant is nonnegative, then K[v] ≤ (1−r)G[v] for every two-loop coefficient vector v. This is an upper quadratic-form bound. A physical transfer interpretation requires identifying the joint law and transfer operator. No Wilson numerical r has been certified.

## 1186. Omitted directions
YMGlue gives a sufficient criterion for a symmetric operator on an orthogonal splitting. Given positive lower bounds a,b on the two blocks and cross-term bound c with c² < ab, the full lower bound (ab−c²)/(a+b) is positive. For a gap argument the splitting must lie in the vacuum-orthogonal physical space. Proving the complement bound independently is essential.

## 1187. Next experiment
Choose two independent centered local loops, e.g. a plaquette and an adjacent rectangle with a common basepoint. Construct the one-step joint law and bound G and K by verified intervals using loop identities and positivity. Check two diagonals and determinant for a proposed r, then test coupling to the first omitted loops. A finite positive result alone does not control the full complement or scaling limit.

## 1188. Audit
The cumulative checks ran in batches. Run sh CheckWilson1132.sh and MATH_PROJECT=/absolute/path/to/project sh CheckYM1188.sh using Lean 4.33.0-rc1 and prebuilt Mathlib 5eec30bc56ed5a23be2e27c544a949ba0bceddeb. Dependencies are external. The 184 Std and 127 Mathlib declarations include helpers. Historical temporal cell bounds, elliptic and compression applications, the full numerical certificate and the continuum construction remain outstanding.
