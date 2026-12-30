# Yang–Mills 860–866 | What the linear tests miss

19 December 2026. Research derivations after §§839–859, without formal proof verification. Unit-coupling SU(2) Wilson law on even spatial tori with periods at least four. Fix one seam change and 1≤r<h on the reflected bridge. X,Y are consecutive endpoint records. Write f=q_r−E q_r, p=E[f|Y], I=E f² and D=‖f−p‖²=I_r−I_{r+1}. For a color C let H condition on Y and X outside C. T averages 1−H over six colors. All variances refer to this same law unless a control is explicitly specified.

## 860. Predict a probe after erasing its own color

Set w=HZ−E[Z|Y] for any probe Z. Orthogonal decomposition gives
    D ≥ ‖(1−H)f‖² + ⟨Hf−p,w⟩²/‖w‖².
Omit a zero denominator. The exact remainder is the squared distance of Hf−p to span(w). This works with an entire span of probes via least squares.

In the independent-Y hidden sign control of §855 a broken trace has w=μ E[S|intact group]. The retained n traces estimate S by majority with error ≤exp(−nμ²/2). The posterior squared error is at most four times this. For the sum f of 3n traces, Tf=(2/3)f−2nμ times the average posterior (meaning (2/3)f minus 2nμ multiplied by that posterior average). Thus (3/2)Tf+3nw recovers f with relative squared error O(exp(−nμ²/2)). A single probe here uses a predictor computed from many links.

## 861. Linear plaquette sector on the genuine Wilson bridge

For spatial normalized traces Z_p on X, one coefficient per unoriented plaquette, put g=Σ a_p Z_p. Then
    E Var(g|Y) ≥ 0.00648 Σ a_p².
The bound includes overlapping plaquettes. Here are the constants and conditioning argument.

A clean link conditioned on all other path variables has density proportional to exp(H·x) on S³ with |H|≤6. For any unit vector u set v=u·x. We claim E v²≤0.64. The axial second moment is maximal since tilting the absolute axial coordinate by cosh(|H|t) increases its second moment from 1/4, while the three transverse moments share the remainder. It increases with |H| by monotone likelihood ratio. At 6 the axial second moment is 1−3m(6)/6 by spherical integration by parts, with m the axial mean. The partition series at 6 has terms s_j=9^j/(j!(j+1)!) by integrating against the axial density 2√(1−t²)/π. Its logarithmic derivative is Σ(j/3)s_j / Σs_j. The first twelve terms of Σ(j/3−18/25)s_j have positive sum by exact rational arithmetic, and all remaining terms are positive. Hence m(6)>0.72.

Let S=3v−H·∇v with spherical gradient. Integration by parts gives E[Sφ]=E[∇v·∇φ], so ES=0 and E[Sv]=1−z where z=Ev². Differentiating S gives
    ES²=E[(3+H·x)(1−v²)+vH·∇v] ≤ 9(1−z)+4z−1=8−5z.
Cauchy gives Var v≥(1−z)²/(8−5z)≥0.027. The trace of the link covariance is ≥0.36 because the mean is axial with squared length ≤0.64.

Reveal everything except X links of one color. The links are conditionally independent and g is a constant plus Σ x_i·A_i, where A_i sums the weighted three-link staples at i. Thus D(g)≥0.027 Σ_{i in C} E|A_i|². To bound each unconditional E|A_i|², condition afresh on everything except the four opposite parallel links of the incident spatial squares. These four have no shared plaquette and each enters just its own staple by an orthogonal transformation. Summing their conditional trace variances gives E|A_i|²≥0.36 Σ_{p containing i}a_p². Take the maximum over colors, bounded below by their average, and count four links per square. The factor is 0.027·0.36·4/6. No joint independence across different conditioning experiments is needed.

## 862. A quadratic obstruction outside Wilson theory

Take independent copies of §855 and independent Y. Let A,B be the two averages of 3n traces, f=AB. Single-copy additive tests are orthogonal to f by centering and independence. They are also orthogonal to Tf because a synchronized color update factors over copies and preserves centering. Write A=μS_1+ξ and B=μS_2+η. At fixed μ>0, ξ,η have variance v/(3n). Keeping one orientation group in each copy replaces the fluctuations by the retained group's centered sum divided by 3n up to exponentially small posterior errors. Averaging leaves one third of each fluctuation. Therefore
    Tf=(2/3)μ(S_1η+S_2ξ)+O_L²(1/n).
For the first moment use ⟨f,Tf⟩=average ‖f−Hf‖². The dropped fluctuations have variance 2v/(9n) per copy, giving ⟨f,Tf⟩~4μ²v/(9n), ‖Tf‖²~8μ²v/(27n). The normalized moment ratio is asymptotic to 2v/(3nμ²) although D=I. This refutes a general uniform bound for the span of Tf and additive probes. It does not cover arbitrary repeated projections.

