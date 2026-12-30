# Yang–Mills 965–971 | Endpoint discrepancy and averaging over temporal gauges

19 December 2026. Finite unit-coupling SU(2) reflected Wilson strip as in §§951–964, with even spatial periods at least four. Use clean interior radii with separate inward and outward factors given the full slice. For threshold events A,B at l,b let m=b−l, δ=Pr(A Δ B), p_j=Pr(B|X_j), d_j=E(p_{j+1}−p_j)². The posterior martingale gives Σ d_j≤δ.

Retain spatial remainder R outside a prespecified set T of at most k links of a single color (direction and transverse parity). At fixed R draw two independent copies of the hidden path from its conditional marginal. Their conditional block laws P,Q are products of unit quaternion tilts. The spatial field is common and each of the two temporal staples has unit length. For g=p_j put V_j=E Var(g|R), e_j=E Var_P g≤d_j since the exterior includes the next slice. Then V_j−e_j=E(E_Q g−E_P g)²/2.

## 965. Exact remainder

Set A(t)=E g under the product of (1−t)P_i+tQ_i, with A(t) here denoting a polynomial, separate from the threshold event. Let a_s,b_s be coefficients of t^s in A(t), A(1−t). For integer r≥1 set c_s=binom(r,s)/binom(2r,s) and

    D_r=A(1)−A(0)−Σ_{s=1}^r c_s(a_s−b_s).

Integration by parts 2r+1 times gives

    D_r=(−1)^r/(2r)! ∫₀¹ [t(1−t)]^r A^(2r+1)(t) dt.

Indeed derivatives below order r of the weight vanish at both ends. At zero its derivative of order 2r−s is (2r−s)! (−1)^(r−s) binom(r,s), and reflection gives the other end. The interior term vanishes because the weight has degree 2r.

## 966. Equivalence audit

For B_r=Σ_{s=1}^r c_s² binom(k,s) M^s, §964 bounds the squared L² norm of the subtracted sum by 4B_r e_j. This uses only orthogonality of the products of centered density ratios, without a degree assumption. Taking the reverse triangle inequality in the direct sum over radii gives

    |√(Σ E D_r²/2) − √(Σ(V_j−e_j))| ≤ √(2B_r δ).

Thus when B_r=o(m) and δ>0, Σ E D_r²=o(mδ) is equivalent to Σ V_j=o(mδ). The reformulation alone does not advance this target. An independent estimate has to enter.

## 967. Sharpen the one-link second moment

Write Z(t) for the normalized Haar tilt integral and u(x)=log Z(√x), increasing and concave with u(0)=0 by §917. For fields H,K of P_i,Q_i and d=K−H,

    1+χ²(Q_i||P_i)=Z(|K+d|) Z(|K−d|)/Z(|K|)² ≤ Z(|d|)².

Use concavity on the two squared lengths and decreasing increments. Thus M=Z(4)²−1 suffices, with equality for K=0 and |d|=4 in the unrestricted field comparison. The series Z(√x)=Σ_{n≥0}(x/4)^n/[n!(n+1)!] has nonnegative coefficients by the Haar even moments, so the chord also gives χ²≤M |d|²/16.

## 968. Random subsets

Let n=2r+1. For k≥n draw t with density proportional to [t(1−t)]^r, choose a uniform n-subset S of the k links and integrate g against Q_i−P_i on S and the interpolated product on its complement. Denote this signed integral by Δ_S(t). Differentiating the product and normalizing the beta integral gives

    D_r=(−1)^r binom(k,n) E_{S,t} Δ_S(t)/binom(2r,r).

For smaller blocks use their actual size, with zero discrepancy below n. This isolates cancellation over subsets. Absolute estimates pay the binomial factor.

## 969. Stress test at increasing order

Use the §962 shared-sign mixture. For opposite fields ±2 along one axis and f=tanh U, U=2Σ_i z_{i,0}, start at the positive field. Since 1−f≤2 exp(−U), integrating against the product likelihood expansion with ratios exp(−4z_{i,0}) gives

    |a_s|≤2 Z(2)^(−k) binom(k,s)(1+Z(4))^s,  s≥1.

The constant term differs from 1 by at most 2 Z(2)^(−k). Reflection handles the other end. Since c_s≤2^(−s), the distance of D_r from −2 is at most

    4 Z(2)^(−k) Σ_{s=0}^r binom(k,s)[(1+Z(4))/2]^s.

For r≤k/10 the binomial sum has exponential rate at most H(0.1)+0.1 log[(1+Z(4))/2]≈0.43292 by the binomial entropy bound in nats, below log Z(2)≈0.46413. Hence the discrepancy persists even for linearly growing truncation order. Opposite signs occur with probability one half for independent hidden draws. This is a mixture example, not a Wilson bridge construction.

