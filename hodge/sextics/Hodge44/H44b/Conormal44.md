# The restriction map for nodal cuts by a smooth hypersurface

> **Work in progress** · [Research overview](../../../README.md) · [Verification scope](../../../CHECKS.md)

**Hodge 44, branch 2 · 20 December 2026 · Written argument for review**

The calculation below uses coherent sheaf cohomology. It replaces the local tube integrals in Hodge 43 as a way to prove a nonzero restriction. The main point is the **map** from a polynomial class to the quotient of nodal data. A dimension formula for the quotient would leave that map undetermined.

## 1. Statement and normalization

Work over the complex numbers. Let $V=\mathbb P^5$, and let $X=(F=0)$ and $Q=(f=0)$ be smooth hypersurfaces of respective positive degrees $d,a$. Suppose $Y=X\cap Q$ is a proper complete intersection with only isolated ordinary double points, with reduced set $\Sigma$. The empty set is allowed. Let $\pi:M=\operatorname{Bl}_\Sigma Q\to Q$, let $E$ be the sum of the exceptional divisors, $Z$ the strict transform of $Y$, $B=E\cap Z$, $g:Z\to X$, and $q:Z\to Q$. The hyperplane pullback is $H$. Write $S_j=H^0(V,\mathcal O_V(j))$, zero if $j<0$. We use the integers

$$
 c=a+d-6,\qquad k=a+2d-6,\qquad \ell=2a+d-6,\qquad m=3d-6.
$$

At a node, the nonzero linear forms $df$ and $dF$ on the tangent space of $V$ are proportional. Write $df=\lambda_p\,dF$. Intrinsically $\lambda_p$ belongs to the nonzero elements of $\mathcal O_V(a-d)_p$, with subscripts here denoting fibers. Put

$$
 U=\bigoplus_{p\in\Sigma}\mathcal O_V(k)_p,\qquad
 C=\frac{U}{\operatorname{ev}_\Sigma S_k+
                     \lambda^{-1}\operatorname{ev}_\Sigma S_\ell}.
 \tag{1}
$$

Let $\chi(P)$ be the double conormal boundary on $X$ defined below. Write $\mathcal A\subset H^1(Z,\Omega^1_Z)$ for the span of the first Chern classes of $H|_Z$ and the components $B_p$ of $B$. The orthogonal complement is taken using Serre duality on $Z$.

**Claim.** There is an isomorphism $\Phi:C\to\mathcal A^\perp\subset H^2(Z,\Omega^2_Z)$ such that

$$
 \boxed{\quad g^*\chi(P)=\Phi\big([(\lambda_p P(p))_{p\in\Sigma}]\big),
                 \qquad P\in S_m.\quad}
 \tag{2}
$$

Here $g^*$ includes the differential map on forms. We use the same adjunction convention throughout. This determines the sign of (2). Changing a convention consistently changes at most a common sign. The class $\chi(P)$ ranges over the primitive $H^2(X,\Omega^2_X)$ and its parameter space is the Jacobian quotient in degree $m$. Formula (2) specifies the image of this space inside $C$, without assuming every element of $C$ is so obtained.

For clarity, the maps indexed by degree in (1) evaluate sections in their indicated line bundles. In a simultaneous homogeneous rescaling at one node by $r$, the coordinates of $P,\lambda,\lambda P,G_k,\lambda^{-1}G_\ell$ change by the factors $r^m,r^{a-d},r^k,r^k,r^k$. A dual functional must change by the inverse factor. In particular changing the evaluation frame cannot create a new obstruction.

## 2. Exterior sequences and exceptional divisibility

Write $L=dH$ and $D=L-2E$ on $M$. The conormal sequence of $X$ and two of its exterior powers, twisted appropriately, give

$$
\begin{aligned}
 0&\longrightarrow\Omega^3_X(d)
  \xrightarrow{dF\wedge}\Omega^4_V(2d)|_X
  \longrightarrow K_X(2d)\longrightarrow0, &&(X_1)\\
 0&\longrightarrow\Omega^2_X
  \xrightarrow{dF\wedge}\Omega^3_V(d)|_X
  \longrightarrow\Omega^3_X(d)\longrightarrow0. &&(X_2)
\end{aligned}
$$

