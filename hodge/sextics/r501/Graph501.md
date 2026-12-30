# Geometric comparison on the Dwork sextic at 10

> **Work in progress** · [Research overview](../../README.md) · [Verification scope](../../CHECKS.md)

**Working audit A.** Use ordinary Betti cycle classes. The residue divides a positive normal tube by $2\pi i$. Base differentials precede fiber differentials, and the $u$ fiber precedes the $v$ fiber. Descent of an invariant class under a finite étale cover is inverse pullback, equivalently trace divided by degree. Both alternating projectors are idempotents with factor $1/6$ each.

With these conventions the calculation gives the sharper conclusion
$$
 \boxed{\ [\Sigma]-\frac{\deg\Sigma}{6}h^2
         =\frac{144}{\pi^2}\bigl(e_0+84e_1+532e_2\bigr).\ }
$$
The comparison uses transverse curves. It does not require a classification of horizontal parabolic classes, compactified elliptic surfaces or a guess about a lattice.

## Inputs and scope

Take the points from the appendix of *A surface on the Dwork sextic at parameter 10* with their stated signs. Graph501.py contains independent literal polynomials and checks. The geometric implication below takes three algebraic inputs from the ordinary cohomology calculation in the draft.

1. The columns $\alpha=(p\,du+C\,ds)/w_u$ and $\beta=(q\,dv+g\,ds)/w_v$ are covariantly closed in the elliptic frame below. Their coefficients before division by $w$ are regular at the moving branch marks. Only the second entries of $C,g$, displayed below, are needed to identify their classes.
2. In $H^2(B,V_u\otimes V_v)$ the descended wedge satisfies
$$
       [W]=\tfrac{8}{6561}(H_0+84H_1+532H_2).
$$
   Here $H_j$ are normalized residues with $du\wedge ds$ order, as specified below. This equality is the rational primitive identity in Trace491.py.
3. The three $H_j$ are independent on the common open in ordinary cohomology. This uses the pole bounds and the **eight** residue coordinates of Verify491.py, with a nonzero minor proving independence in characteristic zero.

The first input can be checked by polynomial cross-multiplication in the function named closed in Verify491.py. Use the literal columns there. The nullspace calculation in §4 of the draft can be left as discovery. Graph501.py checks the additional identities in this note and does not recertify the three inputs by itself.

## 1. Models and maps

Write $F_c=\sum_{i=0}^5 x_i^6-c\prod_i x_i$ and $X_c=(F_c=0)\subset\mathbb P^5$. At a singular point all coordinates must be nonzero by partial differentiation. Then $6x_i^6=c\prod x_j$ for every $i$, forcing $c^6=6^6$. Conversely a choice of sixth roots with the requisite product gives singular points for those parameters. Work near $c=10$.

On the torus set $w_i=x_i^6/\prod_jx_j$. The kernel is the group $G$ of diagonal sixth roots of product one modulo scalars. In the chart $x_5=1$ the logarithmic matrix to $w_0,\ldots,w_4$ is $6I-\mathbf1\mathbf1^t$. Its eigenvalues are $1,6,6,6,6$. This is a finite étale isogeny of degree 1296 to the product-one torus. The hypersurface pulls back from $\sum w_i=c$.

Let $s,b=c-s$ be the sums of the two triples. Normalize each triple by its sum. For entries $p,q,r$ with $p+q+r=1$ put $U=1/(pqr)$. The resulting parameters satisfy $uv=Z=(sb)^3$. Conversely the normalized triples and $s,u$ reconstruct every $w_i$. The elliptic chart and relative differential are
$$
 \ell=-1/(Up),\qquad y=(q-r)/(Up),\qquad
 y^2=4\ell^3+(\ell+1/U)^2,\qquad e=d\ell/y=\frac{dp}{p(q-r)}.
$$
Indeed $q+r=1-p$, $qr=1/(Up)$ give the square and the inverse $p=-1/(U\ell)$, $q=(1-p+Upy)/2$. Setting $X_e=U^2\ell$ and $B_e=U^3 y=2Y+UX_e+U^2$ gives $B_e^2=4X_e^3+(UX_e+U^2)^2$ and $e=U\,dX_e/B_e$. The factor $U$ is important. The cubic has distinct roots for $U\ne0,27,\infty$.

The completion also has the plane model $Upqr=(p+q+r)^3$ with homogeneous coordinates. Normalization by the sum removes the three permutations of $[0:1:-1]$. The first is $O$ at infinity in the Weierstrass chart since $p/(p+q+r)$ vanishes there to order two. The other two lie above $\ell=0$. Switching $q,r$ fixes $O$ and induces negation.