Products of k-trace averages in each copy recover fraction [(μ²+v/(3n))/(μ²+v/k)]² by independence. Products of posterior probes from §860 give another test. Center every product given Y when Y is informative.

## 863. Nonlinear block estimate

For k links B and Z=X outside B,
    D ≥ sech²(k) E Var(f|Z).
At fixed Z, apart from factors depending only on X or only on Y, changing the block changes k terms of the outgoing temporal action by at most 2k in total absolute value. Integrating the temporal gauges preserves the ratio bounds exp(±2k). The joint density cross-ratio is bounded by exp(4k). Thus both conditional kernels have TV diameter ≤tanh k by §854. Their composition contracts oscillation by tanh² k. On the block marginal it is compact positive self-adjoint with continuous kernel, and every nonzero eigenfunction has a continuous version. The centered eigenvalues are therefore ≤tanh² k. This bounds the variance predicted by Y at fixed Z. Average and use D≥E Var(f|Y,Z). The complement can still predict almost all of f.

## 864. Pair selection rule and seam simplification

In §841 remove all straight terms before adding crossed ones. Within either phase the seam factors over the two route pairs and clean propagation respects this factorization. The unchanged pair cancels from q_r. Flip the center on a dual spatial cut in both endpoints of the active pair, propagating the flip through the interior slices. Spatial plaquettes and retained temporal interactions are invariant. The bridge law is invariant when the same change is made at Y. Therefore loop tests of winding parities α,β at the endpoints have zero correlation with f unless α=β in F₂³. This applies to tests centered given Y by equivariance. Matched nonzero winding is allowed. Symmetry alone neither proves these modes occur nor makes them orthogonal to all contractible loops under the interacting law.

There is also an exact deletion rule. If retained temporal edges on a route form a forest in the spatial vertex graph, integrate the temporal gauge at a leaf. Its sole edge contributes the constant Haar average of exp(Re g) by invariance. Iterate until empty. Hence take a spanning tree last in removals and first in additions. Each of those tree changes has constant q_r and zero angle. With V vertices, at most 4(N−V+1) changes need estimates, where N=3V. This reduces the count by a constant factor only.

## 865. Polynomial probes with controlled additive error

After pair cancellation write d=2N active endpoint links. The last inward clean crossing gives q_r(X)=∫U exp(Σ X_i·H_i)dπ / ∫exp(Σ X_i·H_i)dπ with π independent of X, |H_i|=1, U in [exp(−1),e]. The endpoint spatial weights cancel. Extend quaternions to real cubes. With one coordinate complex in the Bernstein ellipse of parameter 2, imaginary part ≤3/4, the denominator has real part at least cos(3/4) times the integral of the absolute weight. Hence |q|≤e/cos(3/4). Substituting z=(w+w⁻¹)/2 and bounding Laurent coefficients at |w|=2 gives degree-m Chebyshev truncation error ≤2e·2^(−m)/cos(3/4).

In each of 4d coordinates take the average of Chebyshev partial sums of orders m through 2m−1. This equals twice the Fejér average of the first 2m sums minus that of the first m, of norm ≤3 by positivity and normalization of the squared geometric-sum Fejér kernel. It reproduces degree m. Single-coordinate error is at most four times the truncation error. Telescope over coordinates with norm growth 3 per preceding operator. A polynomial of total degree ≤8dm has uniform error ≤4e·3^(4d)·2^(−m)/cos(3/4). Centering given Y is a contraction after subtracting the prediction. Thus squared error bounds missed loss in absolute units. Degree O(N²+N log(1/ε)) suffices for additive ε in (0,1). The number of coefficients may be enormous. No relative or sparse guarantee follows.

## 866. Transfer the linear estimate to a nonlinear reading

For any centered plaquette sum g approximating f, the reverse triangle inequality for 1−E[·|Y] gives
    √D ≥ max(0, √0.00648 ‖a‖₂ − ‖f−g‖₂).
This gives a sufficient condition directly on the Wilson q_r. More generally pick a color H and let W be the span of HZ−E[Z|Y] for linear, product and matched winding probes Z. Then
    D = ‖(1−H)f‖² + ‖Proj_W(Hf−p)‖² + dist(Hf−p,W)².
A fraction η of I in the first two terms on βN radii per active seam gives liminf Δ≥−β log(1−η)/c via §851. The unresolved issue is a uniform overlap or approximation estimate for q_r. The finite convergence of §865 does not establish it.

## Exact checks

Wilson-860-866.py checks the spherical series inequality and eight two-copy sign models. Each copy has three groups of n signs, conditionally independent of mean tS given a fair sign S. A synchronized projection retains the same group index in both copies. Enumeration uses symmetry and squares single-copy inner products by independence. For n=12,t=3/4 the moment ratio, product of retained means and product of posterior probes certify respectively 4.99192%, 92.04873% and 95.66104%. Each posterior reads 12 signs. This tests the mechanism outside the Wilson model. No physical mass gap or continuum construction is established.
