# Yang–Mills 1014–1020 | Two-link fluctuations

Reconstructed from the recorded derivation of 19 December 2026 after a workspace disconnect. The original Wilson-1014-1020.py survived and was rerun. Read with §§993–1013. SU(2) weight exp(β Re Tr U_p/2), even spatial periods ≥4, open temporal gauge and vacuum limit as in §998. Lattice units throughout.

## 1014. Shared gradients

For a spatial face of trace w=cos θ (normalized), transport the four left insertions to its start by prefix adjoints. The off-diagonal mixed trace Hessian splits into the axial matrix with off-diagonal −w and a transverse Hermitian matrix with upper entries q=exp(iφ), φ=π−θ, and lower entries conjugate q. This follows by multiplying two imaginary quaternion insertions and the holonomy. Geometric vectors (1,r,r²,r³), r=exp(−i(φ+πk)/2) diagonalize the latter with eigenvalues −cos φ+sin φ cot((φ+πk)/4), k=0,…,3. The maximum including axial modes is 1+√(2−2w)≤3−(1+w)/2, with endpoints by continuity. This diagnostic is not charged in §1020.

## 1015. Extra derivative energy

Stack X_ij=∇_i f on ordered spatial face pairs. As in §1009 let P average the two unused links U,V and T swap paired components through their mixed tangent Hessian. B projects onto the complement of the closed span of additive functions of U,V on each fiber. The two single-link conditional defects sum to 2I there and at least (1−r)I on the remaining centered space by §993. Each derivative costs at least three times its defect by §910. Counting each derivative twice gives

    H_sp ≥ β ⟨X,[s(I−P)+tB]X⟩,
    s=3(1−r)/(2β), t=3(1+r)/(2β), r=0.289β.

This also holds with positive weights constant within time slices.

## 1016. Resolvent comparison

For z=s+d>1 put R=(zI−T)⁻¹. By conjugation, T−s(I−P)−tB≤dI is equivalent to s P(zI−T+tB)⁻¹P≤P. The resolvent identity and BRB≤B/(z−1) bound the compression by PRP−[t/(1+t/(z−1))]PRBRP. For PTP≤mP, PT²P≤aP, u=(m−a)/(1−m) in (−1,0), §§1006,1010 give

    PRP ≤ [(z−1−u+m)/((z−1)(z−u)) − R₀]P,
    R₀= exp(−6b−36b²/8) [(u+3/4)²+3/16] / [(z−u)²(z²−1)].

Indeed the cubic residual numerator (T−u)²(I−T) has Haar average [(u+3/4)²+3/16]I by parity and E T²=3I/4. The exponential minorizes the tilt density.

## 1017. Conditional means

Fix endpoint b≤0.415 and β≤b. The unused links have log density h·U+k·V+βU·V plus constant after rotations, |h|,|k|≤5β. Put F(x)=x(48+x²)/(192+12x²), A₀=F(6b), A_{j+1}=F(b√(26+10A_j)), A=A₄. From §§1000,1008 both mean lengths are ≤A, also for the shifted law there. Put h₁=b√(26+10A)/6, l=b²(26+10h₁), p=F(√l), D=6+36b²/8.

Integrate U first, with x=|h+βV|, c_d=Z_d'/(xZ_d) and prime meaning reweight the V marginal by c₄(x). Since c₄Z₄=Z₆/4 this introduces a hidden six-dimensional tilt. Its projected mean length is ≤h₁ by c₆≤1/6. Hence the expected squared field on V is ≤l, |E'V|≤p by Jensen, and its traceless second moment contraction is ≤l/(24+l) by §1008. The continued fraction gives

    1/E c₄(x)=E'[4+x²c₆(x)]≥4+(|h|²+β²+2β h·E'V)/D.

For adjacent insertions M is unit quaternion multiplication with scalar part α. Writing q=E'V, |h·Mq+βα|≤√(|h|²p²+β²+2β h·q) by quaternion Cauchy. Dividing by the displayed denominator gives an increasing function of h·q by differentiation for p<1/2 and b≤0.415. For opposite insertions use tracelessness (§1007) and the smallest denominator. Thus

    m_A=b(5p+1)/[4+b²(26+10p)/D],
    m_O=b(5p+l/(24+l))/[4+b²(26−10p)/D],
    a=1−1/[4+b²(26+10A)/6]  by §1009.

