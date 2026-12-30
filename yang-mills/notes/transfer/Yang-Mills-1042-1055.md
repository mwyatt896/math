# Yang–Mills §§1042–1055 | Averaging two exterior fields

Reconstruction of §§1042–48 and continuation of Yang-Mills-1035-1041.md. Working derivation conditional on the previous analytic estimates, especially §§993, 1005, 1015–23 and 1030–41. SU(2), Wilson weight exp(β Re Tr U_p/2), even spatial periods at least four, free time strip in temporal gauge. Take at least two slices. All rates are in lattice units.

## 1042–1043. Keep the multiplication operator

In the integrated weighted Bochner inequality write X_i=e^{αt_i}∇_i f. Retain the diagonal lower bound 3 and all ordered mixed squares. For each ordered retained face pair i,j, let k,k' be the two unused links. Let x,y be the squared lengths of their exterior fields divided by β², excluding this face. The §1041 estimate conditioned on the unused pair charges their mixed derivative squares as in §1015 and leaves a multiplication cost β d(min(x,y)) on |X_i|². Here d is the appropriate adjacent or opposite cell bound. This follows because the cell is exterior measurable. Only after integrating this inequality do we change conditioning.

Use 60 intervals [l,u] of width 1/12 for √min(x,y). For β≤b≤0.45 set
     
    X=b²(l−1)₊², g=3+0.119X, r=b√[(48+X)/((192+12X)g)].
    s=g(1−r)/(2b), t=g(1+r)/(2b).

This uses the §993 covariance estimate with both conditional tilt lengths at least β(l−1)₊. Freezing at b is valid since g/β decreases and the squared angle bound increases, by 1/X−0.119/g−32/[(48+X)(16+X)]>0 up to 3.24. Increasing r transfers penalty from the centered space to its double-centered subspace with their sum fixed. Use the §1041 first moments at u and §§1037–38 for each resolvent.

## 1044–1045. Single-link estimates

For the two §1030 scalar tests use log B=−htz+dt²z²/2+et³(z³/3−z), with h=1/5 or 2/5, d=0.024 and e=−(1−2h)d/7. Substitution gives the test quotient

    3+t²{5dz²+(1−z²)[h(1−h)−d+(1−2h)et²(1−z²)−(dtz−et²(1−z²))²]}.

For t≤3 the absolute value inside the square is at most 3d since 18|e|≤3d. The bracket is at least 0.119. The diagonal gain of §1036 is omitted.

Use F(t)=t(48+t²)/(192+12t²), the continued fraction upper bound for the four-coordinate mean. Start A=F(6b) and iterate A=F(b√(26+10A)) four times as in §1017. For the six-coordinate auxiliary tilt set

    D=6+36b²/8, T=b√(26+10A), h=T(80+T²)/(480+16T²),
    p=F(b√(26−2/D+10h)).

Here h uses the same continued fraction truncation in dimension six and concavity in squared field length. Each of the two omitted coordinates has second moment at least 1/D by the transverse moment formula, which explains the subtraction. Use §1041 with this p. Extending the earlier moment estimates to b≤0.45 uses b/2≤p<0.55, 4D≥24 and (4+25b²/6)²≤24. The script checks numerical side conditions at the reported endpoints. The inherited moment arguments are analytic assumptions of this calculation.

## 1046–1048. Reconstructed benchmark

Let A_k be the three parallel opposite links on the remaining spatial faces and the one or two temporal copies of k. Given their complement these have independent tilted sphere laws of strength ≤6b because they have the same direction and transverse parity. The scaled exterior field is a sum of their fixed orthogonal images. Thus E[x | complement]≤M=5+20F(6b)². The identity configuration attains 25, so a deterministic improvement fails.

For the temporal term retain §1040's conditional v=1/(4+6b²) and use the §1017 shifted-law mean estimate with L=b²(26+10p). The identity 1/E c₄=4+E′[t²c₆(t)] and concavity of u/(6+u/(8+36b²/10)) give the marginal lower bound v₁=1/(4+L/(6+L/(8+36b²/10))). Put δ=(1−0.289b)v₁ and κ=3/(b cosh α). Spectral Cauchy as in §1040 now requires

    c(κ+2−v/δ−c)≤κδ, (κ+2−c)δ≥2v.

Take the smaller root rounded down or the §1032 bound if larger.