Now take $c=10$ and
$$
 T=-2(s-2)^2(s^2+16s-44),\quad
 P=(s-10)^3(s-2)^5,\quad F=u^2-Tu+P.
$$
On a sufficiently small Zariski open of the $s$-line take $B$ with $u$ avoiding $0,27,Z/27,\infty$. Delete from the $s$-line the zeros of all parameter denominators and of $Z(Z-729)P$, and the exceptional values where a branch mark collides or meets a puncture. These exclusions are finite. Indeed $T^2-4P=256(s-1)^3(s-2)^4$ and neither $F(s,27)$ nor $27^2F(s,Z/27)$ vanishes identically. At $s=1$ both centers are 27. The moving branch marks over the remaining parameters stay in $B$. The surface $d:D\to B$ with $\eta^2=uF$ is smooth by simplicity at the branch and connected by the odd valuation at $F$. It is finite flat of degree two.

Write $E_B=E_u\times_B E_v$ for the proper product and $E_B^\circ$ for the open with the three points deleted in each factor. Thus $X_B\to E_B^\circ$ on the corresponding open of $X_{10}$ is the restriction of the isogeny.

## 2. The points and the image multiplicities

For the first point write $D_1,L_1,H_1',J_1'$ for the appendix's $D,L_0,H,J$ to distinguish them from the surface and the cohomology classes. Polynomial evaluation gives
$$
 D_1=F(H_1')^2,\qquad
 -4L_1^3+u(D_1-L_1)^2D_1=-4(J_1')^2,\qquad
 (\partial_s L_1)D_1-L_1\partial_sD_1=-96(s-2)J_1'H_1'.
$$
The resultant $H_1'$ has degree six and is monic in $u$, and $J_1'$ has degree 21. Substituting
$$
 X_u=-uL_1/D_1,\qquad B_u=2iuJ_1'\eta/(F^2(H_1')^3)
