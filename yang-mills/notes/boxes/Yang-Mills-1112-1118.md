# Yang–Mills §§1112–1118 | A pinned boundary paid for by the missing bond

Finite SU(2) Wilson strip, exp(β Re Tr U_p/2), temporal gauge, even spatial periods at least four. This is a conditional extension of the direct variance method, using the earlier spatial and temporal estimates. It is not an independent verification of those estimates.

## 1112. Why the old field averaging needs adjustment

Pin the slice preceding the first random time. A scaled exterior field there can contain a fixed unit vector and four random vectors. With individual mean length at most p, independence given their exterior gives second moment at most 5+12p²+8p instead of 5+20p². The change is 8p(1−p). The original mean certificate cannot simply be reused. WilsonPinned checks scalar variants of a possible replacement. The calculation below bypasses that step.

## 1113. Reapply the comparison at the boundary only

Use the unweighted Bochner expansion for smooth functions as in §1107. Write S for the interior spatial cost of §1076, P for the cost obtained by replacing each fitted spatial charge by the largest upper cell cost for its type, and t for the §1040/1047 cost per incident temporal bond. Thus P=β(8 max d_A+4 max d_O). At the pin use only the unused-pair cell estimate. Conditional on its exterior, the pair still has fields of length at most 5β and coupling β. The fixed staple affects the diagonal tilt but adds no random mixed derivative. At later slices all exterior averaging links remain random, even when they belong to the first random slice. Conditional tilts remain bounded by 6β. Ordered nonneighbor squares are assigned by the location of the gradient, as in §1055.

The first random slice has at most one random temporal neighbor. On each remaining temporal pair the two-link argument still has at most five external staples per link. The pinned term is a one-link potential. Retain the temporal derivative payment once on each random bond and use the base diagonal 3. The required local inputs are the cell, external-averaging and temporal estimates, not merely their previously summed free-strip conclusion.

## 1114. Two stiffness constants

Let m=3−S−2t and e=3−P−t. If P−S≤t then e≥m. The free strip has a diagonal floor m. The pinned future strip has floor e at its first slice and m elsewhere. A one-slice future pays no temporal bond, so the same lower bound holds. When m,e>0 the Poisson argument of §1107 yields free slice Poincaré constant 1/m and conditional first-slice constant 1/e. It is essential that the other coefficients be nonnegative to drop them.

## 1115. Direct prediction

For A=Var E[f(Y)|X], B=Var f(Y) at adjacent times and G the expected squared gradient of the prediction, the normalized derivative formula of §1108 gives

    m A ≤ G,    e G ≤ β²(B−A).

Indeed the score in a unit direction is β times a linear reading of the next slice whose unscaled gradient norm is at most one. Apply the endpoint inequality to that reading and conditional Cauchy to the score. Hence

    A ≤ β² B/(β²+m e).

The stationary passage uses §1109 at fixed spatial volume. This bounds all square-integrable slice readings, including the centered physical sector, uniformly over the stated volumes under the inherited estimates.

## 1116. Exact arithmetic

Run python3 Wilson-1112-1118.py. At 300 cells the values below are rounded.

| β | S | P | t | m | e |
|---|---:|---:|---:|---:|---:|
| .443 | 2.248242 | 2.413462 | .371860 | .008038 | .214678 |
| .444 | 2.259604 | 2.424683 | .372794 | −.005192 | .202523 |

At .443 the script checks P−S<t, m>.008, e>.214 and the variance factor <.991284 using rational comparisons. At .444 the printed quotient has no contraction interpretation. The .443 stationary rate from this method is only about .00438 in lattice units. The earlier weighted argument gave .145 under its own hypotheses. The direct method's additional output is a finite-strip one-step bound. There is no extension of the coupling endpoint.

## 1117. Independent check at small coupling

For β<3/14, split L=A₀+B₀ into left and right sums at a temporal cut. On each side the raw chain completion of §1107 gives squared generator norm at least c times the corresponding endpoint gradient energy. The mixed term across the cut is bounded below by −r‖A₀u‖‖B₀u‖, r=β/c. Thus ‖Lu‖²≥(1−r)(‖A₀u‖²+‖B₀u‖²). For smooth centered unit readings f,g on opposite halves choose sign so ρ=E fg≥0, and solve Lu=f+g. Integration by parts gives A₀u orthogonal to g and B₀u orthogonal to f. Pair against f−ρg and g−ρf respectively and apply Cauchy to obtain (1−r)(1+ρ)≤1−ρ², hence ρ≤r. This recovers the smaller-range result without differentiating the conditional law. One cannot insert the improved temporal payment across the cut without accounting for its mixed squares.

## 1118. Lean ledger and open work

Run sh CheckWilson1097.sh with Lean 4.33.0-rc1. The discovery script checks all Wilson modules. The 15 added declarations cover WilsonPoisson (3), WilsonPinned (4), WilsonJoin (5) and WilsonBoundary (3). They prove scalar implications, including the boundary reserve, two-stage absorption and cut cancellation. They do not construct the differential operators. The bundle includes the earlier ledgers and a declaration index. Continuous measure and Sobolev theory, the analytical compression inequalities, the weighted strip identity and physical reconstruction remain outside the formal chain.

At .444 the interior cost must fall by more than .00519223. The first boundary already has positive reserve. The next analytical task is to improve the interior estimate without spending the same mixed square twice. No continuum scaling conclusion follows.
