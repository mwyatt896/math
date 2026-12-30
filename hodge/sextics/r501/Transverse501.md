# Signed section comparison by transverse curves

> **Work in progress** · [Research overview](../../README.md) · [Verification scope](../../CHECKS.md)

**Working audit for the Dwork sextic at 10.** The input consists of the two points in the appendix of `Hodge-Wyatt-Dwork-10.md` and the closed columns in `Verify491.py`. This argument replaces the parabolic and orthogonality comparison in §4. It needs no dimension count for a parabolic group, no compactification of an elliptic surface and no matching of numerical periods.

## Statement and conventions

Use the open $B$, the cover $d\colon D\to B$ and the elliptic families of §§2–3. Put
$$
 Z=s^3(10-s)^3,\quad T=-2(s-2)^2(s^2+16s-44),\quad P=(s-10)^3(s-2)^5,
 \qquad u v=Z,\quad \eta^2=u(u^2-Tu+P).
$$
Use $U=u$ on the first side and $U=v$ on the second. For each side let
$$
 F_U=U^2-T_U U+P_U,\quad D_U=H U F_U=w^2,\qquad
 \beta_U=\frac{p_U\,dU+C_U\,ds}{w}
$$
where the subscript on $F_U$ labels the side. The arrays are in ascending powers of $U$, with rows in the order $e,h_1$.

| Side | $(T_U,P_U,H)$ | $w$ | $(p_U,C_U)$ in the program |
|---|---|---|---|
| $u$ | $(T,P,1)$ | $\eta$ | $(p,c)$ |
| $v$ | $(ZT/P,Z^2/P,-s(s-2))$ | $\gamma\eta/u^2$ | $(q,g)$ |

Here $\gamma=s^5(s-10)^3/(s-2)^2$. Delete the finitely many $s$-values needed in §2 and the poles of the columns and of the scalars used below, including $0,1,2,5,10$ and the roots of $s^2-3s+18$. The definition of $B$ also ensures that $u,v$ avoid $0,27,\infty$. Use the smooth projective elliptic fibers throughout this comparison. Write $V_U=H^1(E_U,\mathbb C)$ for their Betti local system, identified with flat de Rham cohomology by **integration**. Let $\kappa_U\in H^1(D,V_U)$ be the Leray $(1,1)$ component of the ordinary Betti Poincaré dual of the graph of the point minus that of the origin. Use base forms first, then fiber forms. This component is defined because the divisor difference has fiber degree zero. No Tate factor is included in the divisor class.

Then, with the completed ordinates exactly as printed in the appendix,
$$
 \boxed{\displaystyle \kappa_u=\frac{27}{4\pi}[\beta_u],\qquad
                       \kappa_v=\frac{27}{4\pi}[\beta_v].}
$$
Both classes are nonzero. In a convention multiplying the divisor class by $2\pi i$, the corresponding coefficient is $27i/2$.

## 1. Elliptic frame and its alternating pairing

Put $t=1/U$, $x=27t$, $f=4\ell^3+(\ell+t)^2$, $y^2=f$,
$$
 e=\frac{d\ell}{y},\qquad h_1=(1-x)\nabla_x e,\quad
 Q(a,b)=\int_{E_U}a\wedge b .
$$
On keeping $\ell$ fixed, the representative of $h_1$ is $-(1-27t)(\ell+t)d\ell/(27 y^3)$. The identity
$$
 -\frac{(1-27t)(\ell+t)}{27}\frac{d\ell}{y^3}
 =A e + d_{E_U}(R/y),\qquad
 A=\frac13+\frac{\ell}{9t},\qquad
 R=-\frac1{54}+\frac{36t-3}{54t}\ell-\frac{2\ell^2}{9t}
$$
follows on clearing $y^3$. Likewise
$$
 \partial_t(A e)=\left(\frac{2}{9t}-\frac A t\right)e
                  +d_{E_U}\!\left(\frac{-2\ell}{9t y}\right).
$$
Here these meromorphic identities can be read on periods. Represent cycles away from the branch points and infinity, and keep their $\ell$-projections fixed for nearby $t$. The derivatives then compute the Gauss–Manin derivatives, and exact meromorphic terms have zero periods. In particular
$$
 \nabla_U e=-\frac{27}{U(U-27)}h_1,\qquad
 \nabla_U h_1=-\frac{2}{9U}e+\frac{1}{U}h_1 .
$$
These give exactly the two columns used in the closedness test of `Verify491.py`.