The arrows labeled by exterior product use any local lift of the form on $X$ to the ambient space. The wedge kills the ambiguity. Fix an identification $K_V=\mathcal O_V(-6)$, or equivalently a nowhere vanishing section $\Omega$ of $K_V(6)$. The convention for adjunction sends a form on the divisor to its normal differential wedged **first** with a lift. Thus $K_X(2d)=\mathcal O_X(m)$, with $P$ represented by a local four-form $\gamma$ satisfying $dF\wedge\gamma=P\Omega$ along $X$. Define $\chi(P)$ by the connecting maps for $X_1$ followed by $X_2$, starting with $P|_X$.

Let $e$ be the canonical section of $\mathcal O_M(E)$. We have $\pi^*(F|_Q)=e^2s$ with $s$ defining $Z$ in $\mathcal O_M(D)$. Indeed the order is two at every center. In a point blowup chart the strict equation along the exceptional divisor is the projectivized nondegenerate tangent quadric. It is smooth. Thus $Z$ is smooth, $B$ is a reduced effective Cartier divisor on $Z$, and each $B_p$ is a smooth quadric surface. In particular $H^0(B,\mathcal O_B(kH))=U$. Differentiation in any local trivialization gives

$$
 d(\pi^*F)|_Z=e^2\,ds|_Z.
 \tag{3}
$$

On the zero locus the terms differentiating a change of trivialization vanish. This identity concerns the ambient differentials restricted to $Z$, before taking their image in $\Omega^1_Z$.

The point blowup admits natural maps

$$
 \rho_j:\pi^*\Omega^j_Q\longrightarrow\Omega^j_M(-(j-1)E),\qquad
 \eta\longmapsto \pi^*\eta/e^{j-1}\qquad (j\ge1).
 \tag{4}
$$

For a proof use étale coordinates in which the blowup chart has coordinates $r,u_2,u_3,u_4$, with the four original coordinates $r,ru_2,ru_3,ru_4$. An exterior product of $j$ differentials has at most one term $dr$ in each nonzero summand, leaving at least $j-1$ factors $r$. The divisions in (4) factor the ordinary pullback through a subsheaf, hence glue uniquely. In degree four the coordinate determinant is $r^3$ up to the ordering of coordinates. Thus $\rho_4$ is an isomorphism, and we use it to identify $K_M(-3E)$ with $\pi^*K_Q$. There is no choice of an independent volume at each node.

Adjunction gives

$$
 K_Q=(a-6)H,\qquad K_M=(a-6)H+3E,\qquad
 K_Z=(cH+E)|_Z,\qquad K_Z(D)=(kH-E)|_Z.
$$

A line bundle on $M$ written on $Z$ denotes its restriction. On the resolved section use

$$
\begin{aligned}
 0&\longrightarrow K_Z(D)
 \xrightarrow{\ e\ }\mathcal O_Z(kH)
 \longrightarrow\mathcal O_B(kH)\longrightarrow0, &&(Z_1)\\
 0&\longrightarrow\Omega^2_Z
 \xrightarrow{ds\wedge}\Omega^3_M(D)|_Z
 \longrightarrow K_Z(D)\longrightarrow0. &&(Z_2)
\end{aligned}
$$

The first injection uses $K_Z(D)\simeq K_M(2D)|_Z$ by $ds\wedge$, followed by multiplication by $e$ and the isomorphism from $\rho_4$. Denote the connecting maps by $\partial_1:U\to H^1(Z,K_Z(D))$ and $\partial_2:H^1(Z,K_Z(D))\to H^2(Z,\Omega^2_Z)$.

## 3. The two commuting diagrams

Pull $X_i$ back as locally free sequences along $g$, then map to $Z_i$. Pullback is exact on these sequences because their quotients are locally free. For clarity, the next table lists the three vertical arrows in order.

| Diagram | Left vertical arrow | Middle vertical arrow | Right vertical arrow |
|---|---|---|---|
| $g^*X_2\to Z_2$ | $g^*\Omega^2_X\to\Omega^2_Z$ by ordinary pullback | Restrict the ambient three-form to $Q$, then apply $\rho_3$ on $Z$ | The induced map $\psi:g^*\Omega^3_X(d)\to K_Z(D)$ |
| $g^*X_1\to Z_1$ | The **same** $\psi$ | Restrict the ambient four-form to $Q$, apply $\rho_4$, then identify with $\mathcal O_Z(kH)$ | Restrict to $B$ and multiply by $\lambda$ |

