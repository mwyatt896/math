# Yang–Mills §§1063–1069 | Variance and opposite-link error

Continuation of §§1042–1062. Same SU(2) Wilson strip, normalization, transfer argument, and inherited analytic hypotheses. The numerical checks concern lattice units. They are conditional on the preceding Bochner, tilt and compression estimates.

## 1063. Keep the conditional split

With the complement of A_k fixed, write x=|Σ Z_i|² for independent orthogonal images of tilted unit vectors in four dimensions. The companion y is fixed. Write μ=E x and M=5+20G(6b)² with G from §1065. If μ≤M−1/2 save s/2 in the conditional resolvent as before. Otherwise there are five terms because four give at most 4+12G(6b)². At the tested endpoints 10.5<M<11, hence 10<μ<11. This permits a stronger bound than projecting onto one random direction.

## 1064. Use all five vectors

Write m_i=E Z_i, S=Σm_i and C_i=Cov Z_i. Each covariance dominates vI−(v−j)eeᵀ for its tilt axis e, v=.19 and j=.12. Indeed transverse variance is at least 1/(4+2.7²/6). Axial variance is at least 1−3D−uD² for u=t² and D=(48+u)/(192+12u). This decreases through u=7.29 since the derivative of 3D+uD² has numerator (48+u)²−1152−768uD over (192+12u)², positive using D≤1/4. The endpoint is checked rationally.

Expanding x with the diagonal lengths fixed gives orthogonal linear and pair terms by independence and centering. Thus

    Var x = 4 Σ (S−m_i)ᵀ C_i (S−m_i) + 4 Σ_{i<j} tr(C_i C_j).

The first sum before the factor 4 is at least 4j(μ−5) because Σ|S−m_i|²=3|S|²+Σ|m_i|² and μ−5=|S|²−Σ|m_i|²≤4Σ|m_i|². Each trace is at least 2v²+2vj by expanding the rank-one deficits. Since |x−μ|≤15,

    15 E|x−y| ≥ E[(x−μ)(x−y)] = Var x ≥ 14.312.

This proves the conservative 0.95 bound only in the high-mean branch.

## 1065. Continued fraction estimates

For u=t² use G(t)=t/[4+u/(6+u/(8+u/(10+u/12)))]. In dimension six shift each integer denominator by two. These are upper bounds by alternating truncation of c_d=1/(d+u c_{d+2}) for the normalized mean c_d(t)t. Apply them after Jensen on the actual tilt means in §§1000,1017,1045. The code uses these bounds in the four A iterations, hidden mean, p and M. Earlier coarse F bounds are retained for the covariance and product-law estimates.

## 1066. Directional budget

The audit found that weighting the adjacent parallel choice by 1/3 would require a derivative lower bound 3w on that orientation rather than 2w. No such modification enters the reported numbers. Keep equal weights, K=3/(2b) on parallel and 3/b on perpendicular links. Each fitted curve has derivative at least 2w with w=.0014. Section 1060 applies unchanged with 0.95 in place of 0.55 for the deviation and the same separate safety factor of 0.95. The script verifies both branches for every accepted candidate.

## 1067. Reapply the estimate to the opposite-link error

In §1023 the conditional traceless contraction has coefficient c₄c₆ on wᵀMw, where here M is a traceless orthogonal matrix and w is the hidden field. The comparison coefficient is (2/3)c₄². For u=|w|²≤U=36b² write C(u)=(80+u)/(480+16u). The continued fraction gives

    2/3 ≤ c₆/c₄ = (4+u c₆)c₆ ≤ (4+U C(U))C(U) = ρ.

The lower bound follows from c₆≥c₈ and 1/c₆=6+u c₈. For the upper bound use c₆≤C(u). The derivative of (4+uC)C has numerator (80+u)²−3200−1600uC over (480+16u)², positive on [0,7.29] using C≤1/6. The relative error is therefore at most 1−2/(3ρ). Since u c₄c₆=1−4c₄≤U/(24+U), retaining the old mean-fluctuation term gives

    R = b²/24 + [1−2/(3ρ)] U/(24+U).

This replaces the squared coarse error in the opposite-link first moment. No extra derivative budget is needed.

## 1068. Normal and temporal second moments

Set B=8+U/10. For u≤U the lower bound c₄(√u)≥f(u)=1/[4+u/(6+u/B)] follows from the continued fraction. This decreasing convex function gives E c₄≥f(E u). Use a=1−f(b²(26+10A)) in §1009, and v=f(U) for the conditional temporal normal moment in §1047. Keep the marginal δ unchanged in form. The temporal root is rounded down and its monotonicity condition checked.

## 1069. Numerical separation

| β | Cells | Estimates | Cost at zero weight | Tested rate |
|---|---:|---|---:|---:|
| .443 | 120 | §1062 | 3.009875227 | unresolved |
| .443 | 120 | revised | 2.996055548 | .101 |
| .443 | 300 | revised | 2.992055896 | .140 |
| .444 | 300 | revised | 3.005286731 | unresolved |

Wilson-1063-1069.py reruns the baseline and checks the two rates by rational upper bounds on cosh. The printed acosh values are diagnostic. At fixed spatial volume apply the prior weighted covariance argument, taking the open-strip vacuum limit at fixed separation before taking the spectral rate. The estimates are uniform in the stated spatial volumes under the inherited assumptions. A failed upper bound does not locate a physical transition. The continuum construction and gap remain open. The next target is the b²/24 fluctuation term in §1067, where the global Lipschitz constant ignores the conditional tilt.