To fix the sign, use the local coordinate $z$ at infinity for which $\ell=z^{-2}$ and $y=-2z^{-3}(1+O(z^2))$. Thus $e=(1+O(z^2))dz$ and $\ell e$ has a local primitive $G=-z^{-1}+O(z)$. Take a cutoff $\chi$ equal to one near infinity and supported in this coordinate disk. The smooth form $\ell e-d(\chi G)$ represents the second-kind class. On the complement of a small disk at infinity,
$$
 e\wedge(\ell e-d(\chi G))=d(\chi G e).
$$
The inner boundary is clockwise, so the integral is $-2\pi i\operatorname{Res}_{z=0}(G e)=2\pi i$. Consequently
$$
 \boxed{Q(e,h_1)=2\pi i\,U/9.}
$$
This also proves that the two frame elements are independent.

The program checks $d_\nabla\beta_U=0$ after clearing denominators. The forms are regular at the retained branch points. In fact the identity there implies
$(\partial_s D_U)p_U-(\partial_U D_U)C_U=0\bmod D_U$ locally, since the connection is regular there. Using $2w\,dw=(\partial_sD_U)ds+(\partial_U D_U)dU$ and $\partial_U D_U\ne0$ on the branch, the apparent $ds/w$ pole cancels in the coordinates $(s,w)$. The same statement holds for the partner since the two radicals differ by a unit.

## 2. What the graph pairs to on a fixed elliptic curve

Project $D$ to the $U$-line. Denote by $C$ a generic smooth fiber of this projection, with $s$ varying and $U$ fixed. The elliptic family restricts to $C\times E_U$. Write $a_U\colon C\to E_U$ for the given point. The section extends over the smooth cover by the argument of §2 of the checkpoint, and its restriction extends to the smooth completion of $C$ by properness.

For $b\in H^1(E_U,\mathbb C)$, the trace along the elliptic factor gives
$$
 Q(\kappa_U|_C,b)
 = (\operatorname{pr}_C)_*\bigl(([\Gamma_{a_U}]-[\Gamma_O])
                   \smile \operatorname{pr}_E^* b\bigr)
 = a_U^* b .
$$
Indeed the restriction of a smooth section divisor to this product is its graph. Only the mixed component contributes. For a base-first term $\alpha\wedge v$ the trace is $\alpha\int_{E_U}v\wedge b$. The second equality follows by the projection formula, since both graphs project isomorphically onto $C$ and the constant map pulls $b$ back to zero. This fixes the order of the alternating pairing without a convention for paths or Abel–Jacobi lifts.

Write $B_U^{\rm ell}=2Y_U+U X_U+U^2$. On $C$ one has $e=U\,dX_U/B_U^{\rm ell}$. The two signed pullbacks are
$$
 a_u^* e=-48i U(s-2)\frac{ds}{w_u},\qquad
 a_v^* e=-12i U\frac{s^2(s-5)}{(s-2)^2}\frac{ds}{w_v}.
$$
For the first formula, with the appendix letters $D,L_0,J,H$ for that point only, the polynomial identity
$$
 (\partial_s L_0)D-L_0\partial_s D=-96(s-2)JH
$$
and $D=(U^2-TU+P)H^2$ give the sign after inserting the displayed completed ordinate. For the second, the appendix expression $\ell=C/d$ and the definition of $J$ at fixed $t=1/v$ give $a_v^* e=12i u(s-5)ds/\eta$. Now $w_v^2=-s(s-2)vF_v$ because $F_v=Z^2(u^2-Tu+P)/(Pu^2)$ and $\gamma^2=-s(s-2)Z^3/P$. The **signed** relation is
$$
 \frac{u}{\eta}=\frac{\gamma/u}{w_v}
               =-\frac{v s^2}{(s-2)^2 w_v}.
$$
Squaring this last relation would lose the partner sign. The displayed differentials are nonzero, so each map on a generic completed fiber is nonconstant. Its pullback of $e$ is nonzero in cohomology, since a nonzero holomorphic form on a compact curve has nonzero class. Removing finitely many points leaves this class nonzero by injectivity of restriction in degree one.

## 3. Exact scalar reductions

Let $C_{U,h}$ denote the second row of the $ds$-column $C_U$, evaluated at $U$. For the following table,
$$
 a_U^*e=-m i U f_U\frac{ds}{w},\qquad
 C_{U,h}=k f_U+(\partial_s B_U)D_U+\frac12 B_U\partial_sD_U .
$$
The latter equality is an identity of rational functions, with $U$ held fixed.