For y=|h|/β≤5 the ratios before maximizing are β(yp+j)/[4+β²(y²+1±2yp)/D] for j=1 or l/(24+l). They increase with β since b²(26+10p)<4D. The derivative in y has sign 4pD+β²[p(1−y²)−2j(y±p)]>0 using p≥b/2 and D≥6.

## 1018. Temporal cost

For weighted tangent gradients X,Y at neighboring U,V the two-normal Gram bound yields |X−Y|²≥[(X·V)²+(Y·U)²]/(1+|U·V|). For fixed unit e perpendicular to U, E(e·V)²≥v=1/(4+6b²). Under reweighting by (e·V)² the second moment of U·V is ≤1/6+36b²/48. Indeed the unnormalized weighted mass at field H is Z₆/4+(e·H)² Z₈/24 by two derivatives of Z₄. Differentiating twice along U bounds the ratio for each term by 1/d+|H|²/[d(d+2)] using Z_{d+2}≤Z_d, d=6,8. Thus the compressed multiplication M=VVᵀ/(1+|U·V|) on U-perpendicular vectors has mean ≥λI by weighted Jensen, λ=v/(1+√(1/6+36b²/48)).

For x=b cosh α and κ=3/x, let P₀ average V. Then M+κ(I−P₀)≥cI with c=(3+x−√((3+x)²−12xλ))/(2x). Bound the inverse of M+κ−c by the scalar endpoint chord on [0,1] and compress. The result is ≤(1−λ)/(κ−c)+λ/(1+κ−c)=1/κ. This uses exactly the ordered temporal mixed square by the single-tilt gap. The total cost is at most 2x(1−c), increasing in x.

## 1019. Lower bound for PRBRP

The joint law dominates the product ν of separate h,k tilts times ρ=exp(−(b+b²/8)(1+F(5b)²)). Integrate exp(βU·V) against each tilt successively using log partition Hessian ≤I/4 and bound the numerator below by exp(−b). Thus squared distance to additive functions dominates ρ times the corresponding product distance squared.

Put v₀=1/(4+25b²/6), j=1−3(48+25b²)/(192+300b²)−F(5b)². The product covariance factors have transverse eigenvalue ≥v₀ and axial ≥j by the tilt identities of §917 and monotonicity of the lower bound. For a retained unit vector y the coefficient tensor of Ty in U,V has squared norm 12 by the Haar second moment 3/4. Fixing either argument to a unit vector leaves squared coefficient norm 3 by rank-three tangent projection. Product double centering replaces both arguments by their centered versions. Contract the tensor against covariance factors ≥v₀ I−(v₀−j)eeᵀ for the appropriate axes. Dropping the positive double correction gives squared distance ≥L₀=12v₀²−6v₀(v₀−j).

With ε=z−√(z²−1), the affine approximation (z+x−ε)/(z²−1) to 1/(z−x) has error ≤ε/(z²−1) on [−1,1] since (1−x²)/(z−x) ranges from 0 to 2ε. By the triangle inequality for product distance and density comparison,

    PRBRP ≥ ρ [√L₀−ε]₊²/(z²−1)² P.

## 1020. Combine

Freeze s,t at b since both decrease with β. For each first moment choose d such that s times the upper bound of §1016 minus s t/(1+t/(z−1)) times the lower bound in §1019 is ≤1. Use the spatial budget once. With the temporal cost the sufficient condition from §1005 becomes

    C=b(8d_A+4d_O)+2x(1−c)<3, x=b cosh α.

The weighted integration by parts bounds a time-separated covariance by a constant times exp(−α n). Take free ends to infinity first at fixed spatial volume and fixed time separation, then increase the separation on each nonzero physical eigenfunction. Thus Δ≥α. At b=0.415 the zero-weight cost is below 2.987642, and the script verifies Δ≥0.181 there. Bounds cover the smaller positive interval by freezing all constants at the endpoint. Neither β=1 nor continuum scaling is covered. The checks verify arithmetic, not formal correctness of the derivation.