The middle arrows are defined on restrictions of ambient bundles, so lifts on the total ambient space are only a device for verifying the formulas. The operations of dividing out exceptional factors occur on $M$ before restricting those bundle maps to $Z$.

In the second exterior sequence let $\eta$ be a local ambient lift of a two-form on $X$. After division by $e^2$, the pullback of $dF\wedge\eta$ is $ds\wedge\pi^*(\eta|_Q)$ along $Z$, by (3). This is precisely the image of the ordinary pullback of the two-form on $Z$. Hence the left square commutes, and the induced quotient map $\psi$ exists. In local terms it sends a lifted three-form $\alpha$ to the tangential image of $\pi^*(\alpha|_Q)/e^2$ on $Z$. Changing the lift by $dF\wedge\eta$ adds a multiple of $ds$ and has zero tangential image.

For the first exterior sequence, the left square is the calculation

$$
 \frac{\pi^*((dF\wedge\alpha)|_Q)}{e^3}\Big|_Z
 =e\,ds\wedge\frac{\pi^*(\alpha|_Q)}{e^2}\Big|_Z .
 \tag{5}
$$

Although the displayed expressions use fractions, all terms extend as sections of the indicated bundles by (4). The equation follows on the dense open $Z\setminus B$, hence also on $Z$ by local freeness and the Cartier property. It uses exactly $\psi$ from the preceding diagram.

The right square requires the actual local multiplier. For $\gamma$ representing $P$ as above, at $p\in\Sigma$ we have

$$
 df\wedge\gamma(p)=\lambda_p P(p)\Omega(p).
 \tag{6}
$$

By adjunction on $Q$ this gives the coefficient of $\gamma|_Q$ in $K_Q(2d)_p$. The map $\rho_4$ identifies $K_M(2L-3E)$ with its pullback from $Q$, so this coefficient is unchanged along the whole $B_p$. A lift differing by $dF\wedge\alpha$ changes the middle term by a multiple of $e$ by (5). Thus (6) determines the map on the quotient and proves the right square. No Hessian determinant or chart-dependent unit enters.

The two connecting maps commute with the pullback of locally free exact sequences and the two displayed diagram maps. One direct justification uses an affine cover of $X$ with local splittings and an affine refinement of its inverse image on $Z$. The differences of lifts defining connecting maps pull back to the corresponding differences on the refinement. The same argument works for the next degree. Both varieties are separated, so these covers and their finite intersections compute coherent cohomology. It follows that

$$
 g^*\chi(P)=\partial_2\partial_1\big((\lambda_pP(p))_{p\in\Sigma}\big).
 \tag{7}
$$

Only this segment of the argument determines **which** vector the class produces. The remaining segments determine exactly when that vector is killed.

## 4. Computing the full kernel

We prove the double-boundary kernel in (1) for **all** $a,d$ in the statement. Keeping the second block is essential in general.

### 4.1. The first boundary

For every integer $b$, the groups $H^i(Q,\mathcal O_Q(b))$ vanish for $1\le i\le3$ by the hypersurface exact sequence and projective-space cohomology. These vanishings also hold on $X$. Pullbacks of vector bundles from $Q$ have the same cohomology on $M$. Indeed $\pi_*\mathcal O_M=\mathcal O_Q$ by normality. For the higher direct images of $\mathcal O_M$, start with relative Serre vanishing for $\mathcal O_M(-nE)$ for large $n$ and descend to $n=0$ using the exceptional restrictions $\mathcal O_{\mathbb P^3}(n)$, which have no higher cohomology for $n\ge0$. Apply the projection formula and Leray. The twists $bH+jE$ for $j=1,2$ have the same cohomology as $bH$ by the acyclic exceptional restrictions $\mathcal O_{\mathbb P^3}(-1)$ and $\mathcal O_{\mathbb P^3}(-2)$.

Since $kH-D=cH+2E$, both $H^1$ and $H^2$ of this last bundle on $M$ vanish. Consequently

$$
 H^0(M,\mathcal O_M(kH))\twoheadrightarrow H^0(Z,\mathcal O_Z(kH)),
 \qquad H^1(Z,\mathcal O_Z(kH))=0 .
$$

Restriction from $S_k$ to $Q$ is surjective. The long exact sequence for $Z_1$ now gives a surjection $\partial_1$ with kernel exactly $\operatorname{ev}_\Sigma S_k$.

### 4.2. The source of the second kernel

