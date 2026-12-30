# Yang–Mills 958–964 | What the posterior detects

19 December 2026. Continue the finite unit-coupling SU(2) Wilson strip of §§951–957. Work at clean radii. For threshold events A,B at l,b let δ=Pr(A Δ B), m=b−l, p_j=Pr(B|X_j), d_j=E(p_{j+1}−p_j)². The Markov posterior martingale gives Σ d_j≤δ. At radius j fix a prespecified block T of k links and retain spatial remainder R. Given R and the hidden path, the block law P_h has density proportional to exp(W_R(z)+h·z) against product Haar. Each temporal contribution per link has length ≤1. Write F for the log normalizer. For one color the spatial terms are linear. For two perpendicular colors §957 gives Hess F≤C I with C=1/[4(1−2/√12)].

For a slice reading g write m_h=E_h g, v_h=Var_h g, e(g)=E v_h and V(g)=E Var(g|R). Draw h,h' independently given R from its actual conditional mixing law. Then V(g)=e(g)+E(m_h−m_h')²/2. In particular e(p_j)≤d_j since the full exterior contains the next slice.

## 958. Projected field length

Interpolate h_t=h+t(h'−h). Define L as the integral from zero to one of the standard deviation under P_{h_t} of

    E_{h_t}[(h'−h)·z | g].

Differentiating the pushforward density of g gives the centered version of this conditional mean as its score. All measures have bounded positive densities relative to the same finite-volume reference, so differentiation passes through conditional integration. The square-root densities are unit vectors with speed half this standard deviation. Their affinity a is therefore at least cos(min(L,π)/2), using π here for the circle constant.

Taking inner products of the two square roots with g and subtracting the two means gives

    a |m_h−m_h'| ≤ √(1−a²)(√v_h+√v_h').

Indeed each centered reading times its own square root is orthogonal to that root. Consequently if L≤L₀<π on supported pairs, V(p_j)≤[1+2 tan²(L₀/2)]d_j. This sufficient condition has no explicit block size. Establishing it for the actual bridge is open.

## 959. Weight by the difference in predictions

Write Δ=m_h−m_h' and O for the integral of the minimum of the two densities. Integrate Δ²≤2(g−m_h)²+2(g−m_h')² against that minimum. Thus E[OΔ²]≤4e(g). When EΔ²>0 the effective overlap β=E[OΔ²]/EΔ² gives V(g)≤(1+2/β)e(g). When EΔ²=0 equality V=e holds. In particular if V(p_j)≫d_j, the contrast-weighted overlap must be small. This is a diagnostic, with no independence assumed among hidden fields on different links.

## 960. Exact leading exponent for one color

Use normalized spherical partition Z and u(s)=log Z(√s). By §917, u'(s) is half the transverse tilt variance and decreases from 1/8. Hence u is increasing, concave, and u(x+y)≤u(x)+u(y). For two product fields H,K including the spatial terms, let t maximize

    J(t)=tF(H)+(1−t)F(K)−F(tH+(1−t)K),

where here F is the sum of log Z for the total fields. Concavity applied to squared lengths and the identity for the squared length of a convex combination bound J by Σ_i u(t(1−t)|H_i−K_i|²)≤k log Z(2). For distinct fields the maximizer is interior. Under the interpolated law the log density ratio D=log(dP_H/dP_K) has mean zero and variance ≤4k by §917. With positive and negative parts D₊, D₋, the overlap is

    exp(−J) E exp(−tD₊−(1−t)D₋) ≥ Z(2)^(−k) exp(−√k).

The equal-field case is immediate. As in §957 this gives V(p_j)≤Z(2)^k exp(√k)d_j for a single departure. Section 963 removes the square-root correction in a strip sum.

## 961. Low interaction order

Suppose at fixed R, g is a sum of terms each depending on at most q links of a single color. This allows arbitrary square-integrable dependence within a term. For the two product measures P,Q let r_i=dQ_i/dP_i−1. The log second moment of 1+r_i is a second finite difference of the single-site log normalizer, bounded by |H_i−K_i|²/4≤4. Put M=exp(4)−1. Products of r_i over distinct subsets are mutually orthogonal under P. Expanding the density ratio, terms of order above q pair to zero with g. Cauchy–Schwarz gives

    V(g) ≤ [1 + ½ Σ_{s=1}^q binom(k,s) M^s] e(g).

Section 964 improves the power of k by expanding at both endpoints.

## 962. A sharp obstruction in the mixture class

Take no spatial field and a fair hidden sign S, with conditionally independent fields 2S times the same unit vector on every link. For A₀=2Σ_i z_{i,0}, the sign posterior mean is f=tanh A₀. The refreshed kernel has range spanned by 1,f since the hidden state is binary. By symmetry E[f|S]=S E f² and the centered eigenvalue is E f². Therefore

    e(f)/Var(f)=1−E f²=Z(2)^(−k) E_Haar sech(A₀).

The last expectation is between exp(−√k) and 1 by Jensen and E_Haar A₀²=k. This matches §960 in exponential rate. The same ratio holds for (1+f)/2. This is a counterexample to uniform comparison from local tilt assumptions alone. The coherent sign has not been realized under the Wilson path law.

## 963. Use both temporal sides

For l<j<b assume the inward and outward variables Z₋,Z₊ including their gauges separate given the complete slice, as in the clean Markov strip. At fixed R their joint density after integrating T is proportional to

    a(Z₋) b(Z₊) exp F(h₋+h₊).

Let D bound the absolute log cross-ratio on any rectangle of the two variables. For paired colors the mixed second derivative gives D≤4Ck because each side changes field by norm ≤2√k. For one color we can do better. Per link the two diagonal total fields are w±v and the off-diagonal fields w±v', with |v|,|v'|≤2. Either pair has sum of log normalizers between 2u(|w|²) by convexity in the field and 2u(|w|²)+2u(4) by concavity in squared length. Thus D≤2k log Z(2).

Both conditional directions contract oscillation by at most ρ=tanh(D/4). Indeed two normalized rows have likelihood ratio in [a,b] with b/a≤exp D, giving TV≤(b−1)(1−a)/(b−a)≤ρ by optimization, with identical rows trivial. The composition has centered norm ≤ρ² by oscillation on continuous eigenfunctions of the compact conditional kernel. Thus the sides have maximal correlation ≤ρ. Apply the two-projection bound of §955 to the centered reading given R. The distances squared to the two side spaces are bounded in expectation by d_{j−1}, d_j using neighboring posteriors. Hence

    (1−ρ)V(p_j) ≤ d_{j−1}+d_j.
    Σ_{l<j<b} V(p_j) ≤ (1+Z(2)^k) δ                  one color
    Σ_{l<j<b} V(p_j) ≤ (1+exp(2Ck)) δ                perpendicular pair.

In particular k=floor(c log m) with c<1/log Z(2)≈2.1545 gives a vanishing multiplier of δ for the interior average in the one-color case. This uses two adjacent clean transitions and does not cover the initial departure. It does not prove sharpness under the full Wilson constraints.

## 964. Reapply the endpoint argument to interaction order

Let r=ceil(q/2) for q≥1. For product laws P,Q form the polynomial

    A(t)=E_{⊗_i[(1−t)P_i+tQ_i]} g.

Its degree is at most q. Let a_s,b_s denote coefficients of t^s in A(t), A(1−t) respectively. In the degree 2r Bernstein basis the middle coefficient computed from either end is the same. Indeed t^s has middle coefficient c_s=binom(r,s)/binom(2r,s), by the factorial moments of a binomial variable of size 2r. Reflection fixes the middle. Thus

    A(1)−A(0)=Σ_{s=1}^r c_s(a_s−b_s).

Each a_s is the pairing of g with the sum of all order-s products of r_i in §961. For b_s reverse P,Q. Orthogonality gives

    |A(1)−A(0)| ≤ √B (√Var_P g + √Var_Q g),
    B=Σ_{s=1}^r c_s² binom(k,s) M^s.

Square, average and apply total variance. This proves V(g)≤(1+2B)e(g), with cost O_q(k^ceil(q/2)). For example q=2 costs at most 1+kM/2. The calculation works also if only the interpolated means have degree ≤2r for almost every conditional pair.

For approximants g_j of this order with E₀=Σ E|g_j−p_j|², the triangle inequality for the two conditional residual projections gives

    √(Σ V(p_j)) ≤ √E₀ + √(1+2B)(√δ+√E₀).

Thus E₀=O(δ) and k^r=o(m) suffice for average erasure variance o(δ) in the sense of a vanishing multiplier. Neither the approximation estimate nor bounded interaction order is known for the Wilson posterior. In particular the degree of the local action does not bound the order of a normalized posterior. A direct next test is to estimate the squared discrepancy between the two truncated middle coefficients for the actual posterior. Its half mean square bounds the extra contribution to the square-root variance estimate after taking a square root, by Minkowski applied to the endpoint difference. This tests only a scalar discrepancy per field pair. Volume-uniform mixing and the continuum problem remain open.

## Controls

Wilson-958-964.py checks the middle-coefficient identity on 1,640 monomials in exact arithmetic, 100 exact binary mixture affinity inequalities, and 729 floating-point collinear field rectangles. These controls do not verify the Wilson path assumptions or constitute a formal proof.
