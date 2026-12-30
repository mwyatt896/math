# Yang–Mills 951–957 | Repeated sweeps and temporal fields

19 December 2026. Research note using §§910, 917 and 933–950. Unit-coupling SU(2) reflected Wilson bridge on even spatial tori of periods at least four. Work inside a clean strip of m=b−l steps. For endpoint events A,B define π=Pr(B), δ=Pr(A Δ B), p_j=Pr(B|X_j), x_j=p_j−π and d_j=E(p_{j+1}−p_j)². By the Markov property the posterior is a martingale, so Σ d_j≤δ and ‖x_j‖²≥π(1−π)−δ. Sums use l≤j<b. Also E|p_j−1_A|=δ by conditioning on the past through j.

## 951. Prediction with frozen neighbors

For any prescheduled word w of within-slice Gibbs updates leaving the rest of the path fixed, the joint law stays invariant and p_{j+1} stays fixed. The triangle inequality gives E|p_j^w−p_j|²≤4d_j. At threshold t the probability of a label change is at most twice the disagreement probability between p_j and p_{j+1} at t. This bound holds for the supremum of probabilities over words. Integrating over [1/4,3/4] gives at most twice the expected absolute difference of the clipped posteriors. A nonzero difference requires at least one posterior to differ from 1_A by ≥1/4, of probability at most 8δ. Cauchy–Schwarz and summation give a common threshold with average supremum ≤4√8 δ/√m. This does not permit choosing the word after seeing the sample.

## 952. Local estimate for two interacting colors

Use direction and parity of the sum of transverse coordinates as six colors. Fix everything outside two perpendicular colors U,V or subsets thereof. Each plaquette contains at most one of each. Of the four perpendicular neighbors in their common plane, two start at each of two successive coordinates along the first direction, giving two per opposite color. Thus the maximum incident multiplicity D is at most two on both sides. Refining to both transverse parities separately also gives D≤2 for distinct parallel colors since each transverse axis flips a different bit.

The conditional interaction is bilinear UᵀMV plus linear fields, with orthogonal quaternion blocks per shared face, hence ‖M‖≤D by row and column sums. The maximal correlation r obeys r≤D/√12. Indeed compactness of the continuous conditional kernel and strict positivity give r<1 and for r>0 smooth centered unit singular functions with E[f(U)|V]=rg(V) and E[g(V)|U]=rf(U). Differentiating the first equation gives covariance with the tangent projection of MᵀU. Given V, U is a product of tilts of covariance ≤I/4 (§917). Taking the supremum over unit tangent directions before integrating yields

    r² E|∇g|² ≤ D²(1−r²)/4.

Given U the product tilt gap is ≥3 (§910, tensorization), hence 3(1−r²)≤E|∇g|². Cancellation proves the claim for arbitrary linear fields. Alternating conditional expectations returning to one color have centered norm ≤1/3 for D≤2.

## 953. Renewed sweeps

For a set C of links let H_C condition on the full path outside C, J lift a slice reading and K_C=J*H_C J. These positive self-adjoint contractions redraw hidden variables at each use. Write e_C(f)=⟨f,(I−K_C)f⟩. This is the expected full-complement conditional variance, so e_C(x_j)≤d_j by comparison with p_{j+1}−π.

For S=K_6⋯K_1 let y_0=f and y_i=K_i y_{i−1}. Write L=‖f‖²−‖Sf‖². Since I−K_i² dominates I−K_i, Σ e_i(y_{i−1})≤L. Telescoping and applying Cauchy–Schwarz in the six energy forms gives

    L/2 ≤ ⟨f,f−Sf⟩ ≤ √(L Σ e_i(f)).

Thus L≤4Σ e_i(f). For P=S* S, spectral calculus gives I−P^n≤n(I−P), so

    Σ_j ⟨x_j,(I−P_j^n)x_j⟩ ≤ 24nδ.

Dividing by Σ_j ‖x_j‖² bounds the loss of variance-weighted correlation by 24nδ/[m(π(1−π)−δ)] when the denominator is positive. For the average single-color kernel replace 24 by 1.

## 954. Strip estimate for arbitrary k links

