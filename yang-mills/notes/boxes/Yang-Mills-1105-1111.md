# Yang–Mills §§1105–1111 | Volume-independent prediction by direct variance

Working analytical proof, separate from the conditional β=.443 calculation. SU(2) plaquette weight exp(β Re Tr U_p/2). Finite spatial torus with periods at least four, arbitrary finite free time strip in temporal gauge. The temporal interaction is β times the Euclidean inner product of neighboring unit quaternions. The result is at fixed lattice spacing.

## 1105. Claim and constants

Let 0<β<3/14, d=3−12β, c=(d+√(d²−4β²))/2 and r=β/c. Then c>0, 0<r<1 and d=c(1+r²). The centered stationary one-step prediction T satisfies

    Var(Tf) ≤ r² Var(f).

The proof gives the same coefficient for prediction between successive slices of a finite open strip with variances taken in their respective marginals. It covers all square-integrable slice readings and in particular the physical gauge-invariant ones. At β=0 the slices are independent. At β=1/5, r=(3−√5)/2 and the lattice rate is at least −log r. No optimality claim.

## 1106. Reconstruct the diagonal estimate

A single conditional link has density proportional to exp(tz) on S³. Use a=1−z². The positive radial generator is −a∂²+(3z−ta)∂. Differentiating a nonconstant radial eigenfunction gives the same eigenvalue for Q₂. For an angular harmonic of degree l≥1 write its radial factor as √a times v. Substitution gives Q₁ plus [l(l+1)−2]/a, where

    Q_k = −a∂² + (5z−ta)∂ + 3 + ktz.

In weight w=exp(tz)a^(3/2), B=exp(−htz), h=k/5 satisfies Q_k B/B=3+a t² h(1−h)≥3. Completing the square leaves ∫awB² |(v/B)'|² after subtracting the test quotient from the quadratic form. Smooth eigenfunctions have the regular endpoint behavior, with radial derivative bounded in the radial sector and v of order a^((l−1)/2) for angular degree l. Thus the boundary terms vanish. Compact ellipticity and angular decomposition give gap at least 3. This recovers §910 analytically.

## 1107. Strip and half-strip estimates

Let L=Σ L_i be the positive weighted Laplacian for the strip, with L_i its one-link parts. For a smooth u put x_s²=Σ_{i in s} E|∇_i u|². By the conditional gap, E|L_i u|²≥3 E|∇_i u|². For i≠j integrate by parts in i and commute its gradient past L_j. The cross term E[(L_i u)(L_j u)] equals the mixed derivative square integral plus the mixed Hessian of the negative log density paired with the two gradients. Each shared plaquette costs at most β times the product of gradient lengths since fixing the other factors leaves an orthogonal bilinear form. Each spatial link belongs to four spatial faces with three partners each. Applying twice-product ≤ sum of squares to the ordered spatial charges gives

    E|Lu|² ≥ d Σ_s x_s² − 2β Σ_s x_s x_(s+1).

This also holds with the previous slice pinned, since the boundary term changes only the linear tilt. Orient time edges away from a marked slice. Each arm contributes, after division by c, the sum of (child−r parent)² plus r² times the last square minus r² times the marked square. Empty arms contribute zero. Thus the lower bound at a marked interior slice is c(1−r²)x_s² and at an endpoint it is c x_s².

For any smooth slice observable F solve Lu=F−EF on the finite compact connected strip. Then Var F=E⟨∇F,∇u⟩≤(E|∇F|²)^(1/2)x_s. Since E|Lu|²=Var F, the slice Poincaré constants are at most 1/[c(1−r²)] and 1/c respectively. This uses distinct endpoint and interior estimates rather than the weakest bound on the whole chain.

## 1108. Conditional score and absorption

Let X,Y be consecutive slices and g(X)=E[f(Y)|X]. Given X the future is a pinned half-strip. For a tangent vector v at X, differentiating the normalized integral yields

    ∂_v g = β Cov(f(Y), Σ_i v_i·Y_i | X).

The score without β has squared slice-gradient norm at most ‖v‖² by tangent projection. The endpoint estimate bounds its conditional variance by ‖v‖²/c. Take the supremum over unit v after Cauchy, avoiding a factor for the dimension of the slice. The interior estimate and total variance now give, for A=Var g and B=Var f(Y),

    A ≤ β²/[c²(1−r²)] (B−A),  hence A≤r² B.

Smooth bounded tests suffice by compactness and L² approximation.

## 1109. Stationary passage

For centered bounded continuous readings the same bound implies the adjacent covariance estimate with factor r and both standard deviations. Move both ends to infinity at fixed spatial volume. The continuous strictly positive symmetric transfer kernel has a simple positive leading eigenvector and strictly smaller remaining spectral radii. Its powers yield the stationary two-slice limit. Passing the covariance inequality first and then using density gives the centered norm bound. No boundary convergence rate uniform in volume was used. Consequently H_d(n)≤r^(2n)G_d simultaneously for all polynomial degrees and volumes in this range. This is a finite spatial volume theorem with uniform constants. It does not construct a continuum theory.

## 1110. Next obstruction

The constant 12 pays independently for all ordered spatial partners. A spatial charge C_sp replacing 12β would suffice whenever C_sp+2β<3, provided it holds for arbitrary gradients on both free and pinned strips, preserving the diagonal contribution and all temporal cross terms. Estimates spending temporal squares or depending on unpinned exterior fields cannot simply be inserted. At β=.443 the target is C_sp<2.114. The last separate spatial cost near 2.24 does not suffice. This explains why this route is an independent check in a smaller range.

## 1111. Lean ledger

Run sh CheckWilson1097.sh in the extracted archive using Lean 4.33.0-rc1. The script discovers the Wilson modules. The included log records declarations, including helper lemmas. The earlier files are retained.

| New module | Added | Scope |
|---|---:|---|
| WilsonTotal | 4 | Finite total variance |
| WilsonMinor | 0 | Existing minorization file retained |
| WilsonAbsorb | 5 | Scalar variance absorption and iteration |
| WilsonScore | 3 | Weighted finite Cauchy and covariance |
| WilsonDerivative | 3 | Finite normalized derivative algebra given derivative identities |
| WilsonInfluence | 4 | Fixed-point and two-stage absorption |
| WilsonChain | 5 | Arbitrary finite time arms, both energy floors, final absorption and tilt sign |

The full proof above is not checked end-to-end in Lean. In particular, Haar integration, sphere spectral decomposition, derivative interchange, strip integration by parts, elliptic solvability and transfer convergence are analytical steps. Earlier backfill including the β=.443 compression and density proofs remains incomplete.