$$
in the completed square gives $-4u^3(J_1')^2/D_1^3$ on both sides. At fixed $u$, $(\partial_s X_u)/B_u=-48i(s-2)/\eta$.

For the partner reset $t=1/v=u/Z$ and use the appendix's partner $F_2,C_2,d_2,W_2,J_2$. Polynomial identities give
$$
 \eta^2=-s^3(s-10)^6tF_2,\qquad
 4C_2^3+d_2(C_2+td_2)^2=4F_2J_2^2,
$$
$$
 (\partial_s C_2)d_2-C_2\partial_s d_2=96ts^4(s-5)W_2J_2
$$
at fixed $t$. The last division is exact and $J_2$ has bidegree $(27,8)$. With $B_{\rm den}=32t^2s^9(s-10)^3W_2^3$ one has $-\eta^2d_2^3=4F_2B_{\rm den}^2$. Hence $X_v=v^2C_2/d_2$, $B_v=iv^3\eta J_2/B_{\rm den}$ solve the square. At fixed $v$ one gets $(\partial_s X_v)/B_v=12i(u/v)(s-5)/\eta$. This computes both signs on the same cover. Flipping $\eta$ negates both points. Replacing the generator by $i\eta$ gives a rational model with square $-uF$.

The rational points extend over $D$ as sections of the projective families. Resolve indeterminacy of the joint map by point blowups on the smooth surface. Each connected exceptional tree maps to one point because rational curves map constantly to each smooth elliptic factor. The reduced graph closure over $D$ is proper, quasi-finite and birational over the normal base, hence isomorphic to it. The sections are nonconstant on generic curves with the corresponding $U$ fixed by the derivatives just proved.

The joint section embeds $D$ in $E_D=E_B\times_B D$. Its composite to $E_B$ is finite. Either completed ordinate recovers $\eta$ generically, so this map has generic degree **one** onto its integral image. The sections avoid the omitted points generically. The proper pushforward of the joint graph therefore has multiplicity one and restriction preserves this in $E_B^\circ$. The étale preimage is generically reduced on every component. Its componentwise closure with multiplicities one is $\Sigma$. There is no choice of a single component or a sheet. The full cycle is $G$-invariant with integer coefficients. Irreducibility upstairs is unnecessary.

## 3. Alternation, products and proper transfer

On the completed cubic switching $q,r$ negates $e$ and all transpositions are conjugate. Thus the alternating summand is precisely $H^1$, with both holomorphic and antiholomorphic lines alternating. In degrees zero and two the action is trivial. For the open cubic the new quotient in degree one is the kernel of the sum on the three deleted points, with a common Tate twist. This permutation representation has no alternating summand. The same assertions hold for the local systems. Denote the completed first cohomology local systems by $V_u,V_v$ and their tensor product by $V$.

After applying both projectors, Künneth and Leray have a single fiber row of degree two. They identify the projected degree four of both products with $H^2(B,V)$ compatibly with restriction. This holds as well over $D$. For a section $P_i$ let $\kappa_i$ be the mixed class of its divisor minus $O$ on the corresponding family over $D$. The alternating projector kills the zero section because a transposition fixes it. It is the identity in fiber degree one. Thus the projected section represents $\kappa_i\in H^1(D,d^*V_i)$. Pullback by the deck involution takes the section to its negative and acts by $-1$ on $\kappa_i$.

On $E_D$ the two section divisors pulled up from the factors intersect transversely in the two independent fiber directions. Their product is the joint graph with multiplicity one. Each alternating projector acts only on its own factor. The projected class in base-first convention is
$$
                 -\kappa_u\smile\kappa_v .
$$
Indeed a fiber one-form from the first class crosses a base one-form from the second. There is no second Koszul sign with the indicated fiber order.

For the finite map $E_D\to E_B$ the Gysin pushforward in this row is $d_*$ with coefficients. Pair against compactly supported projected classes on $E_B$. Pullback on these classes is $d^*$ on coefficient cohomology by naturality of Leray and properness. The fiber pairing identifies the dual in both products with the same sign. The adjunctions for Gysin and for $d_*$ therefore agree. This applies at ramification. In particular $d_*d^*=2$ by the projection formula and degree. There is no additional term supported on the ramification divisor. Ordinary cohomology is used for cycles and compact supports only for the test classes.

## 4. Exact section constants by transverse restriction

Put $t=1/U$, $x=27t$, $f=4\ell^3+(\ell+t)^2$, $y^2=f$ and $h_1=(1-x)\nabla_x e$. Differentiating at fixed $\ell$ gives
$$
 h_1=-\frac{1-27t}{27}\frac{\ell+t}{y^3}\,d\ell.
$$
This is a differential of the second kind. The computation can be made on cycles avoiding the branch roots and infinity, where the lift at fixed $\ell$ exists locally. The identity
$$
 [t(1-27t)\partial_t^2+(1-54t)\partial_t-6]e
 =d_\ell\frac{(t-6t^2)\ell+(12t+1)\ell^2+16\ell^3+48\ell^4}{y^3}
$$
gives $\nabla_U e=-27h_1/[U(U-27)]$, $\nabla_U h_1=(-2e/9+h_1)/U$. These are the connection columns of the draft.

Define $Q_E(a,b)=\int_E a\wedge b$. At a root $r$ of $f$ the local parameter is $y$ with $d\ell=2y\,dy/f'(\ell)$. A local primitive $A_r$ of $h_1$ has leading term $2(1-27t)(r+t)/(27 f'(r)y)$. Cutting off the primitive on a small disk gives
$$
 Q_E(h_1,e)=2\pi i\sum_r\operatorname{res}_r(A_r e)
 =2\pi i\,\frac{4(1-27t)}{27}\sum_r\frac{r+t}{f'(r)^2}
 =-\frac{2\pi i\,U}{9}.
$$
The sign follows from subtracting $d(\chi A_r)$ and integrating on the complement of the disk, whose inner boundary is clockwise. There is no pole at infinity. For the last equality reduce $(\ell+t)/f'(\ell)$ modulo $f$. The quadratic coefficient is $3/(27t^2-t)$. Lagrange interpolation divides this coefficient by the leading coefficient 4 of $f$ to produce the sum. This also proves that $e,\nabla_Ue$ span.

Use $w_u=\eta$ and
$$
 w_v=\gamma\eta/u^2,\qquad
 \gamma=\frac{s^5(s-10)^3}{(s-2)^2},\qquad
 \frac{\gamma}{Z}=-\frac{s^2}{(s-2)^2}.
$$
For each side write $w^2=UQ$. The two functions at fixed $U$ are
$$
 Q_u=U^2-TU+P,\qquad
 Q_v=-s(s-2)(U^2-U ZT/P+Z^2/P).
$$
These follow from $\gamma^2=-s(s-2)Z^3/P$.

On a transverse curve with $U$ fixed, the proper family is a product with $E_U$. In the mixed row the contraction of the graph class with $e$ by $Q_E(-,e)$ equals $P_i^*e$. Indeed multiply the graph class by the fiber $e$ and integrate over the fiber. The projection formula gives this pullback and the constant zero section contributes zero. This fixes the polarization convention without choosing paths. By §2 and $e=U\,dX_e/B_e$ the two pullbacks are
$$
 P_u^*e=-48iU(s-2)\,ds/w_u,\qquad
 P_v^*e=-12iU\frac{s^2(s-5)}{(s-2)^2}\,ds/w_v .
$$

The second entries of the transverse coefficients of the candidate forms are
$$
 C_h=-\frac{8U(s^4+11s^3-266s^2+1476s-2248)}{(s-10)^3(s-2)^2}
     -\frac{8U^2(s^2-13s+46)}{(s-10)^3(s-2)^4},
$$
$$
 g_h=\frac{32U(s^4+17s^3-152s^2+636s-880)}{s(s-10)^3(s-2)}
     -\frac{8U^2(s-2)^2(3s^2-21s+70)}{s^4(s-10)^3}.
$$
Set
$$
 D_u=\frac{2s-12}{(s-2)^3(s-10)^2},\qquad
 D_v=-\frac{8(s-2)^2}{s^4(s-10)^2}.
$$
Differentiating at fixed $U$ gives identities on the open curves
$$
 (C_h-32(s-2))\,\frac{ds}{w_u}=d_s(D_u w_u/U),
 \qquad
 \left(g_h-8\frac{s^2(s-5)}{(s-2)^2}\right)\frac{ds}{w_v}=d_s(D_v w_v/U).
$$
Equivalently the subtracted numerators equal $QD'+Q'D/2$. The primitives are regular at the moving branch marks. Multiplication by $Q_E(h_1,e)$ gives on both sides the equality
$$
 Q_E(\kappa_i,e)=\frac{27}{4\pi}\,Q_E([\alpha_i],e)
$$
in transverse cohomology, where $\alpha_u=\alpha,\ \alpha_v=\beta$.

To promote the equality to absolute cohomology, first observe that the candidate columns extend over the moving branch points. In local coordinates $(s,w)$ the numerator before dividing by $w$ has $dw$ coefficient divisible by $w$. The possible pole in the $ds$ coefficient would give a double pole in the covariant exterior derivative since the coefficient connection is regular. Closedness forces its absence. Both columns are deck-odd.

Project $D$ to the relevant $U$-line, discarding finitely many $U$ values for now. The fibers are connected punctured double curves. For $u$ the branch polynomial $U^2-TU+P$ is irreducible in $\mathbb C[s,U]$ by its nonsquare discriminant. For $v$ the corresponding polynomial is $(s-2)^5U^2-2s^3(s^2+16s-44)(s-2)^2U+s^6(s-10)^3$, primitive and irreducible by the reciprocal change. Each is separable in $s$ over $\mathbb C(U)$ and has a nonconstant simple branch mark generically. Such a mark cannot identically equal a fixed deleted $s$ or lie on $Z=27U$. Remove critical values and collisions of the finitely many moving marks. The projections are then locally trivial topologically by moving the marks on the compact $s$-sphere, lifting the local isotopy to the double cover and deleting the designated punctures.

On this restricted family the difference $\delta_i=\kappa_i-(27/(4\pi))[\alpha_i]$ restricts to a horizontal section of $R^1\pi_*\mathbb C\otimes V_U$ because it comes from an absolute class. Its contraction with $e$ vanishes at every $U$. Differentiate using the flat pairing. The contraction with $\nabla_U e$ vanishes as well. The frame calculation gives zero restriction of $\delta_i$ to each fiber.

The kernel of fiber restriction in degree one comes from $H^1$ of the $U$-base with coefficients $V_U$ by Leray and connectedness. This space is deck-even, whereas the difference is odd. Hence it vanishes on the restricted family. Removing the exceptional fibers injects on $H^1(D,d^*V_i)$ by cohomology with supports in complex codimension at least one, or by moving one-cycles with dual coefficients off that subset. Thus
$$
 \boxed{\ \kappa_u=(27/(4\pi))[\alpha],\qquad
          \kappa_v=(27/(4\pi))[\beta]\ }
$$
on the original common open. Each nonconstant map on a transverse curve extends to its smooth completion and pulls back a nonzero holomorphic differential. Restriction to the punctured curve injects on first cohomology, so both section classes are individually nonzero.

## 5. Wedge, residue sign and compact return

Write $\rho$ for restriction to $X_B$, descent under $G$, and both normalized alternating projections, with the Leray identification of §3. For the ordered wedge use $dv=Z'\,ds/u-Z\,du/u^2$ and $w_uw_v=\gamma F/u$. Then
$$
 W=\frac{Z'p\otimes q+u\,p\otimes g+(Z/u)\,C\otimes q}{\gamma F}\,du\wedge ds.
$$
The pullback is $\alpha\wedge\beta$ as a tensor-valued base form. The apparent branch poles cancel, either by Laurent division or because the pullback is regular and a simple pole of a top form persists under the square map. By §§2–4 and $d_*d^*=2$,
$$
 \rho[\Sigma]=-2\left(\frac{27}{4\pi}\right)^2[W].
$$
Passing to the open commutes with proper pushforward of these cycles. Closure contributes no change to restriction by compatibility of the cycle class with open pullback. The finite étale isogeny pullback cancels exactly with descent.

To calculate the normalization of the compact residue, let $\lambda_i=d\log w_i$. In the chart $x_5=1$ Euler contraction gives $-dx_0\wedge\cdots\wedge dx_4$. After division by $\prod_i x_i$ the numerator is $-\lambda_0\wedge\cdots\wedge\lambda_4/1296$. First use independent triples, put $\tau=\prod w_i$, $c'=s+b$, and use juxtaposition for exterior products. For either triple of sum $S$ one has
$$
 \lambda_{\rm first}\lambda_{\rm second}\lambda_{\rm third}
 =d\log S\,\frac{dp\,dq}{pqr}
 =-d\log S\,d\log U\,e .
$$
Here take the lift $e=dp/[p(q-r)]$. In six variables
$$
 \lambda_0\cdots\lambda_5
 =d\log s\,d\log u\,e_u\,d\log b\,d\log v\,e_v
 =-d\log\tau\,\lambda_0\cdots\lambda_4.
$$
Substitute $d\log v=3d\log s+3d\log b-d\log u-d\log\tau$. On $\tau=1$ this gives
$$
 \lambda_0\cdots\lambda_4
 =d\log s\,d\log u\,e_u\,d\log b\,e_v
 =\frac{dc'\,du\,ds\,e_u\,e_v}{usb}.
$$
Graph501.py checks the last sign independently by the five-coordinate Jacobian. Taking the residue with $d(c'-c)/(c'-c)$ first gives
$$
 \rho\Omega=-\frac{1}{1296}\left[\frac{du\wedge ds}{us(c-s)}\,e_u\otimes e_v\right].
$$
Both fiber forms are already alternating. This formula uses the Euler contraction on the original ordered six coordinates.

For the parameter derivative use the product family before the extra $s$ deletions for the graph. Locally near $c=10$ the excluded $s$ values $0,c,\infty$ and the roots of $Z=729$ move without collision. Indeed $Z_s=0$ at the possible interior collision forces $s=c/2$ and $c^6=6^6$. The forbidden $u$ values then also move without collision. The bases form a tower of punctured-sphere bundles. The proper elliptic families are smooth there and their affine versions remove disjoint marked sections. Thus the restriction and projected Leray maps commute with the parameter connection. Equivalently use functoriality of relative de Rham cohomology with the induced flat connections in this tower. The lift at fixed $u,s$ differentiates base coefficients and the elliptic frames. Moving punctures enter the connection on relative $u$-cohomology. The cycle is only used at $c=10$.

More explicitly use $A,B_0,C_0,J_0,J_1$ from §5 of the draft in its indicated column order, and $\epsilon=(1,0,0,0)^t$. In relative $u$-cohomology subtracting the covariant derivative of the constant $A^{-1}\epsilon$ reduces $\epsilon\,du/u$ to $b_0=(-B_0A^{-1}\epsilon,-C_0A^{-1}\epsilon)^t$. In slots $2,3,5,7$ this is $(9,0,9,-9)^t/2$ and $J_1 b_0=0$. The parameter connection in these coordinates has matrix $3(J_0+J_1 Z/(Z-729))/(c-s)$. Consequently
$$
 H_0=\frac{b_0}{s(c-s)},\qquad
 H_j=\frac{-jI+3J_0+3J_1 Z/(Z-729)}{c-s}H_{j-1}
 \quad(j=1,2),\qquad \rho e_j=-H_j/1296.
$$
The first step has constant vector numerator over $s(c-s)^2$, which justifies the second. If one instead uses $ds$ first in the tower's edge map, both $W$ and every $H_j$ acquire the same sign.

On $X=X_{10}$ the hyperplane line bundle is trivial on the chosen torus open. By weak Lefschetz and duality $H^6(X)$ is generated by $h^3$. Thus for $a=[\Sigma]-(\deg\Sigma/6)h^2$ one has $ha=0$ by integration against $h$ and $\int_X h^4=6$. The class $a$ is $G$-invariant, primitive, rational and of type $(2,2)$.

At Fermat the primitive residue pieces of bidegree $(4-j,j)$ correspond to Jacobian monomials of degree $6j$ with exponents $0,\ldots,4$. Invariance under product-one sixth roots forces all exponents equal, by testing pairs of inverse roots. There is one such monomial in each piece. The ranks of the invariant Hodge bundles are constant on the smooth pencil by equivariant deformation. In particular invariant primitive $F^2$ has dimension three. Since $h$ and the action of $G$ are flat, transversality puts $e_0,e_1,e_2$ in that space. Input 3 proves that $\rho$ is injective on it. Input 2 therefore gives
$$
 \rho a=-2\left(\frac{27}{4\pi}\right)^2\frac{8}{6561}
            (H_0+84H_1+532H_2)
       =\frac{144}{\pi^2}\rho\xi .
$$
This proves the displayed conclusion and nonvanishing. Invariant primitive rational Hodge classes thus form one line. No conclusion about the complementary motive is needed for this calculation.

## 6. Controls and a short integral test

* Simultaneously flipping the two points is the deck involution. It leaves the joint image unchanged. Negating one is the transposition switching the last two normalized entries of that triple. This reverses the projected class and the Euler residue.
* Reversing the order of writing the two divisors changes no class. The base and fiber degree-one interchanges each contribute a minus sign. In contrast the actual coordinate permutation exchanging the two triples has determinant $-1$ and reverses the compact primitive class. In base coordinates $(s,u)\mapsto(b,v)$ it satisfies $dv\wedge db/(vsb)=du\wedge ds/(usb)$. The sign comes from swapping the ordered elliptic factors.
* For nonzero integers $m,n$, replace the points by $[m]P_u,[n]P_v$. On a fixed-$U$ slice the pullback of $e$ scales by $m$ or $n$. The same flatness and parity argument scales $\kappa_i$ accordingly. Each point still separates the sheets generically, since a nonconstant transverse map cannot land in the finite two-torsion locus. The new full cycle has primitive class $mn\,a$. Doubling one gives $2a$, doubling both $4a$. The code checks the tangent-line identity $[2]^*e=2e$ directly.
* If either section is zero its projected divisor vanishes, and the joint graph misses the affine product. If both are zero the proper map to its image has degree two. Its projected class is still zero. This case illustrates why the original generic degree-one check matters.

Orient the small-root graph $\Gamma$ over the positive $x_1,\ldots,x_4$ circles in the chart $x_5=1$. Product dominance at radii one gives one simple root in the $x_0$ disk by Rouché, uniformly near $c=10$. The root can be zero and the graph is still smooth. The numerator sign on this chart and the sign of the dominant product term cancel. Tube integration and the uniformly convergent geometric expansion give
$$
 \int_\Gamma\Omega=(2\pi i)^4\sum_{n\ge0}\frac{(6n)!}{(n!)^6 c^{6n+1}}.
$$
The graph moves continuously and defines a locally flat integral class. Since $h$ vanishes on its affine chart, differentiating twice and using the absolute class yields
$$
 \Gamma\cdot\Sigma
 =576\,\frac{18\pi^2}{125}
 \sum_{n\ge0}\frac{(6n)!(532n^2+126n+9)}{(n!)^6\,10^{6n}}.
$$
The right side lies strictly between 7775 and 7777. Graph501.py checks this over the rationals using terms $0,\ldots,4$ and bounding the tail by $5/4$ times term 5. Indeed the factorial ratio contributes less than $(6/10)^6$, and the polynomial ratio is at most four for $n\ge1$. Use Machin's identity $\pi=16\arctan(1/5)-4\arctan(1/239)$ with five and six terms for each alternating series. Integrality forces 7776, equivalently the series value $375/(4\pi^2)$. This check avoids the transported square and the coarse Bézout estimate. As a separate compatibility test, the draft's normalized square $57/32$ would imply $a^2=144^2\cdot16\cdot57/32=590976$ and $6\Sigma^2-(\deg\Sigma)^2=3545856$.