Fix the rest R of the spatial slice and sweep only the selected k links by color. Relative to product Haar, Jensen bounds each output row below by Z(6)^(−k) exp(A), with Z the normalized single-tilt partition function. Indeed at each color the conditional row mixes products of tilts of length ≤6. Replace their fields by their conditional means given starting state and previous outputs. Thus A is a sum of predictable fields dotted with fresh Haar coordinates. For another row with exponent B, Haar expectations give EA=EB=0 and E(A−B)²≤36k by orthogonality and Haar covariance I/4. Jensen on exp(min(A,B)) gives row overlap ≥ε=Z(6)^(−k) exp(−3√k). The reverse sweep has the same estimate. Oscillation contracts by (1−ε)² for S* S, so the centered norm of S is ≤1−ε by compactness and continuity of the full sweep kernel at fixed R. Section 953 then gives ε E Var(f|R)≤2Σ e_i(f) using the restricted colors.

## 955. Transfer from two colors to a joint refresh

At fixed full exterior the two centered conditional projections onto U and V have sum of norm ≤1+r. Indeed the addition map (u,v) ↦ u+v has squared norm ≤1+r by the correlation inequality, and its product with its adjoint is the projection sum. Subtract from 2I and integrate to obtain

    (1−r₀)e_{U∪V}(f) ≤ e_U(f)+e_V(f) ≤ 2e_{U∪V}(f),   r₀=D/√12.

The upper bound follows by conditioning. This compares the six-color generator to three joint refreshes if the colors are partitioned into perpendicular pairs. It gives no estimate between different pairs.

## 956. Stationary stress test

Under the hypotheses of §949, a closing stationary gap g yields a threshold of mass π≤1/2 with relative disagreement ≤2√(2g) per step. For any fixed c>0 take m=floor(g^(−α)), k=floor(c log m), with 0<α<1/[2(1+2.61c)]. Then δ/π≤2m√(2g) and the §943 simultaneous edited error bound divided by π is at most (2+exp(2.61k))δ/π→0. Thus even logarithmic edit robustness for arbitrarily large fixed c can coexist with a closing gap on suitably chosen strips. The stationary test supplies neither the actual seam origin nor the required subexponential lower bound on mass.

## 957. Reapply the comparison to the hidden temporal fields

For T=U∪V as in §952, |T|=k, condition on the spatial remainder R. Given the remaining hidden variables, the density on T is proportional to exp(W_R(z)+h·z), with all spatial terms in W_R and two temporal staples per link, |h_i|≤2. Let F(h) be its log partition function. For a linear reading w·z the sum of the two conditional variances is ≤‖w‖²/4 by §917. Section 955 applied at fixed fields gives

    ∇²F ≤ C I,   C=1/[4(1−D/√12)].

For an independent color one can use C=1/4 directly. For fields h,h' set a=(h+h')/2, v=(h−h')/2. Under the midpoint law both log density ratios relative to that law are bounded below by −|v·(z−E_a z)|−C‖v‖²/2 by Taylor's theorem. Integrate the smaller density using Jensen and ‖v‖≤2√k. The overlap is at least

    β = exp(−2Ck−2√(Ck)).

At fixed R each row of K_T mixes these densities. Convexity of TV preserves the diameter bound 1−β. The kernel is continuous on a compact space with positive marginal density, so every nonzero centered eigenfunction has a continuous version. Oscillation contraction gives centered norm ≤1−β. Integrate over R and compare with the next posterior to get

    β E Var(p_j|R) ≤ e_T(p_j) ≤ d_j.

Consequently the summed spatial erasure variance is ≤δ exp(2Ck+2√(Ck)) for prespecified blocks of at most k links at each departure. The leading exponent per link is 0.5 for one color and at most 1.1831 for a perpendicular pair, versus 1.305 in §946. Use the smaller bound at finite k. This improvement concerns the large-k exponent for these geometries only.

In particular for k=floor(c log m) the average erasure variance is o(δ) in the sense of a vanishing upper-bound multiplier whenever c<2 for one color or c<2(1−1/√3) for a perpendicular pair. No union over adaptively selected blocks is implicit.

The outstanding issue is to control hidden field variation in directions relevant to the actual seam posterior, or prove a lower bound on renewed sweep loss on that family before n reaches order mπ/δ. The worst-case field comparison still deteriorates exponentially for extensive blocks. Neither a uniform lattice gap nor a continuum construction follows.

## Checks

Wilson-951-957.py enumerates cubic plaquettes at periods 4, 6 and 8. It checks the projection comparisons and repeated sweep inequalities using rational arithmetic in a separate six-bit hidden-variable model. Those controls do not verify the continuous Wilson estimates formally.
