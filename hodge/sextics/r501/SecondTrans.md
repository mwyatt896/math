# Signed transverse comparison at $c=8i$

> **Work in progress** · [Research overview](../../README.md) · [Verification scope](../../CHECKS.md)

This companion to `Transverse501.md` uses its base-first Betti convention, ordinary Poincaré dual of a section minus the origin, and $Q(a,b)=\int_E a\wedge b$. In particular $Q(e,h_1)=2\pi i U/9$ and $Q(\kappa_U|_{U\,\mathrm{fixed}},e)=a_U^*e$ for the point map $a_U$. These identities concern the same elliptic family on both fourfolds.

## Common cover

Set
$$
 s=i(r-2),\qquad b=8i-s=i(10-r),\qquad Z=(sb)^3=(r-2)^3(r-10)^3,\quad uv=Z.
$$
In the first pencil replace the old variable by $r$. Thus
$$
 T=-2(r-2)^2(r^2+16r-44),\qquad P=(r-10)^3(r-2)^5,\qquad
 F_u=u^2-Tu+P,\qquad \eta^2=uF_u .
$$
The second side has
$$
 F_v=v^2+2(r^2+16r-44)v+(r-10)^3(r-2)
    =v^2-(ZT/P)v+Z^2/P,\qquad w_v^2=vF_v.
$$
Use $w_u=\eta$ and $w_v=\gamma\eta/u^2$, with $\gamma=(r-10)^3(r-2)^2$. Indeed $F_v=Z^2 F_u/(Pu^2)$ and $\gamma^2=Z^3/P$. This fixes a relative sign for the two points and the wedge.

Take the common open with $u,v\notin\{0,27,\infty\}$ and delete finitely many $r$-values, including $1,2,5,10$, the zeros of $Z-729$ and those of either $F_U(27)$. The displayed factors in $F_U(27)$ give nonzero polynomials, since the $r$-degrees of the constant terms of $F_u,F_v$ are eight and four respectively. The quadratic discriminants on the two sides are $256(r-1)^3(r-2)^4$ and $256(r-1)^3$. Thus on this open the cover is smooth, with distinct simple moving branch points away from the punctures. Keep the branch points in the cover.

## Partner column and transverse equality

Use $\beta_v=(q\,dv+g\,dr)/w_v$ in the frame $(e,h_1)$ with $H=1$. The last coefficient of the relative column, in the five-coordinate convention of `Trace491.py`, is $(2r+1)/((r-10)^2(r-1))$. The complete columns are in `SecondTrans.py`, which checks their closedness directly. In particular,
$$
 g_h=-\frac{4v(r^2+34r-8+v)}{(r-10)^3}.
$$
Holding $v$ fixed, set $D_v=vF_v$ and $B=2/(v(r-10)^2)$. Direct differentiation gives
$$
 g_h=8+B_rD_v+\tfrac12 B(D_v)_r,\qquad
 g_h\frac{dr}{w_v}=8\frac{dr}{w_v}+d\!\left(\frac{2w_v}{v(r-10)^2}\right).
$$
The primitive is single-valued on the transverse curve and regular away from deleted values. The form $dr/w_v$ is regular at retained simple zeros of $D_v$ on a generic transverse curve, and is holomorphic at infinity on its completion. On the total cover the possible branch pole of $\beta_v$ cancels because closedness implies $q\partial_r D_v-g\partial_v D_v=0\bmod D_v$, and $\partial_v D_v$ is a unit along the retained branch. The first pencil has the same regularity as in `Transverse501.md`.

Write $a_v^* e=\lambda v\,dr/w_v$ with $\lambda$ constant. Then
$$
 Q([\beta_v]|_{v\,\mathrm{fixed}},e)
 =-\frac{2\pi i v}{9}\,8[dr/w_v],\qquad
 \boxed{\displaystyle
 \kappa_u=\frac{27}{4\pi}[\beta_u],\qquad
 \kappa_v=-\frac{9\lambda}{16\pi i}[\beta_v].}
$$
The first equality uses the unchanged first point and column in the variable $r$. In particular $a_u^*e=-48i u(r-2)dr/\eta$ at fixed $u$. There is no extra $i$ in this comparison.