| Side | $m$ | $k$ | $f_U$ | $B_U$ |
|---|---:|---:|---|---|
| $u$ | $48$ | $32$ | $s-2$ | $2(s-6)/(U(s-2)^3(s-10)^2)$ |
| $v$ | $12$ | $8$ | $s^2(s-5)/(s-2)^2$ | $-8(s-2)^2/(Us^4(s-10)^2)$ |

The identities follow by substitution of the two second rows, with an exact check in `Transverse501.py`. In particular on $C$,
$$
 C_{U,h}\frac{ds}{w}=k f_U\frac{ds}{w}+d_C(B_U w).
$$
The primitive $B_U w$ is a single-valued regular function on the open curve. Its only possible finite denominator zeros are over deleted values. At a simple zero of $D_U$ the differential $ds/w$ is regular by the local coordinate $w$ on $C$. Infinity is omitted. Thus the reduction gives ordinary cohomology equality without any residue condition on a compactification.

For $\lambda=27/(4\pi)$, the two columns therefore satisfy
$$
 Q(\lambda[\beta_U]|_C,e)
 =-\lambda\frac{2\pi i U}{9} k\left[f_U\frac{ds}{w}\right]
 =-m i U\left[f_U\frac{ds}{w}\right]
 =Q(\kappa_U|_C,e).
$$
Both rows give the same constant because $m/k=3/2$ in each. Only one coefficient direction has been tested so far.

## 4. The missing direction and injectivity on the total cover

We justify the fibration used to differentiate the comparison. On each side remove finitely many $U$-values to obtain $r\colon D^\circ\to I$, where $I$ is open in the $U$-line. It suffices to achieve a locally trivial topological fibration with connected fibers. Here are explicit reasons this is possible.

* For the $u$-projection the polynomial $U^2-TU+P$ is irreducible over $\mathbb C(s)$ since its discriminant is $256(s-1)^3(s-2)^4$. It is monic in $U$ and monic of degree eight in $s$, so Gauss's lemma gives irreducibility over $\mathbb C(U)$ as a polynomial in $s$. Its eight zeros in $s$ are simple at generic $U$.
* For the $v$-projection write
$$
  D_v=-\frac{sU}{(s-2)^4}G(s,U),\quad
  G=(s-2)^5 U^2-2s^3(s-2)^2(s^2+16s-44)U+s^6(s-10)^3 .
$$
  The quadratic $G$ is irreducible over $\mathbb C(s)$ by the invertible change $u=Z/U$ applied to the first quadratic and clearing factors. Its leading and constant coefficients in $U$ are coprime in $\mathbb C[s]$. It is monic of degree nine in $s$. Thus its nine roots in $s$ are generically simple and avoid $0,2$. Multiplying $w_v$ by $(s-2)^2$ gives the squarefree model with square $-sUG$, of degree ten in $s$.
* Each resulting double cover of the completed $s$-line is connected, branched at simple zeros, and unramified at infinity by even degree. For $U$ outside finitely many values the completions form a smooth proper family, as seen also in the chart at infinity by dividing the radical by $s^4$ or $s^5$ respectively. The original fibers remove finitely many points, lying over the excluded $s$-values, infinity and the other side's puncture $Z=27U$. After deleting finitely many more $U$-values, the reduced set of removed points is finite étale over $I$. Indeed each horizontal component is a finite covering away from its finitely many critical values and intersections with the other components. Local differentiable trivializations of the smooth proper family may be chosen to carry these marked points along, by lifting base vector fields tangent to each local section. Deleting them gives the required fibration. The deck involution acts over $I$ and each open fiber remains connected.

Put $\delta=\kappa_U-\lambda[\beta_U]$. The two terms are absolute classes. Consequently the restrictions $\delta|_{C_U^{\rm fib}}$ to the fibers of $r$ form a horizontal section of
$$
 (R^1r_*\mathbb C)\otimes V_U
$$
on $I$, by the Leray edge map and the fact that the coefficient system is pulled back from $I$. Here $C_U^{\rm fib}$ denotes the transverse curve of §2. The pairing $Q$ is flat. Differentiate the vanishing in §3 using the connection on $R^1r_*\mathbb C$. It gives
$$
 0=Q(\delta|_{C_U^{\rm fib}},\nabla_U e)
   =-\frac{27}{U(U-27)}Q(\delta|_{C_U^{\rm fib}},h_1).
$$
This differentiates a cohomology equality in a family, so motion of punctures or representatives requires no additional term. Since $Q(e,h_1)\ne0$, the restriction of $\delta$ vanishes in both directions.

