# A surface on the Dwork sextic at parameter 10

> **Work in progress** · [Research overview](../README.md) · [Verification scope](../CHECKS.md)

**Hodge branch · H491–H500 · 18 December 2026 · Working research draft**

**Status.** Candidate proof for one complex fourfold, with exact computational certificates and internal mathematical review. The comparison between the algebraic surface and the calculated cohomology class is a mathematical argument requiring independent review. No priority claim or formal verification is intended.

## 1. Result under review

Let $X_c\subset\mathbb P^5$ have equation $\sum_{i=0}^5 x_i^6=c\prod_i x_i$, and put $X=X_{10}$. The smoothness criterion is $c^6\ne 6^6$ by the partial derivatives. Write $h$ for the hyperplane class, $G$ for the diagonal sixth roots of product one modulo the scalar sixth roots, and

$$
\Omega=\operatorname{Res}_{X_c}\frac{\Omega_{\rm std}}{\sum_i x_i^6-c\prod_i x_i},
\qquad e_j=\nabla_c^j\Omega,\qquad \xi=e_0+84e_1+532e_2
$$

at $c=10$. Here $\Omega_{\rm std}$ is contraction of the affine volume by the Euler vector field. The residue convention divides the tube integral by $2\pi i$.

**Proposition.** The full inverse image cycle $\Sigma$ defined below satisfies

$$
0\ne [\Sigma]-\frac{\deg\Sigma}{6}h^2\in\mathbb C\,\xi.
$$