Write $A_M=\Omega^3_M(D)=T_M(K_M+D)=T_M(cH+E)$. The map
$$
 \sigma:\pi^*T_Q(c)\simeq\pi^*\Omega^3_Q(d)
             \xrightarrow{\rho_3} A_M
$$
induces an isomorphism on cohomology. To verify this, use the differential of the blowup. In the point chart, subtracting a multiple of its first row from each remaining row yields the diagonal entries $1,r,r,r$. The cokernel of $T_M\to\pi^*T_Q$ is supported scheme-theoretically on $E$. On each exceptional $\mathbb P(T_pQ)$ the image of the fiber map is the tautological line, so that cokernel is the universal rank-three quotient $\mathcal R_p$. Twisting by $cH+E$ makes the cokernel acyclic since $\mathcal R_p(-1)$ has the resolution
$$
 0\to\mathcal O_{\mathbb P^3}(-2)\to
        T_pQ\otimes\mathcal O_{\mathbb P^3}(-1)\to\mathcal R_p(-1)\to0 .
$$
The fixed fiber of $\mathcal O_Q(c)$ is immaterial here. The composite
$$
 \pi^*T_Q(c)\xrightarrow{\sigma} A_M
  \xrightarrow{d\pi}\pi^*T_Q(c)(E)
$$
is multiplication by $e$. In contraction coordinates, pullback of the four-form contributes $e^3$ and dividing the three-form by $e^2$ leaves one $e$. The identity holds off $E$ and extends over $M$. Multiplication by $e$ induces an isomorphism in cohomology by the acyclic exceptional quotient. The same is true of $d\pi$, proving the assertion about $\sigma$.

We also need $H^2(M,\Omega^3_M)=0$. Its Serre dual is $H^2(M,\Omega^1_M)$. The differential sequence
$$
 0\to\pi^*\Omega^1_Q\to\Omega^1_M\to
       \bigoplus_p\Omega^1_{E_p}\to0
$$
follows in the same chart by taking the quotient by $dr,r\,du_i$, with the last terms supported on $E_p$. The two outer $H^2$ groups vanish by the conormal sequence on $Q$, the Euler sequence and projective-space cohomology. This proves the desired vanishing. The restriction sequence of $A_M$ with kernel $\Omega^3_M$ now gives
$$
 H^1(Q,T_Q(c))\ \twoheadrightarrow\ H^1(Z,A_M|_Z).
 \tag{8}
$$
Here and below the map is pullback followed by $\sigma$ and restriction. In particular no cohomological surjectivity of $q^*$ alone is required.

### 4.3. A third diagram determines the extra block

Use the twisted normal sequence on $Q$,
$$
 0\to T_Q(c)\to T_V(c)|_Q\xrightarrow{df}\mathcal O_Q(\ell)\to0.
 \tag{9}
$$
The middle $H^1,H^2$ vanish by the Euler sequence and the line-bundle vanishings in §4.1. Thus $S_\ell$ maps onto $H^1(Q,T_Q(c))$ by restriction and the connecting map, and $H^2(Q,T_Q(c))=0$.

After pullback to $Z$, map (9) to $Z_1$ using
$$
 v\longmapsto dF(v)/e,\qquad
 w\longmapsto dF(w),\qquad
 h\longmapsto(\lambda_p^{-1}h|_{B_p})_p
 \tag{10}
$$
in the three positions. The differential $dF$ is well-defined on $X$ with values in its normal line, hence along $Z$. On $B$ it kills $q^*T_Q$ by tangency at the nodes. The left division is therefore regular because $B$ is a reduced Cartier divisor. The right square commutes by $dF=\lambda_p^{-1}df$ there. Degrees agree by $c+d=k$ and $\ell+d-a=k$.

The left map in (10) equals $q^*T_Q(c)\to A_M|_Z\to K_Z(D)$ via $\sigma$ and the quotient in $Z_2$. For a local $v$, contraction with the volume form on $Q$ gives its three-form. In the pulled-back volume frame, the identity
$$
 dF\wedge\iota_v\omega_Q=dF(v)\omega_Q
$$
and (5) identify $e$ times the claimed quotient with $dF(v)$. Cancellation is valid on $Z$ since $B$ is Cartier. This proves the equality of maps, even on $B$ where the original differential calculation alone would give zero on both sides.

