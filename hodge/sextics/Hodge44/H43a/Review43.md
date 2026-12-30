# Internal check of the direct quadric argument

> **Work in progress** · [Research overview](../../../README.md) · [Verification scope](../../../CHECKS.md)

I find the direct argument consistent, including its sign, with the conventions in Hodge42/Links42.md. Here are details to make the movement and duality steps explicit. This is a mathematical review, not a Lean replay.

## Normalization at a cap

Use the homogeneous representative in a fixed affine frame. Since dF and df are nonzero and proportional at the singular point, the implicit function theorem gives f=h(x,t)(t−g(x)), t=F, with h(0,0)=λ. On X, f=−h(x,0)g(x) is Morse, hence g is Morse. Apply the Morse lemma to g with the specified factor κ=−1/λ. Then the quadratic part of f on X is q, although the full restriction need not equal q. The further change x ↦ x sqrt(h(x,0)/λ) makes it exactly q and is tangent to the identity. Consequently the Jacobian and generator comparison with Links42 is unchanged. For the generator, the radial retraction of this near-identity image of the plane link is homotopic to the original by shrinking the chart. The normal ordering dt followed by four dx factors agrees with the order dx followed by dt.

## A chain-level repair for moving the exterior tube

Use the relative homology Thom isomorphism H₆(P⁵,P⁵ minus X) ≅ H₄(X) with the positive complex normal disk first. Its connecting homomorphism gives the tube. This avoids needing a global complex scalar F, a global normal framing or a smooth representative of the full cycle.

Represent the exterior relative cycle by piecewise smooth simplices with the specified boundary after collar correction. On that compact smooth part of Y, the complex map of normal lines N(Y/Q) → N(X/P⁵)|Y is an isomorphism. Use a small disk bundle in Q over the exterior. On the plane caps use the local normal disks with x fixed. On a plane link use the displayed shell of Quadric43 with t ranging over the whole disk including zero. The two end disks have the same central point and normal coordinate t. The end at s=1 is a family of disks in Q. The formula on the plane link itself need not specify a tubular neighborhood at every point of the surrounding collar.

For an explicit extension, on the collar of the smooth quadric cone use its base point x₀ with q(x₀)=0 and set

    x=x₀ + t conjugate(x₀)/(2κ |x₀|²).

It has q(x)=t/κ, with the exact required restriction at x₀=Rl. This defines tubular data by the inverse function theorem after shrinking radii. Interpolate on a smaller overlap to any exterior disk family in Q using a Riemannian exponential chart in Q centered at the base point. Identify disk parameters by the normal line isomorphism first. Normal derivatives then agree, so interpolation still has nonzero normal derivative and no other zero of F on each disk for uniformly small radii by compactness. Vary radii with a collar cutoff if needed.

In the relative six-chain, the cap disks carry product orientation disk then cap. The exterior disks carry disk then exterior. The connecting piece carries disk then increasing s then link. Its ends are end minus start, exactly canceling the two disk seams. To compute its Thom image one may cut by t=0 in the chart. The shell zero locus [0,1] times link projects onto the link, contributing only a collapsed prism. Equivalently insert that constant prism into the original base cycle and pull the normal disk bundle back to the resulting parametrized chain. The map from each disk to the ambient normal coordinate has local degree +1. By naturality of the Thom class its image is the original cycle with a degenerate collar, hence the original homology class. Passing to the relative boundary gives the five-chain in the complement with normal circle first. Its shell boundary is minus the end circle bundle plus the start circle bundle. The cap boundary is minus the start and the exterior boundary plus the end. This also verifies the Stokes sign independently of the Cayley calculation.

## Integral and scaling

At positive w the link parametrization on q=w has real and imaginary parts (R+w/(4R))a and (R−w/(4R))J₀a. Real-direction projection has degree +1. With dq first the Gelfand–Leray integral on the resulting three-cycle is π²w by the real ball volume derivative. Restricting dx₁∧⋯∧dx₄ to the family gives the same coefficient of dw, which is polynomial in w by the explicit parametrization. Thus the oriented s integral at fixed t is π²t²/(2κ²). No derivative of x with respect to t affects dt∧dx. In scaling the shell, take R=εR₀ and the circle radius ε²δ with δ small. The collar extension can use this prescribed radius at the inner boundary and taper to arbitrarily small positive radii elsewhere. The shell remains in the specified chart, the pullback of dt∧dx/t³ is independent of ε, and uniform convergence of the multiplier suffices. The cap contribution is zero because x lies in a complex two-plane. The exterior contribution is zero by dimension in Q. The final normalized coefficient π²Jλ²/2 agrees with the Cayley factor π³(2iJ)/(2·2πi).

For the ordinary block in Q use just the s=1 boundary family, with x depending on t. There dx contributes π²t dt/κ² after integrating over the link. Multiply by HJ/(λt²) at leading order and divide the circle integral by 2πi. This gives π²JλH. One may shrink the link and t-circle together because the link stays homologous in the punctured local cone, and its normal transfer in Q stays homologous in Q minus Y. This argument works for complex κ.

## Cohomology audit

All indices match the dimension four of the blowup M and dimension three of Z. From

    0 → K_M+D → K_M+2D → K_Z+D → 0

in additive line bundle notation, the positive-degree groups of K_Z+D agree with those of K_M+2D, giving h¹=δ₈ and h²=0. Serre duality on Z reverses these in degrees two and one of O_Z(−D). From the structure sheaf restriction sequence H²(O_Z)=0 because H²(O_M)=0 and H³(O_M(−D)) is dual to H¹(K_M+D)=0. The differential of the point blowup has cokernel on each exceptional space the universal quotient bundle, with no thicker support, as the three transverse columns in a point chart reduce to multiplication by the exceptional parameter after clearing the first column. Twisting the quotient by O(−1) kills its entire cohomology. The pullback term twisted by E has the same cohomology as T_Q(2) by the exceptional restriction sequence. The normal sequence on Q twisted by two needs surjectivity onto quartics on Q from cubics times the six linear derivatives. Smoothness of the quadric is essential here.

Hence restriction gives h¹(Ω¹_M|Z)=1+N, h²(Ω¹_M|Z)=0, and the conormal sequence gives h¹(Ω¹_Z)=1+N+δ₈. Hodge symmetry gives b₂=h¹(Ω¹_Z). To check independence of the exceptional surface classes on Z, each normal line bundle is O(−1,−1) on its quadric and pairs as −1 with either ruling. Distinct exceptional surfaces are disjoint. The relative homology sequence for the contraction identifies H₄(Y) with their quotient in H₄(Z), because their H₃ vanishes. The exponential sequence followed by projective algebraization supplies divisor classes on Z. Pushing forward yields algebraic homology classes, possibly differences of effective cycles.

No part of this check establishes the node census or identifies the invariant primitive detector. Those remain separate inputs.