For the return to the total space, the deck involution negates $\beta_U$. It also negates $\kappa_U$ because it sends the section to its elliptic inverse, and inversion acts by $-1$ on fiber $H^1$. By the low-degree Leray sequence, the kernel of restriction
$$
 H^1(D^\circ,r^*V_U)\longrightarrow
 H^0(I,(R^1r_*\mathbb C)\otimes V_U)
$$
comes from $H^1(I,V_U)$, since $R^0r_*\mathbb C=\mathbb C$. The deck action on that image is trivial. Hence $\delta$ vanishes on $D^\circ$. Finally $H^1(D,V_U)\to H^1(D^\circ,V_U)$ is injective. Indeed a based loop in the smooth surface $D$ can be perturbed off the omitted proper complex algebraic subset by transversality to its smooth strata. This gives surjectivity on fundamental groups, so a degree-one local system cocycle that becomes a coboundary was already a coboundary. This step uses the original coefficient system, defined on all of $D$. It permits **different** exceptional sets for the two sides. The two claimed equalities now hold on the common cover.

## 5. Consequence for the product and sign cross-check

Take the elliptic factors in order $u,v$ and the base differential order $du\wedge ds$. Let $W$ be the descended form of §5 of the checkpoint, so $d^* W=\beta_u\wedge\beta_v$ as a coefficient-valued base form. In the mixed term for the actual cup of divisor classes, the first fiber form moves past the second base form, giving one minus sign. Thus the joint graph over $D$ contributes $-\lambda^2 d^*[W]$ in the double-sign part. Pushing it to the product over $B$ gives
$$
 -2\lambda^2[W]=-\frac{729}{8\pi^2}[W].
$$
The generic degree from the joint graph to its image is one because either ordinate separates sheets. The factor two comes from $d_*d^*$ on the base. Equivalently one can test against arbitrary compactly supported dual classes on the product over $B$. After pullback, the projection formula reduces the pairing to integration over $D$ of the pulled-back base pairing, which multiplies it by two even with branching. This uses the sign projection of the origin equal to zero as in §3 of the checkpoint.

For orientation, **assuming** the separate §6 relation $[W]=(8/6561)H_\xi$, with $H_\xi=H_0+84H_1+532H_2$ in its displayed normalization, this gives $-H_\xi/(9\pi^2)$. A direct sign check of the residue factor is as follows. Use $\Omega_{\rm std}=\iota_{\rm Euler}(dx_0\wedge\cdots\wedge dx_5)$, the chart $x_5=1$ and residue with the normal differential first. The ambient form is $-d\log x_0\wedge\cdots\wedge d\log x_4/(\sum w_i-c)$, and the determinant for $(\log x_j)_{j=0}^4\mapsto(\log w_j)_{j=0}^4$ is $6^4$. For each triple of sum $S$, in its given order,
$$
 d\log w_i\wedge d\log w_{i+1}\wedge d\log w_{i+2}
 =-d\log S\wedge d\log U\wedge e
$$
by $d\log U\wedge e=-dp\wedge dq/(pq(1-p-q))$. In the ambient six $w$ variables write $A=\prod w_i=(sb)^3/(uv)$. The full logarithmic volume is $-d\log A\wedge\bigwedge_{j=0}^4d\log w_j$. Substituting $d\log v=3d\log s+3d\log b-d\log u-d\log A$ in the two triples and restricting the remaining form to $A=1$ gives
$$
 \bigwedge_{j=0}^4 d\log w_j
 =d\log s\wedge d\log u\wedge e_u\wedge d\log b\wedge e_v
 =\frac{d(s+b)\wedge du\wedge ds\wedge e_u\wedge e_v}{usb}.
$$
Thus $\Omega$ restricts to $-H_0/1296$ with this convention. Subject also to the independent compatibility and compact injectivity arguments of §6, the predicted primitive part in ordinary Betti cohomology is
$$
 [\Sigma]-\frac{\deg\Sigma}{6}h^2
 =\frac{144}{\pi^2}\xi=-576\frac{\xi}{(2\pi i)^2}.
$$
The transverse argument itself uses none of the wedge reduction, compact injectivity, series or lattice calculations. It calibrates the actual two section classes and bypasses the parabolic comparison.

## Reproduction

Run `python Transverse501.py /path/to/Verify491.py` with assertions enabled and SymPy available. The script reconstructs the two points from the printed formulas, checks the first resultant by a four-dimensional norm, the elliptic equations and signed derivatives, both frame connection columns, the radical and the two rational derivative identities. It reads only the second rows of `c,g` from the supplied source. Run `Verify491.py` separately for closedness of the two full columns. Both checks passed in this audit.