## 970. Correct for shared black endpoints

In a clean temporal bond the spatial vertex lattice is bipartite. Given the white gauges and all spatial slices, black gauges are independent spherical tilts with fields of length at most six, each incident bond term being a unit quaternion linear form. Their mean lengths are at most κ=(√17−1)/4 by 3m=t(1−E z²)≤6(1−m²) for axial mean m. Two links of one color can meet at a black vertex, since both incoming and outgoing links in the same direction have the same transverse parity. Independence must be used across black vertices only.

Fix P and expose Q's spatial slices and white gauges. The two temporal staples U,V of a selected link in Q are independent orthogonal images of the two corresponding black gauges, one on each side. For fixed P temporal field H of length ≤2,

    E |H−U−V|²/16 ≤ v=(6+8κ+2κ²)/16.

A product of one or two such normalized squared distances at a vertex is at most either factor, hence has expectation ≤v. A subset of s links hits at least s/2 black vertices. By §967 and conditional independence, its expected product of χ² factors is ≤(M√v)^s. The variance under P is fixed during this averaging, and the reverse argument uses the other draw. Thus §966 holds with M replaced by M√v≈20.9271. This changes the constant only.

## 971. Average before taking the temporal cross-ratio

Instead of pursuing the equivalent discrepancy, retain in each side all variables except the black gauges of its adjacent bond. Both retained sides still contain their neighboring slices. Integrate T and those black gauges. Given R, same-color links have no joint spatial plaquette. Group the selected links by black endpoint. The resulting side density is a product of one-sided factors and star integrals, each with n=1 or 2 selected links. At one star with retained side data x,y its factor is

    K(x,y)=∫ a_x(dU) b_y(dV) ∏_i Z(|S_i+A_i(x,U)+B_i(y,V)|).

Here S_i is the common spatial field, A_i,B_i are unit orthogonal images of black gauges U,V (quaternion inversion is also orthogonal), and a_x,b_y include the unselected incident bonds. This follows by integrating the independent selected links first. Stars with no selected link contribute only side factors.

Consider K(x,y)K(x',y') divided by K(x,y')K(x',y). This ratio is the expectation of the pointwise ratio of the Z products under the normalized crossed denominator on U,U',V,V'. The one-sided measures cancel. Per link the numerator fields are w±d with d=(A−A'+B−B')/2, and denominator fields are w±d' for the same w. Concavity of u and convexity of the log partition in the vector field bound the ratio by Z(|d|)² as in §963.

Under the crossed denominator, reintroduce the two erased link configurations from the two crossed factors. Given these configurations the four black gauges are independent tilts of length at most six, because each has its original six incident terms. Each transformed mean has norm ≤κ. Expanding the square thus gives

    E |d|² ≤ (4+12κ²)/4 = 1+3κ².

No independence between links at one star is needed. By arithmetic-geometric mean and the positive series in §967,

    ∏_i Z(|d_i|)² ≤ (1/n)Σ_i Z(|d_i|)^(2n)
                  ≤ 1 + [Z(2)^(2n)−1] Σ_i |d_i|²/(4n).

Therefore each star rectangle ratio is ≤1+p[Z(2)^(2n)−1], p=(1+3κ²)/4. Swapping the two y labels controls its reciprocal. For n=1 the square of this bound is at most the n=2 bound by Jensen. Multiplying over stars bounds the absolute log cross-ratio by 2λk, where

    λ=¼ log(1+p[Z(2)^4−1]) ≈ 0.393194195.

As in §963 the two conditional directions have oscillation contraction ≤tanh(λk/2) by the likelihood-ratio diameter. Their composition is compact at fixed finite volume and has centered norm at most the square of that number by oscillation on continuous eigenfunctions. Hence maximal correlation of the retained sides given R is at most ρ=tanh(λk/2). The two-projection inequality applied to p_j centered given R gives (1−ρ)V_j≤d_{j−1}+d_j since the neighboring posteriors are available on the respective sides. Consequently

    Σ_{l<j<b} V_j ≤ (1+exp(λk)) δ.

For k=floor(c log m) with c<1/λ≈2.54327 the interior average is o(δ) as a multiplier, improving the previous threshold 2.1545. This is an upper bound under the clean strip hypotheses, not an optimality claim. It does not extend to arbitrary interacting blocks, adaptive erasures, or an extensive-block uniform contraction. The next independent target is to control correlations between stars after integrating the remaining white gauges. Neither a volume-uniform gap nor continuum construction is established.

## Controls

Wilson-965-971.py checks 960 exact monomial remainder identities, 1,722 floating-point chord inequalities and 4,352 rectangles in a discrete surrogate. The surrogate does not implement the Wilson path measure. These checks do not formally verify the analytic argument.
