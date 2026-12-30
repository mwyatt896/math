# Yang–Mills §§1119–1125 | Keep the smaller field in two spatial estimates

Conditional calculation for the four-dimensional SU(2) Wilson lattice with weight exp(β Re Tr U_p/2), free time boundaries and even spatial periods at least four. Read with §§1005–1118. The estimates below depend on the earlier analytic compression, Bochner and transfer arguments.

## 1119. Identify lost information

The existing spatial calculation partitioned the smaller exterior field of the unused face pair into intervals but used its global maximum in the normal moment and the Haar minorization. Retain the same 300 intervals and orientation for both estimates. The interval is measurable before integrating out the unused links, so the choice introduces no differentiation of an indicator.

## 1120. Normal moment for either direction

Orient the unused quaternion pair U,V so the conditional tilt of U has vector h+βV after orthogonal changes, with |h|≤βu in the cell ending at u. Given the exterior and V, each discarded tangent-projection normal is a linear functional of U with coefficient norm equal to the retained input norm. Indeed multiplication by unit quaternions and conjugation are orthogonal. For a fixed input vector of length l the ambient product as a function of U scales norms by l, so its transpose takes a unit normal to a coefficient of length l. This applies separately to the two opposite directions of the mixed map. Their squared losses add because the outputs occupy different components.

Use the old mean bound |EV|≤A. For b=β at the tested point,

    E|h+βV|² ≤ L_u = b²(u²+1+2uA).

Let B=8+36b²/10 and f(x)=(6B+x)/(24B+(4+B)x). By §1068 the conditional normal moment is at least f of the squared tilt. This function decreases and is convex. Its tangent remainder at m after multiplication by den(x) den(m)² is 6B²(4+B)(x−m)². Consequently PT²P≤a_u P with a_u=1−f(L_u). The P here projects onto retained readings.

## 1121. Haar lower bound

In §1016 the conditional Haar average of the positive cubic residual is scalar for each fixed V. The tilt density is at least exp(−t−t²/8) at t=|h+βV| by the inherited partition estimate. The function exp(−√x−x/8) is convex decreasing on x≥0 by composition. Thus §1024 permits η_u=exp(−√L_u−L_u/8) in place of the global minorization. The script rounds the square root and exponential upward before taking the reciprocal. Recompute the interpolation point (m−a_u)/(1−m) separately for each cell and pair type. No other derivative budget changes.

## 1122. Interior and pinned calculations

Wilson-1119-1125.py uses exact fractions for certificate decisions. Run python3 Wilson-1119-1125.py. Columns below are rounded. The last column is a valid direct variance factor only for positive margins.

| β | Interior spatial cost | Interior margin | Pinned margin | Factor |
|---|---:|---:|---:|---:|
| .444 | 2.233940 | .020472 | .202523 | .979402 |
| .445 | 2.245245 | .007298 | .190354 | .993034 |
| .446 | 2.256572 | −.005899 | .178169 | unresolved |

At .444 the previous spatial cost was 2.259604. The improvement at fixed mesh is approximately .025664. Pinned slices continue using the maximum cell charge, so the endpoint does not depend on unproved joint averaging for a fixed staple.

## 1123. Separate weighted test

At b=.445 use x=b cosh(.130) with the script's positive Taylor tail upper bound. Applying the earlier time-weighted estimate gives cost 2.9991472201 < 3. The upper rounding is permissible because a feasible temporal penalty at larger x also bounds smaller positive cross coefficients by convex interpolation with the zero-coupling inequality. Subject to the weighted strip and stationary arguments of §1005, the lattice rate is at least .130 at this point. This does not follow from the weaker direct variance factor. No continuum inference follows and a failed test at .446 is not evidence of a transition.

## 1124. Lean progress

Run sh CheckWilson1097.sh using leanprover/lean4:v4.33.0-rc1. WilsonIndex.csv gives the individual axiom reports. The cumulative build includes helper statements. The new backfill consists of 16 declarations.

| Module | Added | Scope |
|---|---:|---|
| WilsonBracket | 2 | §1044 rational scalar bracket and coefficient |
| WilsonAxial | 3 | §1064 derivative sign and axial floor |
| WilsonSpectral | 3 | §1040 scalar monotonicity and denominators |
| WilsonAngle | 3 | §1043 cleared angle and gap inequalities |
| WilsonConvex | 2 | §1120 rational-function supporting line after clearing denominators |
| WilsonLoops | 3 | Quaternion norm under product, conjugation and unit factors |

## 1125. Outstanding dependencies

No Lean proof yet connects the compact sphere measure, the normal-moment integral, conditional projections, the entire resolvent comparison and spectral Cauchy, mixed derivative payments, weighted strip and continuum operators. The exact Python loop has not been translated into a Lean certificate. The next independent check should reconstruct the conditional mixed matrix explicitly in both orientations and integrate its normal losses. For further range, the common bound A on the other mean still ignores the cell, but that other field can itself reach its maximum. Any refinement must retain this asymmetry.