For a multiplication charge D and P conditional expectation over A_k, the sufficient test for D≤qI+K(I−P) is positivity of K+q−D and E[K/(K+q−D)|complement]≤1. This follows by conjugation or conditional weighted Cauchy. For mode 0 take D=d(min(x,y)), K=3/(2b), H=max d and m=min_a[aM+max_cells(d−al²)] over the nonnegative slope grid. A chord on [0,H] gives q=(H−K+√((K−H)²+4Km))/2. Average the two choices of unused link. The budget is checked below.

## 1049–1052. A joint correction

The joint high-field event suggests a simpler route than controlling cap probabilities. While varying A_k, y stays fixed. For parallel k,k' a common parallel neighbor would form a triangle. For perpendicular k,k' the other coplanar face extends away from k and its k-directed edges have a different longitudinal coordinate. Other planes and temporal copies cannot contribute. This statement concerns the exterior fields only.

For each orientation choose a slope s≥0, a=1−sM>0, B=a+25s and

    q=max_cells [d−K+K/(a+sl²)],  U(x)=q+K−K/(a+sx).

Then U(min(x,y)) dominates the cell cost even if d is nonmonotone. The conditional resolvent of U(x) at q has mean ≤1. This direct affine fit gives mode 1. Mode 2 requires Ks/B²≥2w with common w=0.0014 for both orientations. Since U′≥2w, the average of U₁(x)−w|x−y| and U₂(y)−w|x−y| still dominates the original cost. Only the larger coordinate needs to pay for both subtractions.

Write x=|Σ Z_j|². In the independent centered expansion the pair terms 2⟨Z_i−EZ_i,Z_j−EZ_j⟩ are mutually orthogonal and orthogonal to single-site terms. Each has variance 4 tr(C_i C_j)≥8v² since each covariance dominates v times a rank-three transverse projection in four dimensions. At least six pairs remain at an endpoint. Thus Var x≥V=48v² and E|x−y|≥V/25 conditionally. No independence of x and y is needed.

In the resolvent the added denominator w|x−y| saves at least KwV/[25(K/a+25w)²] in expectation. Lowering q by

    ε=(wV/50)[(K/B)/(K/a+25w)]²

costs at most 2Kε/(K/B)² by the reciprocal difference identity when εB≤K/4. Hence q−ε works. The slope search only selects candidates. Every accepted bound uses the maximum over all cells.

## 1053–1055. Counts and transfer

Fix i along the first axis. For parallel k the opposite external links occur at doubled transverse offsets, sums of two signed transverse directions, or transverse plus time. There are at most two predecessors including period-four wraparound. For perpendicular k the external offsets extend outward along the first direction or shift in the third direction or time, with one predecessor. None are neighbors of i. Each k occurs twice as j varies. After averaging k,k' the multiplicities are at most two and one respectively. Use K=3/(2b) for parallel and 3/b for perpendicular, since βK Var(X_i) is paid by βK/3 times the corresponding ordered nonneighbor squares by conditional tensorization. Mode 0 uses the smaller K throughout. These squares are disjoint from the spatial face and temporal neighbor charges.

There are eight adjacent ordered partners with one unused link of each kind and four opposite partners with two perpendicular unused links. With q denoting final charges the cost is

    C=4b(q_A,parallel+q_A,perpendicular+q_O,perpendicular)+2b cosh(α)(1−c).

The endpoint has only one temporal charge and the same diagonal lower bound. For C<3 the §1005 weighted Poisson argument bounds covariance at separation n by a constant times exp(−αn) times gradient norms. Send both ends to infinity at fixed n and spatial volume. Even-time covariance of a centered slice observable is the squared norm of its transfer iterate. Taking roots gives the rate on the physical sector by spectral calculus and density.

| b | Mode 0 cost at α=0 | Mode 1 | Mode 2 | Mode 2 tested α |
|---|---:|---:|---:|---:|
| .440 | 2.996968 | 2.980136 | 2.979882 | .230 |
| .441 | 3.010371 | 2.993476 | 2.993222 | .133 |
| .442 | 3.023795 | 3.006830 | 3.006576 | unresolved |

Wilson-1042-1055.py checks rational inequalities and sample geometries. Printed inverse hyperbolic cosines are diagnostic only. The comparisons isolate the joint correction from the combined fit and counting changes. This is a conditional strong-coupling lattice calculation. It neither verifies the full analytic chain formally nor supplies a continuum limit. The next obstruction is the loss from bounding absolute deviations by variance divided by 25.
