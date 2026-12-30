# Yang–Mills §§1133–1139 | Temporal pairs and continuous integration

Conditional strong-coupling calculation for four-dimensional SU(2) Wilson strips, exp(β Re Tr U_p/2), even spatial periods ≥4, with the hypotheses and notation of §§993–1132. No continuum claim.

## 1133. Keep the support and average bounds separate

In the spatial cell with smaller exterior length at most bu, the shifted projection estimate of §1128 now uses D_u and l_u from §§1126–27 throughout. Thus the error is

    b²(1−2/D_u)/24 + (1−2/(3ρ)) l_u/(24+l_u).

Keep ρ at 36b². The other field can still attain 5b, and a mean bound cannot replace a support bound. The earlier derivative counts are unchanged.

## 1134. Reapply the smaller-field partition to time

Condition on the exterior of a temporal pair and orient U to have the smaller external field. Let [l,u] be its scaled cell. Both conditional tilt lengths are at least b(l−1)₊. With X=b²(l−1)₊² the conditional single-link gap lower bound g and pair angle upper bound r are

    g=3+.119X,   r=b√[(48+X)/((192+12X)g)].

These use §§993,1043–44. The ordinary unshifted mean lengths of both links are bounded by A of §1017. For f of §1120 set

    v_U=f(b²(u²+1+2uA)), v_V=f(b²(26+10A)), v=f(36b²).

The first two lower-bound marginal normal moments by conditional integration and Jensen. The last is the common conditional normal floor. This deliberately avoids transferring a shifted mean across opposite conditioning directions. A pinned neighboring time link is just an exterior unit contribution.

## 1135. Joint temporal estimate

For the retained fields X(U),Y(V) of §1040, put a=|EX| and c²=E|X|²−a² and similarly a′,c′. Their pairing is bounded by aa′+rcc′. Weighted Cauchy bounds it by the product of the square roots of a²+rc² and a′²+rc′². Tangency gives a²≤(1−v_U)E|X|² and the corresponding V inequality. The geometric mean of the two factors 1−(1−r)v_i is bounded by their arithmetic mean. Thus the first spectral defect is at least δ=(1−r)(v_U+v_V)/2. The second-moment loss uses only v, because the opposite link enters the projection.

For x=b cosh α set κ=g/x. In each cell use the smaller root rounded downward of

    c(κ+2−v/δ−c)=κδ.

Check (κ+2−c)δ≥2v and 0<c<κ as in §1047. Taking the minimum over cells gives a uniform saving. The cell depends only on exterior data, so no derivative of an indicator is used. Temporal pairs spend their own ordered mixed squares as before.

## 1136. Numerical audit

Run python3 Wilson-1133-1139.py. The final run uses 500 cells versus the previous 300. The difference between rounds includes refinement. Only rational inequalities decide the tests.

| β | Spatial | Temporal per bond | Interior margin | Pinned margin |
|---|---:|---:|---:|---:|
| .447 | 2.250617187 | .373767780 | .001847253 | .169076799 |
| .448 | 2.261862330 | .374690458 | −.011243245 | .156883967 |

At .447 the direct variance factor is approximately .998439309. The separate weighted test at α=.030 costs 2.998495129, implying the conditional lattice rate ≥.030 by §1005. The .448 quotient is invalid as a contraction since the interior margin is negative. This does not locate a transition.

## 1137. Continuous integration backfill

HaarBackfill.lean uses Mathlib's actual Bochner integral for any compact Borel probability space. continuousSecond and continuousCS prove second-moment and Cauchy inequalities for continuous real readings. Integrability follows from compact support. This includes normalized compact Haar probabilities when the required instances are supplied. The file does not construct the Wilson measure or prove differentiation of its conditional integrals.

## 1138. Build and scope

Run sh CheckWilson1132.sh for 184 Std declarations and sh CheckHaar.sh for the two Mathlib declarations. Both use Lean 4.33.0-rc1. Set MATH_PROJECT to a compatible prebuilt Lake project containing .lake/packages/mathlib and its dependencies. Mathlib itself is not bundled. Logs and an index are included. Added Std modules cover admissible-function Cauchy, finite group averaging, stationary balance and finite series tails. The count includes helper lemmas.

## 1139. Remaining work

Specialize the continuous results to the normalized tilted sphere and conditional Wilson law. Establish the differentiation, elliptic and compression arguments and connect the numerical certificate to Lean. The concrete multiscale bounds, nontrivial physical limit and general compact simple group extension remain open.