Here is why the fixed-parameter pairings imply the displayed absolute equalities. In each projection to $U=u$ or $v$, the generic transverse double curve is connected. Each quadratic $F_U$ is irreducible over $\mathbb C(r)$ by the discriminant above and monic in both $U$ and $r$. Hence it is irreducible and separable as a polynomial in $r$ over $\mathbb C(U)$. Its generic roots are simple. The degrees in $r$ are eight and four, giving smooth completed curves of genera three and one, unramified at infinity. Remove finitely many $U$-values so the completions form a smooth proper family with the deleted points finite étale over the parameter line. The deleted points lie above infinity, the excluded $r$-values and $Z=27U$. Local trivializations preserving these marked points give a fibration on the open curves. The restricted differences of the absolute classes are horizontal for the tensor connection. Differentiating the zero pairing with $e$ therefore gives zero pairing with $h_1$, since $\nabla_Ue=-27h_1/(U(U-27))$. Nondegeneracy of $Q$ proves equality on transverse fibers. The kernel of restriction comes from the $U$-base by low-degree Leray and connectedness. The deck involution fixes that kernel and negates both classes, so the difference vanishes. Restriction of degree-one classes to the smaller open is injective since loops can be perturbed off the omitted algebraic subset and the coefficients extend. This proves the claim on the common cover. When $\lambda\ne0$, both point maps have nonzero pullback of a holomorphic form on the completed fibers. Removing points preserves these nonzero classes.

## Actual orientation of the partner

In the contact formulas for the partner, take
$$
 H_*=\operatorname{Res}_z\big((3-z)(1+z)^3-v,\ z^3+2z^2-(r+1)z-12\big).
$$
Its leading $v$-term is $-v^3$. With the letters $D,L,J$ of `SecondPoint.py`, use
$$
 X=-vL/D,\qquad 2Y+vX+v^2=+2ivJw_v/(F_v^2 H_*^3).
$$
Direct identities are $D=F_v H_*^2$, $-4L^3+v(D-L)^2D=-4J^2$, and $L_rD-LD_r=24JH_*$. Thus this point lies on the required elliptic curve and
$$
 a_v^*e=\frac{i v(L_rD-LD_r)}{2JH_*}\frac{dr}{w_v}=12i v\frac{dr}{w_v}.
$$
In particular $\lambda=12i$ and $\kappa_v=-27[\beta_v]/(4\pi)$. The sign of the resultant matters. Changing $H_*$ to its negative while retaining the written ordinate changes the point to its elliptic inverse.

## From the base wedge to the compact normalization

Let $W$ be the descent of $\beta_u\wedge\beta_v$ in $du\wedge dr$ order. The mixed cup of the two divisors has the Leray interchange sign $-1$. The graph maps generically one-to-one to its joint image because the ordinates distinguish sheets. Pushforward of the descended wedge multiplies by two. Consequently its double-sign Betti class is
$$
 -2\frac{27}{4\pi}\left(-\frac{9\lambda}{16\pi i}\right)[W]
 =\frac{243\lambda}{32\pi^2 i}[W]
 =\frac{729}{8\pi^2}[W]\quad(\lambda=12i).
$$
Set $\xi_8=e_0+78i e_1-\tfrac{965}{2}e_2$ at $8i$. Use as separate input the ordinary relation
$$
 [W]=\frac{-4i}{6561}\left(H_0+78i H_1-\tfrac{965}{2}H_2\right),
$$
where $H_j$ represent $-1296$ times the restrictions of the actual $c$-derivatives $e_j$ in $du\wedge dr$ order. The residue Jacobian is unchanged. In particular $H_0$ uses $ds/(sb)=i\,dr/((r-2)(r-10))$. If a real formal column $h_j$ uses first and last variables $r-2,10-r$ while retaining the actual $Z$, the conversion is $H_j=i^{-j-1}h_j$. The initial factor is $i/i^2$ and each derivative supplies another $1/i$ from $1/b$ at fixed $s$. Equivalently the given right side is $-4(h_0+78h_1+\tfrac{965}{2}h_2)/6561$. No further Jacobian is applied to the given relation.

It follows, **conditional on that ordinary relation and the compact restriction argument**, that the primitive part of the joint inverse image has the normalization
$$
 \boxed{\displaystyle
 \Pi[\Sigma_8]=\frac{6\lambda}{\pi^2}\xi_8
 =-24\lambda\frac{\xi_8}{(2\pi i)^2}
 =-288i\frac{\xi_8}{(2\pi i)^2}\quad(\lambda=12i).}
$$
Run `python SecondTrans.py` with SymPy and assertions enabled. The companion verifies the new oriented point, radical, discriminant, closed column and exact derivative, and checks the algebra of the constants. The first-side checks remain in `Transverse501.py`. The ordinary relation and compact injectivity are outside this comparison.