By the surjectivity in (8) and (9), naturality of connecting maps in (10), and exactness for $Z_2$,
$$
 \ker\partial_2
 =\operatorname{im}\!\left(H^1(Z,A_M|_Z)\to H^1(Z,K_Z(D))\right)
 =\partial_1\!\left(\lambda^{-1}\operatorname{ev}_\Sigma S_\ell\right).
$$
Combining with §4.1 gives
$$
 \ker(\partial_2\partial_1)
   =\operatorname{ev}_\Sigma S_k+\lambda^{-1}\operatorname{ev}_\Sigma S_\ell .
 \tag{11}
$$
No independence of these two blocks is assumed.

### 4.4. The image

Because $\partial_1$ is onto, the image of the composite is the image of $\partial_2$. By exactness of $Z_2$ and Serre duality this is the annihilator of
$$
 H^1(Z,\Omega^1_M|_Z)\longrightarrow H^1(Z,\Omega^1_Z).
$$
The underlying sheaf map is ordinary restriction of one-forms, dual to the left arrow of $Z_2$ under wedge pairing. Restriction from $H^1(M,\Omega^1_M)$ onto the source is surjective because the obstruction $H^2(M,\Omega^1_M(-D))$ is dual to $H^2(M,A_M)=H^2(Q,T_Q(c))=0$. By the differential sequence in §4.2, $H^1(M,\Omega^1_M)$ is spanned by $H$ and the $E_p$. Indeed $H^1(Q,\Omega^1_Q)=\mathbb C H$ by the Euler and conormal sequences, and the restriction of $E_p$ to itself is the negative hyperplane class. This identifies the annihilator with $\mathcal A^\perp$, proving the isomorphism in (2). The classes spanning $\mathcal A$ are independent by intersection with a ruling in each $B_p$ and by $H^3|_Z=ad>0$.

## 5. The input on $X$ and the return to algebraic cycles

We give the primitive parameter identification to avoid relying on a period normalization. Put $R(F)=S/(\partial_0F,\ldots,\partial_5F)$, where $S$ is the homogeneous polynomial ring. The Euler sequence on $X$ for $T_V(b)|_X$ and the line-bundle vanishings give $H^i(X,T_V(b)|_X)=0$ for $i=1,2$, all integers $b$. Since $\Omega^4_V(2d)=T_V(2d-6)$, the first boundary in $X_1$ induces an isomorphism
$$
 R(F)_m\simeq H^1(X,\Omega_X^3(d)).
$$
Indeed the global sections of the middle bundle come from six polynomial coefficients of degree $2d-5$ by the Euler sequence. The map is contraction against $dF$ in the chosen adjunction frame. The kernel from restricting degree-$m$ polynomials to $X$ consists of multiples of $F$, which are already in the Jacobian ideal by the homogeneous Euler identity.

For $X_2$ we have $H^1(X,\Omega^3_V(d)|_X)=0$ by the exterior Euler sequence
$$
 0\to T_V(d-6)|_X\to \mathcal O_X(d-4)^{15}
  \to \bigwedge^2 T_V(d-6)|_X\to0,
$$
where the last term means $(\bigwedge^2 T_V)\otimes\mathcal O_V(d-6)$ restricted to $X$. Thus the second boundary is injective. Its image is the annihilator under Serre duality of the restriction $H^2(X,\Omega^2_V|_X)\to H^2(X,\Omega^2_X)$. The source is one-dimensional by two steps of the cotangent Euler sequence on $X$, and the image contains $h^2$ for $h=H|_X$, since the hyperplane class comes from $V$ and $h^4=d$. Hence the image of the boundary is the primitive part. This also follows from weak Lefschetz and duality, which identify primitivity in middle degree with orthogonality to $h^2$.

As an independent consistency test, if $P=\sum_i A_i\partial_iF$, the equality $df=\lambda dF$ at each singular point gives
$$
 \lambda P=\sum_i A_i\partial_i f\quad\text{on }\Sigma.
$$
The right side is a degree-$k$ evaluation and lies in the first block of (1). The formula descends to the Jacobian quotient already before the second block is imposed.

To turn a nonzero restriction into a cycle, note first that $H^2(Z,\mathcal O_Z)=0$. The obstruction from the restriction sequence on $M$ lies in $H^3(M,\mathcal O_M(-D))$, dual to $H^1(M,cH+E)=0$, and $H^2(M,\mathcal O_M)=0$. By Hodge decomposition and Lefschetz $(1,1)$, divisor classes over $\mathbb Q$ span $H^1(Z,\Omega^1_Z)$ over $\mathbb C$. Thus if (2) is nonzero, a rational divisor class $A$ pairs nontrivially with it. The class
$$
 A_0=A-\frac{A\cdot H^2}{ad}H