In particular it generates the primitive invariant rational Hodge line. With the known motivic splitting this gives the rational Hodge conjecture on this particular fourfold. A second consequence is the scalar identity of [Almkvist and Guillera, equation (1)](https://arxiv.org/pdf/1009.5202#page=2)

$$
\sum_{n\ge0}\frac{(6n)!}{(n!)^6\,10^{6n}}(532n^2+126n+9)=\frac{375}{4\pi^2}.
$$

The cycle, its nonvanishing, the exact direction, and the period normalization have separate checks. The class calculation requires neither the series identity nor a guessed integral generator. In particular it avoids the conjectural splitting in [Dembélé, Panchishkin, Voight and Zudilin, Conjecture 5.1](https://arxiv.org/pdf/1906.07384#page=12). The complete shifted series and the Asai factorization lie outside this proof.

## 2. A geometric construction on one quadratic cover

On the coordinate torus put $w_i=x_i^6/\prod_jx_j$. The map to $\prod w_i=1,\ \sum w_i=c$ is finite étale of degree $6^4=1296$, by its kernel $G$ on the ambient torus. Separate the first and last three entries, of sums $s,b=c-s$. If the first triple has product $k$, put

$$
u=s^3/k,\qquad v=b^3 k=Z/u,\qquad Z=(sb)^3.
$$

After division by its sum each triple has entries $p,q,1-p-q$ of product $1/U$ with $U=u,v$ respectively. Its completion is

$$
Y^2+UXY+U^2Y=X^3,\qquad
\ell=X/U^2=-1/(Up),\qquad
y=(2Y+UX+U^2)/U^3=(2q+p-1)/(Up).
$$

Indeed $y^2=4\ell^3+(\ell+1/U)^2$ and the inverse is $p=-1/(U\ell),\ q=(1-p+Upy)/2$. The origin and the two points over $\ell=0$ are omitted.

Now fix $c=10$. Use a nonempty affine open of the $s$-line, deleting finitely many values so that $Z(Z-729)\ne0$ and the branch points below are distinct and miss all punctures. Over it let $B$ have $u$ in the projective line minus $0,27,Z/27,\infty$. Define

$$
T=-2(s-2)^2(s^2+16s-44),\quad P=(s-10)^3(s-2)^5,\quad
F=u^2-Tu+P,\qquad d:D\to B,\quad \eta^2=uF.
$$

For example, putting $s=1+x^2$ gives the roots $(x-1)^2(x+1)^3(3-x)^3$ and its value at $-x$. The collision ratio has degree four, with
$$\frac{T^2}{P}-4=\frac{256(s-1)^3}{(s-10)^3(s-2)}.$$
The finite collision sits at $s=1$ with both centers nodal. This explains why the survivor escaped tests designed for ordinary centers. We keep the moving branch points above the remaining parameters. The cover is smooth and connected. The appendix gives two explicit points on the two elliptic curves over this **same** field. Negating $\eta$ negates both points. Their transverse derivatives, with $U$ held fixed on the corresponding side, are

$$
\frac{\partial_s X_u}{2Y_u+uX_u+u^2}=-\frac{48i(s-2)}{\eta},\qquad
\frac{\partial_s X_v}{2Y_v+vX_v+v^2}=\frac{12i(u/v)(s-5)}{\eta}.
$$

They extend to the smooth projective elliptic families over $D$. Indeed resolve a rational map by point blowups. Each exceptional rational tree maps to a point in a smooth elliptic fiber. The graph over the original normal surface is therefore proper, quasi-finite and birational, hence an isomorphism. The map of this joint graph into the projective product over $B$ is finite and generically one-to-one, since the completed ordinate of either point separates the sheets. Intersect its image with the affine product, pull back by the torus isogeny and take the closure in $X$, summing all irreducible components once. This is $\Sigma$. It is integral as a cycle and $G$-invariant. Replacing $\eta$ by $i\eta$ and changing the defining square gives the joint image a rational model.

## 3. What must survive the projection

Let $V_U$ denote the first cohomology local system of a completed triple and $V=V_u\otimes V_v$. The sign projector for permutations of each triple leaves precisely fiber degree one. Indeed the differential $d\ell/y=dp/[p(2q+p-1)]$ transforms by sign. The three deleted points form a permutation representation with no sign summand. Thus restriction to the affine product preserves this part. Künneth and Leray identify the double-sign degree-four group on either product with $H^2(B,V)$.

For a section on the cover let $\kappa$ be the degree-one coefficient class of its divisor minus the origin. Equivalently take paths from the origin to the point locally. Differences on overlaps give the cocycle under the elliptic polarization. The origin is fixed by a transposition, so its sign projection vanishes. The two section divisors meet transversely in the joint graph. Its projected class on the product over $B$ is, up to a fixed sign,

$$
d_*(\kappa_u\smile\kappa_v).
$$

This follows from the Leray product with its degree-one interchange and the projection formula. One can pair with compactly supported dual classes and integrate over the two proper elliptic fibers to verify compatibility with pushforward. Ramification in $d$ is allowed. We will calculate a class pulling back to this cup, up to a nonzero constant. Then $d_*d^*=2$ by duality and degree.

## 4. Identifying actual section classes

Use a generic side $U$. Write $F_U=U^2-T_U U+P_U$ with data $(T,P,1)$ or $(ZT/P,Z^2/P,-s(s-2))$ for $(T_U,P_U,H)$. Set $w^2=H U F_U$. First remove just $0,27,\infty$ on that side, keeping its two simple branch marks. The maps still extend there by the same argument. Work in the frame $e=d\ell/y$, $h_1=(1-x)\nabla_x e$ with $x=27/U$. In column convention

$$
\nabla=d+K(U)dU,\quad
K=(M-N)/U+N/(U-27),\quad
M=\begin{pmatrix}0&-2/9\\0&1\end{pmatrix},\quad
N=\begin{pmatrix}0&0\\-1&0\end{pmatrix}.
$$

For a check, integrate on a small circle in $\ell$ with $|1/U|\ll|\ell|\ll1$, expanding the square root. The constant terms give $\sum_{j\ge0}(3j)! U^{-j}/(j!)^3$, up to the contour factor. The coefficient recurrence gives $[x(1-x)f']'=2f/9$. The period has a logarithm at $x=1$ by the repeated indicial exponent and coefficients asymptotic to a nonzero constant divided by $j$ in $x$. Its continuations therefore span both periods. Differentiation in this frame yields the matrices above.

**Location of the section class.** The class is anti-invariant under the deck involution. On a transverse curve with $U$ fixed the derivative above gives a nonconstant map of its completion to a fixed elliptic curve. Its pullback on $H^1$ is nonzero by degree and stays nonzero on deleting points. The mixed diagonal class thus makes $\kappa$ nonzero on the total cover. In the family over $s$ the anti-part of fiber $H^0$ is zero, since a loop about a moving branch on the downstairs punctured line acts by $-I$ on the twist. Leray identifies the degree-one anti-part with the horizontal fiber classes. This excludes a hidden base one-form. Filling the branch points costs no anti-residues.

On each generic fiber the section class is parabolic, and orthogonal to the holomorphic form with coefficient $\alpha=e\,dU/w$. Here parabolic means the kernel of the restrictions to punctured disks. One way to see both properties is to compactify the elliptic surface over the completed double curve. The section minus zero projects to the parabolic part by removing trivial fiber classes, by [Doran and Kostiuk, Prop. 2](https://arxiv.org/pdf/1911.00402#page=20). Those corrections vanish on the smooth punctured base. Its divisor type pairs to zero with a holomorphic two-form. For the latter take $dU/w$ wedged with $U\,dX/(2Y+UX+U^2)$. At $U=0$ use a square coordinate $U=r^2$ with $X=r^2X',Y=r^3Y'$ in the minimal equation. At infinity use $X=U^2X',Y=U^3Y'$. The base form is regular and the remaining differential has no pole, including at the nodal fibers by the relative dualizing form. The minimal Weierstrass singularities admit the usual crepant resolution. This verifies the holomorphic representative used here.

Here is a direct argument over rational or complex coefficients, to avoid a possible integral or base-genus ambiguity in that comparison. Work upstairs on the genus-one curve. Over 27 the cover is unramified and each local fiber is an irreducible nodal cubic. The divisor difference has zero degree there, so its local class vanishes by proper base change on a small disk. Downstairs at the other punctures there are no twisted coinvariants. Hence the section class is parabolic. The compact holomorphic two-form restricts to zero in cohomology on the union of the deleted fibers, since each component is a curve. By the exact sequence of the pair it lifts to compactly supported cohomology of the smooth open elliptic surface. The same argument works if the two smooth branch fibers are temporarily deleted. In Leray, the section difference on this open has zero fiber degree and therefore only bidegree $(1,1)$ in degree two over the punctured base. In the compactly supported lift, base degree zero is absent and any base degree two term pairs trivially with the section difference. The pairing thus uses the compactly supported degree-one base class and the ordinary degree-one section class, with the elliptic alternating pairing. This is the parabolic pairing by definition, up to the common orientation and the degree of the cover. By the projection formula its value is the compact surface pairing with the divisor difference, hence zero.

**Five coordinates.** The twisted local system on the line has rank two and five punctures, with invariant dimensions $0,1,0,0,0$ in the order $0,27,\infty$ and the two roots. Parabolic $H^1$ has dimension $2(5-2)-1=5$ by Euler characteristic and duality. Use

$$
 p\,dU/w,\qquad p=(p_0+p_1U+p_2U^2,\ p_3+p_4U)^t.
$$

At 27 the local primitive with zero constant exists by the positive-index recurrences against the nilpotent residue. At the other punctures there are no local obstructions. An exact form would have a rational primitive $R/w$ by regular singular de Rham comparison on the affine punctured curve. The finite residues of $K-(1/U+F_{U}'/F_U)I/2$ have no positive integral eigenvalues, so $R$ is polynomial. It vanishes at zero and the two roots, and its first component also vanishes at 27. At infinity the leading matrix for degree $n$ is $nI+M-3I/2$, invertible for integral $n$. Thus the first component has degree at most three and the second at most two. Both vanish.

**One line.** Suppress the subscript on $F_U,T_U$. The elliptic alternating pairing in this frame is proportional to $U$ by the trace of $K$. Pair $\alpha$ against $p$ by subtracting cutoff local primitives and applying Stokes. The primitive $(a,b)^t/w$ of $\alpha$ at infinity has

$$
a=-2U+2T/3-16+O(U^{-1}),\qquad b=108+(1260-48T)/U+O(U^{-2}).
$$

These terms follow by substituting in $\nabla_U((a,b)^t/w)=(1,0)^t/w$. Finite residues vanish using primitives with zero constant. Reading the $U^{-1}$ coefficient of $(bp_e-ap_h)/F$ gives the row up to a common scalar

$$L_0=(0,108,60T+1260,2,4T/3+16).$$

To calculate the connection, choose $C=(U(U-27)(a_0+a_1U),U(b_0+b_1U))^t$ by $C=pF_s/F'_U\bmod F$, where the prime means the $U$-derivative. The four coefficients are unique. A lift $(p\,dU+C\,ds)/w$ is closed exactly when

$$
 p_s=\frac{H_s}{2H}p+\partial_U C-\frac{C}{2U}+KC+
 \frac{F_s p-(\partial_U F) C}{2F}=:\mathcal Lp .
$$

The right side is in the five coordinates by polynomial division. Subtraction of the relative derivative of $C/w$ gives this same connection on arbitrary relative classes. The congruence cancels the possible pole at the moving branch in the local square-root coordinate.

For each pencil iterate $L_{j+1}=\partial_s L_j+L_j\mathcal L$. Exact elimination over $\mathbb Q(s)$ gives rank four for the first four rows. The fifth adds no rank. The null column normalized to last entry one becomes horizontal upon multiplication respectively by

$$
\frac{2s^3-24s^2+89s-70}{(s-1)(s-2)^3(s-5)(s-10)^2},
\qquad
\frac{(11s^3-56s^2+216s-168)(s-2)^3}{(s^2-3s+18)(s-1)(s-10)^2s^3}.
$$

Trace491.py performs this elimination. Verify491.py checks the resulting forms directly by substitution. The actual nonzero horizontal section class must lie in this common kernel by orthogonality. Therefore the representative agrees with it up to a **constant** on each side. Leray as above permits this equality in absolute degree one, and it pulls back to the common open. No converse from formal period solutions to sections is used.

## 5. Why the product survives

Return to $F=u^2-Tu+P$ and choose the two square roots compatibly. A normalization correction is essential.

$$
F_v=\frac{Z^2F}{Pu^2},\qquad
w_u=\eta,\qquad w_v=\frac{\gamma\eta}{u^2},\qquad
\gamma=\frac{s^5(s-10)^3}{(s-2)^2},\quad
\gamma^2=-s(s-2) Z^3/P.
$$

An earlier trial used the square root of $-s(s-2) ZP$ in the product and lost the factor $Z/P$. Discard that trial. With representatives $(p,C)$ and $(q,g)$ from §4, the wedge in $du\wedge ds$ order descends with column

$$
W=\frac{Z' p\otimes q+u\,p\otimes g+(Z/u)\,C\otimes q}{\gamma F}.
$$

The four divisions are exact Laurent divisions with powers $-2,-1,0$ only. They are checked separately on multiplying by $u^2$. The descended form pulls back to the actual wedge up to the fixed constants, including at the branch by regularity.

Set $a=27,z=Z/27$. On $V$ the connection form is

$$A\,d\log u+B_0\,d\log(u-a)+C_0\,d\log(u-z)+E\,d\log z,$$
$$
 A=(M-N)\otimes I-I\otimes M,\quad B_0=N\otimes I,\quad C_0=I\otimes N,\quad E=I\otimes(M-N).
$$

The relative ordinary cohomology in $u$ has eight coordinates, the two length-four residues at $a,z$. Indeed $A$ and $A+B_0+C_0$ have eigenvalues $\pm1/3,\pm2/3$, and $B_0,C_0$ are nilpotent. Leading terms of rational primitives therefore eliminate all higher poles and polynomial terms uniquely. A constant primitive removes the simple residue at zero uniquely using $A$.

For $W=\sum W_k u^k$ subtract the relative derivative of $A_*=l u+j+n/u$ where

$$
 (I+A+B_0+C_0)l=W_0,\quad (A-I)n=W_{-2},\quad
 Aj=W_{-1}+B_0 n/a+C_0 n/z.
$$

The surviving pair is $R=(-B_0A_*(a),-C_0A_*(z))^t$, with support in slots $2,3,5,7$ numbered from zero. The induced connection is

$$
\mathcal D_s=\partial_s+J_0 Z'/Z+J_1 Z'/(Z-729),\quad
J_0=\begin{pmatrix}E&B_0\\0&E+A+C_0\end{pmatrix},\quad
J_1=\begin{pmatrix}C_0&-B_0\\-C_0&B_0\end{pmatrix}.
$$

For instance, differentiate $b_1/(u-a)+b_2/(u-z)$ in $z$ with coefficient connection $E/z-C_0/(u-z)$, then **add** the relative derivative of $b_2/(u-z)+b_2/z$. This cancels both the double pole and the induced residue at zero. Verify491.py checks all eight columns before passing to cohomology.

If the class were zero on $B$, regular singular algebraic de Rham comparison and affineness would yield a rational solution of $\mathcal D_s Y=R$. Indeed pass a putative absolute primitive to relative cohomology, absorbing an overall sign. Conversely the relative calculation and any such primitive with poles confined to deleted values give zero in the base cohomology. We may always shrink the $s$-open by finitely many values. Put

$$
 D_0=s^2(s-10)^4(s-5)(s-2)^3(s-1)^2(s^2-3s+18),
\qquad L=s(s-10)(s-5)(s-2)(s^2-3s+18)(Z-729).
$$

$L$ is squarefree. $LD_0R$ is polynomial of degree at most 27. If $Y$ has a pole of order exceeding the corresponding multiplicity of $D_0$, that order must be a positive integral residue eigenvalue. The only such eigenvalues are $1,2$ at $0,10$, already covered. At infinity $nI+6(J_0+J_1)$ is invertible for $n>2$, so $Y$ grows at most quadratically. Consequently $D_0Y$ is a vector polynomial of degree at most 16, even allowing extra deleted values.

| Test | Primitive columns | With $R$ | Method |
|---|---:|---:|---|
| Four stable slots | 68 | 69 | Rational coefficients after clearing denominators |
| All eight slots | 136 | 137 | Nonzero minor at $s=11,\ldots,38$ modulo $1000003$ |

The second test allows every ordinary primitive. Each modular denominator is checked, so full column rank there supplies a nonzero minor over $\mathbb Q$ and hence over $\mathbb C$. The cup is nonzero. This is the point where a mere list of candidates becomes an effective support.

By §3 the graph has nonzero double-sign restriction. Pullback through the finite étale isogeny is injective by transfer. Boundary-supported terms cannot alter the restriction of the closure. The hyperplane bundle is trivial on this torus, so $\Pi[\Sigma]=[\Sigma]-(\deg\Sigma/6)h^2$ is nonzero. It is primitive by weak Lefschetz and the intersection with $h^2$.

## 6. Returning the direction to compact cohomology

In the family varying $c$ and holding $s,u$ fixed the holomorphic residue restricts, up to a constant independent of $c$, to $(1,0,0,0)^t\,du\wedge ds/[u s(c-s)]$ with the two elliptic frames understood. Indeed passage to the isogeny has constant logarithmic Jacobian. For each triple of sum $S$ the logarithmic volume is, up to sign,

$$d\log S\wedge\frac{dp\wedge dq}{pq(1-p-q)}
=\pm d\log S\wedge d\log U\wedge\frac{dp}{p(2q+p-1)}.$$

Impose product one and take the sum residue. The weights $1/s,1/(c-s)$ remain. This calculation and differentiation use the family of open products before the extra deletions for the graph. No deformation of the graph is assumed.

Eliminate the zero residue as above. With $\epsilon=(1,0,0,0)^t$ put $b_0=(-B_0 A^{-1}\epsilon,-C_0 A^{-1}\epsilon)^t$. Its four active coordinates are $(9,0,9,-9)^t/2$ and $J_1b_0=0$. Write $H_j$ for the restricted $e_j$ in this normalization. Since $\partial_c Z=3Z/(c-s)$,

$$
 H_0=\frac{b_0}{s(c-s)},\qquad
 H_j=\frac{-jI+3J_0+3J_1 Z/(Z-729)}{c-s}H_{j-1}\quad(j=1,2).
$$

This formula is used only for the two steps shown. The first step has constant numerator over $s(c-s)^2$ because $J_1b_0=0$.

At $c=10$ each $LD_0H_j$ is polynomial of degree at most 27. The bound on primitives still applies. Appending $H_0,H_1,H_2$ to the 136 columns gives rank **139** modulo the same prime. Thus the three restrictions are independent. For the relation the exact characteristic-zero calculation in Trace491.py uses the four stable slots and even allows denominator $D_0(Z-729)$. There are 92 primitive columns. With $R$ and the three $H_j$ there is exactly one relation. The script reconstructs $Y$ and checks by rational differentiation

$$
 R-\frac{8}{6561}(H_0+84H_1+532H_2)=\mathcal D_sY.
$$

The four slots form a stable subspace of the full system, so this equality holds there as well. The factor $8/6561$ refers to our normalized forms. It is not an integral intersection number.

At the Fermat member the Jacobian ring has exponents between zero and four. Invariance forces all six exponents equal. Thus the primitive invariant Hodge pieces have dimensions $1,1,1,1,1$, constant on the smooth pencil by equivariant deformation. By transversality $e_0,e_1,e_2$ lie in invariant primitive $F^2$, of dimension three. Their independent restrictions prove injectivity on exactly this space. For precision, the restriction map here includes descent by the $G$-cover and the double-sign projection. The primitive part of $\Sigma$ belongs to the same $F^2$. Hence the relation proves the proposition on $X$.

The remaining rational Hodge classes on $X$ follow from [Chatzistamatiou, Theorem 2.3](https://arxiv.org/pdf/0804.2472#page=8) over $\mathbb C$, $n=5,\lambda=-10$. The complementary motive to the group average is an effective rational motive twisted by $\mathbb Q(-1)$. Its degree-four Hodge classes come by algebraic correspondences from degree-two rational Hodge classes, algebraic by Lefschetz $(1,1)$. The ambient class and remaining even degrees are covered by hyperplane powers and Lefschetz. The argument gives no general existence theorem for surfaces on other varieties.

## 7. An absolute period without a marked lattice

Write $\langle\, ,\,\rangle$ for integration of cup product divided by $(2\pi i)^4$. With $e_j$ as above the equation is

$$
\{c(c\partial_c+1)^5-6^6\partial_c^5\}\Omega=0.
$$

To verify it, put separate coefficients $a_i$ on $x_i^6$. Diagonal rescaling gives $a_i\partial_{a_i}\Omega=-(c\partial_c+1)\Omega/6$ and differentiating the residue gives $\prod\partial_{a_i}\Omega=\partial_c^6\Omega$. At $a_i=1$ this says the derivative of the displayed expression is zero. The constant vanishes at Fermat, where $e_5=0$ by the trivial diagonal character and absence of that character in primitive cohomology.

At Fermat put $\zeta=\exp(\pi i/6)$ and take the plane $x_{2j}=\zeta x_{2j+1}$ for $0\le j\le2$. The $G$-orbit consists of 108 planes indexed by three shifts modulo six of even sum. The numbers with $0,1,2,3$ unchanged coordinate pairs are $62,39,6,1$, giving intersections $0,1,-4,21$. For the last two use the normal sequence with total Chern class $(1+h)^3/(1+6h)$ and, along the common line, subtract its normal in the other plane. Thus the orbit average has primitive square $1/6$.

The normalized plane period of $e_2$ is $\pm\zeta^9/6^3$. Here is a direct normalization check. On the plane put $x_{2j+1}=y_j$ and take a normal tube $x_{2j}=\zeta y_j+z\bar y_j^5$, with $|z|\|y\|^4$ small and constant. Scaling $y$ by $\lambda$ scales $z$ by $\lambda/\bar\lambda^5$. The derivative of the defining polynomial in $z$ at zero is $6\zeta^5\sum |y_j|^{10}$. In the chart $y_2=1$, the pulled-back volume is up to sign $25z^2(\bar y_0\bar y_1)^4\,d\bar y_0\wedge dy_0\wedge d\bar y_1\wedge dy_1\wedge dz$. Take the residue of $2(\prod x_i)^2\Omega_{\rm std}/(\sum x_i^6)^3$. After dividing by $(2\pi i)^2$ the radial factor multiplying $\pm50\zeta^{-9}/6^3$ is

$$
\frac1{25}\int_0^\infty\int_0^\infty(1+u_0+u_1)^{-3}\,du_0\,du_1=\frac1{50},\qquad u_j=|y_j|^{10}.
$$

At Fermat $e_2$ has character of weight three in each entry, hence lies on the invariant primitive $(2,2)$ line. Its normalized square there is $(-1/6^6)/(1/6)=-1/6^5$. For $Y=\langle e_2,e_2\rangle$ the pairings with total derivative order below four vanish by filtration. Differentiating gives $\langle e_0,e_4\rangle=Y$, $\langle e_0,e_5\rangle=5Y'/2$. The differential equation therefore yields $(c^6-6^6)Y'+6c^5Y=0$, so

$$
Y=-\frac{1}{6^5(1-(c/6)^6)},\qquad \langle\xi,\xi\rangle_{c=10}=57/32 .
$$

Take $x_5=1$, $|x_0|=1$, and $|x_i|=\rho_i$ near one for $1\le i\le4$. At $c$ near ten the product term strictly dominates the other terms together on this torus. Rouché gives one simple root in the $x_0$ disk for each choice of the other phases. Its graph $\Gamma$ is a compact integral four-cycle. Residue and constant term give $\int_\Gamma\Omega=\pm(2\pi i)^4\sum_{n\ge0}(6n)!/((n!)^6 c^{6n+1})$. The family of cycles is locally flat in homology. Thus

$$
R_*=\left|\frac{\int_\Gamma\xi}{(2\pi i)^2}\right|
=\frac{18\pi^2}{125}\sum_{n\ge0}\frac{(6n)!(532n^2+126n+9)}{(n!)^6\,10^{6n}}.
$$

Indeed the derivative multiplier at ten is $1-84(6n+1)/10+532(6n+1)(6n+2)/100$. Put $k=6\Sigma^2-(\deg\Sigma)^2$ and $n_*=\Gamma\cdot\Sigma$. By Hodge–Riemann and the proposition $k$ is a positive integer. The **full** primitive class has square $k/6$, and $h$ is trivial on $\Gamma$. Eliminating the unknown scalar relating the class to $\xi$ gives

$$ n_*^2=(16k/171)R_*^2. $$

We need only a very coarse bound on $|n_*|$. On a dense smooth open of each component use the eight complex coordinates $(s,u,\eta,x_0,\ldots,x_4)$ subject to the radical equation and the five equations $x_i^6=w_i(s,u,\eta)\prod_{j=0}^4x_j$. The sixth follows from the product. The logarithmic Jacobian in the five nonzero coordinates is $6I-\mathbf1\mathbf1^t$, invertible. Either ordinate recovers the sheet. Each equation after clearing denominators has degree less than $10^4$. Indeed the first cubics below have total degree at most 12 and the resultant at most 26 by its Sylvester determinant. For the partner the coefficient polynomials have bidegrees at most $(27,8)$, so clearing $Z^8$ after substitution gives degrees at most 75. The normalized $\ell,y$ on both sides have numerator and denominator degrees below 500 by the displayed formulas. Inverting the triple charts and multiplying by the sums stays well below the bound.

Choose squared radii regular for the map $(|x_1|^2,\ldots,|x_4|^2)$ on this smooth locus, avoiding the images of the omitted curves and points by Sard. This includes avoiding $x_0=0$ on the surface. All intersections are transverse and finite by compactness and the strict boundary inequality. Complexify the six equations with their conjugates in independent conjugate variables and add $x_i\bar x_i=\rho_i^2$ for $1\le i\le4$. Each intersection gives an isolated complex solution since the invertible real Jacobian stays invertible under complexification. The isolated-point Bézout bound now gives $|n_*|\le 2^4(10^4)^{12}<10^{50}$, even if extraneous components occur elsewhere.

Finally Period491.py bounds $R_*>1$ and $|R_*^2-729/4|<10^{-150}$ by rational arithmetic. Use 140 terms, bound the tail by $5/4$ times the next term (successive ratios below $1/5$ from that point), and bracket $\pi$ by Machin's formula with 180 terms in each alternating series. Now $k<171\cdot10^{100}/16$. A distinct rational $171n_*^2/(16k)$ would differ from $729/4$ by at least $1/(64k)$, a contradiction. Thus $R_*=27/2$ and the scalar formula follows. This use of precision is justified by a denominator bound obtained before evaluating the series.

## Appendix. Explicit sections and verification

All formulas in the first block use $U=u$, $t=6-2s$, $W(z)=(3-z)(1+z)^3$, $C=U^2-TU+P$, and $\eta^2=UC$. The second block resets the variable $t$ to $1/v$. Each block uses its own auxiliary letters.


### First section

The auxiliary polynomials are

    p=z²−tz+t²/4+2t−8,
    K=z⁶+(t/2)z⁵+(−t²/2+2t−8)z⁴−(t³/4+12)z³
        +(t⁴/16+3t²−18t+12)z²+(t⁵/32+t⁴/4+t³/2−18t+24)z+3t(t−2)²,
    H=Res_z(W(z)−U,K).

Define the two cubics A₀,B₀ in U by

    A₀=U³−3U²(t−2)²(5t²−4t+12)/16
        +3U(t−2)⁵(5t³+66t²+268t−72)/256−(t−2)⁸(t+14)²(t²+12t+44)/4096,
    B₀=−U³(3t²−12t+10)/4+U²(t−2)³(5t³+18t²+45t−250)/32
        −3U(t−2)⁶(t⁴+24t³+206t²+712t+1640)/1024−(t−2)⁹(t+14)³/8192.

The exact contact identity is (1−z²)A₀(W)−2B₀(W)=pK². For discovery, setting the right side equal to a linear combination of the eight basis polynomials W^j,(1−z²)W^j for 0≤j≤3 allows elimination by the even powers of z. The seven odd coefficients are quadratic equations for the six unknowns below the leading monomial of K. Their solution over Q(t) gives the displayed K. Direct substitution suffices for the result.

Write a=A₀, b=B₀. Set

    D=(Ua²+4b²)²+16Ua³(b−a)+64ab³,    L₀=(Ua²+4b²)²+32Ua³b,
    J=a⁶U³−32a⁶U²−16a⁵bU²−20a⁴b²U²−320a³b³U−80a²b⁴U+64b⁶.

Taking the resultant against W−U gives D=CH² **with scalar one**. The script verifies this polynomial identity directly as well. Since H is monic of degree six and J has leading U-term U²¹, neither vanishes identically. The point on Y²+UX_e Y+U²Y=X_e³ is

    X_e=−U L₀/D,       2Y+UX_e+U²=2i U J η/(C²H³).

Indeed −4L₀³+U(D−L₀)²D=−4J², so the square of the displayed completed ordinate is −4U³J²/D³.

### Second section

Use t = 1/v = u/Z. Define

    F=(s−2)⁵−2ts³(s²+16s−44)(s−2)²+t²s⁶(s−10)³.

Then η²=−s³(s−10)⁶t F, and (v²η)²=ZP v(v²−T_v v+P_v). These record the actual twist, including the sign over the rationals. In particular all formulas below use the same η as the first point.

**Partner polynomial**

Put

    W = 3(s−2)³ + 2s³(5s²−24s+60)t + 3s⁶(s−10)t²,
    d = 16ts⁵ W²,     C = Σ c_j t^j,

with the coefficients

    c₀ = (s−2)⁹,
    c₁ = −6s³(s−2)⁷(s+10),
    c₂ = 3s⁶(s−2)⁵(5s²+68s+420),
    c₃ = −4s⁹(s−2)³(5s³+54s²+876s+2600),
    c₄ = s¹²(15s⁵−6s⁴−424s³+27600s²−44880s−50400),
    c₅ = −6s¹⁵(s⁴−12s³+304s²−2640s+16432),
    c₆ = s¹⁸(s−10)³.

Differentiate at fixed t, and set

    J = (C_s d−C d_s)/(96ts⁴(s−5)W).

The division is exact in Z[s,t]. Its quotient has bidegree (27,8). The polynomial identity checked by Partner491.py is

    4C³ + d(C+td)² = 4F J².

Thus with ℓ=C/d one may take

    X_v = v² ℓ,
    B_v = 2Y_v+vX_v+v² = i v³ η J / [32t²s⁹(s−10)³ W³].

Indeed B_v²/v⁶=4FJ²/d³=4ℓ³+(ℓ+t)² after using the equation for η. This is precisely the completed square of the required elliptic equation. The point is a rational expression on a nonempty Zariski open since every denominator displayed for the point is a nonzero function. In particular the definition of J introduces no extra pole at s=5. Switching η to −η negates the point. Both points are defined over Q(i) with coefficient conjugation acting simultaneously by negation. Replacing η by iη as generator of the quadratic field makes the completed ordinates rational over that model. Their joint graph consequently has a model over Q.

### How to audit this draft

The companion archive includes the exact checks and separate mathematical reviews. Run the five programs below directly with assertions enabled, or run Run.py to include the other discovery and control calculations. The checks use Python, SymPy and NumPy. No external data are fetched.

| Part | Program | Exact obligation |
|---|---|---|
| First point | Ordinary491.py | Resultant, completed square and transverse derivative, in the final block |
| Partner | Partner491.py | Polynomial square, common field and derivatives, including a separate first-point check |
| Horizontal forms and direction | Trace491.py | Four pivots on each side, cancellation, rational ranks and a reconstructed primitive checked by differentiation |
| Full coefficient space | Verify491.py | Independent closedness and reduction, all eight connection columns, ranks over a finite field certifying rational lower bounds |
| Scalar normalization | Period491.py | Plane count, transported square, rational interval and separation bound |

For an adversarial review start with the comparison of $\kappa$ on the total cover with its fiber class in §4. Then check the sign projection and proper pushforward in §3 and compatibility with $\nabla_c$ in §6. These steps give the geometric meaning of the arithmetic. In particular, passing the scripts alone does not imply the proposition. No assumption about a universal degree bound, the auxiliary signed count 42, the finite marking of an integral generator, or a uniform gap across a parameter family is used.