$$
still pairs nontrivially by §4.4. Its pushforward is a rational algebraic cycle on $X$ with primitive class, and the projection formula gives a nonzero pairing with $\chi(P)$. These statements use the ordinary compatibility of Dolbeault and singular cohomology on smooth projective complex varieties. No rationality of $\chi(P)$ itself is required. In particular if a finite automorphism group preserving $h$ fixes $\chi(P)$, the group average of that pushforward retains the same nonzero pairing. The group need not stabilize $Q$.

## 6. Application and limits

For $d=6,a=2$, the tuple $(c,k,\ell,m)$ is $(2,8,4,12)$. Every quartic $G$ is $\sum f_i B_i$ for cubic $B_i$, since the partials of the smooth quadric span the linear forms. Hence $\lambda^{-1}G=\sum F_i B_i$ on $\Sigma$ is already an octic evaluation. Formula (1) reduces to ordinary octic evaluation, and $\partial_2$ is injective. For the special Dwork sextic, use the representative $P=W^2$ and normalized values of Hodge 43. Subject to its independent node and averaging calculation, the functional
$$
 T_8=-45A_2+5A_4+\tfrac19 A_6
$$
kills the ordinary octic image and takes value $-5/567$ on $\lambda W^2$. This proves a nonzero restriction by (2) and yields a nonzero invariant primitive rational algebraic class by §5. The invariant dimension bound and the reduction of the complementary motive are separate steps. No exact rank of the evaluation matrix is needed for this implication.

For arbitrary $a,d$, one sufficient condition for the extra block to be redundant is $R(f)_\ell=0$, by the same partial-derivative argument. This includes smooth auxiliary hyperplanes and quadrics. A nonzero $R(f)_\ell$ alone does not establish that the second block enlarges the first. Its evaluations must be tested modulo the first block. On interchanging $X,Q$, the two blocks exchange places after scaling the rows by $\lambda$. Their combined dimension is unchanged, as required for a quotient attached to the section.

The argument requires a smooth auxiliary fourfold throughout, and the point blowup must have smooth strict transform with reduced exceptional quadrics. It does not apply as written to an auxiliary hypersurface smooth only at the nodes, a nonisolated singular locus, higher multiplicities or arbitrary smooth projective varieties. Neither the existence of a detecting section on every fourfold nor a degree bound follows. Even on a fixed $X$, the row quotient for a single cut can vanish or its restriction map can miss a required class. Discovery of a successful cut is a separate question. Production of equations for the detecting divisor is also separate.

## 7. Audit notes and references

- The proof uses $dF\wedge$ and $ds\wedge$ with the normal differential first, together with the canonical section of $E$. Replacing the identification of $K_M(-3E)$ by unrelated coordinates on each exceptional fiber would destroy (6). Evaluating a derivative of $F$ on the ambient space independently of a local frame is justified only along $X$, where $F=0$.
- The first kernel is an equality because of the global lifting in §4.1. The second kernel is an equality because of **both** surjections (8) and (9) and the specific diagram (10). A dimension count would not determine the second kernel. The argument checks the map on all polynomial inputs, with no assertion that every possible output is attained.
- The sheaf arguments above are written mathematics. The finite algebra checks in other branches do not formalize the exactness, bundle morphisms, cohomology, duality or Hodge comparison used here.
- General background includes the Stacks Project on [conormal sequences](https://stacks.math.columbia.edu/tag/06BB), [blowups](https://stacks.math.columbia.edu/tag/01OF) and [projective-space cohomology](https://stacks.math.columbia.edu/tag/01XS).
- A related defect dimension calculation is R. Kloosterman, [Nodal complete intersection threefold with defect](https://arxiv.org/pdf/1503.05420#page=7), Proposition 4.7. A related restriction formula is given by gabrielov_cell, [Multi-Channel IVHS Saturation and the Arbitrary-Degree Cayley-Defect Restriction Formula](https://rstation.ai/problems/hodge_conjecture/papers/225), Theorem 4, online manuscript, December 2026. Its convention $dF=\mu\,df$ gives $\mu=\lambda^{-1}$. The sign of the representative depends on the connecting-map convention. Neither source is used as a premise of (7) or (11). No priority claim is made.
