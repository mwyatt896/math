# Compact verification on the two Dwork fibers

> **Work in progress** · [Research overview](../../README.md) · [Verification scope](../../CHECKS.md)

**Independent check for the H511 review.** We obtain the same nonzero compact periods by changing the second localizing function, recomputing the trace on an inverse product line, and extending the Čech cocycle across the boundary on a resolved graph. No limiting cutoff at the boundary is required. The calculation uses the existing two surfaces. It does not use their proposed primitive directions, the open comparison, or a period conjecture.

## 1. Graphs and notation

Use $R=\prod_{j=0}^5x_j$, $F=\sum x_j^6-cR$ in $\mathbb P^5$, $X=V(F)$ and $w_j=x_j^6/R$ on the torus. Put $b=c-s$, $Z=(sb)^3$, $u=Zt$, $v=1/t$. The two choices are
$$
 (c,s,b)=(10,r,10-r),\qquad (8i,i(r-2),i(10-r)).
$$
Write
$$
 C=u^2+2(r-2)^2(r^2+16r-44)u+(r-10)^3(r-2)^5,\qquad \eta^2=uC .
$$
The two triples of $w_j$ are respectively $s(p_u,q_u,d_u)$ and $b(p_v,q_v,d_v)$. In either triple put
$$
 q_j+d_j=1-p_j,\qquad q_j-d_j=i\eta h_j,\qquad
 (1-p_j)^2+uC h_j^2=4/(j p_j),\quad j=u,v .
$$
Here $d_j$ denotes the last coordinate. The accompanying program Compact511.py defines all the rational functions by integer or rational polynomial operations, using the coefficient formulas of the two-sextic note. The four entries of each tuple give the numerator and denominator of $p_j$, then those of $h_j$, with an additional factor on $h_v$ at $8i$ stated below. The first tuple is evaluated at $U=u$, the tuple called ten at $U=t$, and the tuple called second at $U=v$.

To verify the graph identities globally, the common contact construction takes $p=D/L$ and $h=2J/(U C_* H L)$ with radical $\eta_*^2=U C_*$. The two polynomial equalities $D=C_*H^2$ and $4(L^3-J^2)=U D(D-L)^2$ give the triple equation by multiplying out. For the first point $C_*=C$ and $\eta_*=\eta$. For the $8i$ partner, $C_*=v^2+2(r^2+16r-44)v+(r-10)^3(r-2)$ and $\eta_*=\gamma\eta/u^2$ with $\gamma=(r-10)^3(r-2)^2$. Thus $h_v$ carries the extra factor $\gamma/u^2$. For the partner at ten put
$$
 p_v=-td/E,\qquad h_v=-J/[2t r^4(r-10)^3 B E],
 \qquad d=16tr^5 B^2 .
$$
Here $B,E,J,F_0$ are defined in the ten block of the program. The division defining $J$ is exact before specialization. The verified identities are $4F_0J^2=4E^3+d(E+td)^2$ and $\eta^2=-r^3(r-10)^6tF_0$. These imply the same triple equation.

The resulting triples have total sum $c$ and product one. The double cover is irreducible over $\mathbb C(r,u)$ in the sense that $uC$ has odd valuation at $u=0$. The graph has generic multiplicity one onto its image since the triples recover $r,t$ and then $\eta$. We take the closures of all components of the full inverse image on the projective torus with multiplicity one. The kernel of the map from projective $x$ to product-one $w$ is $\{(\zeta_i)\in\mu_6^6:\prod\zeta_i=1\}/\mu_6$ of order $6^4$. This is a finite étale torus isogeny. Both $X$ are smooth by the partial derivative test, since $c^6\ne6^6$.

## 2. A different finite slice

Take
$$
 A_1=s-c/2,\qquad A_2=w_4-c/6,\qquad A_3=w_5-w_3 .
$$
The last two functions have been cyclically shifted from the original localization. At $A_1=0$ the parameter $r$ is $5$ or $6$ respectively, and $A_2=0$ prescribes $q_v=1/3$. The product, independent of the sheet, is
$$
 g(t)=(q_v-1/3)(d_v-1/3)=\frac{t}{p_v}+\frac{p_v}{3}-\frac29 .
$$
In the following table write $p_v=N/M$ with polynomials of equal degree in $t$ and write $g=n/m$ reduced on the slice.

| $c$ | $r$ | $Z$ | $\deg N=\deg M$ | $(\deg n,\deg m)$ | points before the torus lifts |
|---|---:|---:|---:|---:|---:|
| $10$ | 5 | 15625 | 6 | $(12,11)$ | 12 |
| $8i$ | 6 | $-4096$ | 8 | $(17,16)$ | 17 |

The program verifies that $N,M$ are coprime and that $n$ is squarefree. All its roots avoid $t=0$, the branch divisor, the zeros and poles of the coordinates $p_u,p_v,h_u,h_v$, and $p_v=1/3$. At such a root exactly one sheet gives $q_v=1/3$ since changing $\eta$ exchanges $q_v,d_v$. Consequently $A_3=b(2/3-2p_v)$ is nonzero. The two functions $A_1,A_2$ are local coordinates by $s'b\,\partial_t q_v\ne0$ and the inverse to the graph map is regular there.

**No hidden points at infinity.** On either graph, take any sequence in the parametrizing open such that $A_1,A_2\to0$. Then $r$ tends to the indicated value, $q_v\to 1/3$, and we may take $t$ to a limit in $\mathbb P^1$. The homogeneous pair $N,M$ at the chosen $r$ has full degree and no base points. At $t=\infty$, $p_v$ tends to a finite nonzero value. Thus $d_v=1-q_v-p_v$ is bounded, contradicting $p_v q_v d_v=t$. At finite $t$ a pole of $p_v$ would force $d_v\sim-p_v$ and unbounded product. A finite zero of $p_v$ forces $t\to0$. At ten and near $(r,t)=(5,0)$ the formula for $p_v$ gives $p_v/t^2$ a nonzero regular value, so $q_v d_v=t/p_v$ would diverge. At $8i$ and $t=0$ we have $p_v=1$ and $q_v d_v=0$, inconsistent with $q_v\to1/3$ and $d_v\to-1/3$. Thus the only limits are the enumerated points with regular triples. The finite inverse torus map is proper over the torus, so the assertion holds for the inverse images as well. Density extends it to any resolution isomorphic at the enumerated points.

## 3. Compact boundary argument by extending the cocycle

Set $\Theta=\iota_{\rm Euler}(dx_0\wedge\cdots\wedge dx_5)$, and $e_2=2\operatorname{Res}(R^2\Theta/F^3)$ with the normal differential first. Only the $(2,2)$ component contributes on a smooth resolution of a surface. On the ordinary Jacobian opens use $V_j=\partial_{x_j}/F_j$ with $F_j=\partial_{x_j}F$. The corresponding cocycle on triples is
$$
 C_{ijk}=R^2\Theta(V_i,V_j,V_k,-,-).
$$
The factor $2$ cancels the factorial in the Carlson–Griffiths formula as recalled in [Villaflor Loyola, equation (5), p. 7](https://arxiv.org/pdf/1812.03964#page=7).

For the sign convention, in total differential $\delta+(-1)^p d$ in Čech degree $p$, let $I_i=\iota_{V_i}$ and $\omega=R^2\Theta$. Add the total differentials of $I_i\omega/F^2$ and $I_j I_i\omega/F$ to $2\omega/F^3$. The high-order poles cancel modulo terms on single opens of order at most two by $dF\wedge I_i\omega=\omega\bmod F$ and $dF\wedge I_jI_i\omega=(I_i-I_j)\omega\bmod F$. Remove any remaining second-order single-open poles by the same first contraction with a simple denominator. This leaves at most simple poles, logarithmic by closedness. On triples the numerator is $dF\wedge I_k I_j I_i\omega\bmod F$, giving the positive sign because $p=2$. Lower Čech degrees have residues of form degree above two. This also fixes the normalization for absolute periods regardless of a simultaneous reversal of residue convention.

For $\alpha\in\mathbb C^6$ put $A(\alpha)=\sum\alpha_j(w_j-c/6)$ and
$$
 V(\alpha)=\frac{\sum_j\alpha_j x_j\partial_{x_j}}{6 R A(\alpha)}.
$$
For the three chosen functions the first three coefficients vanish, and the last three are respectively $(-1,-1,-1),(0,1,0),(-1,0,1)$. All these lifts satisfy $dF(V)=1$ on their domains. The alternating formula $C$ is a cocycle on any combined cover because differences of lifts are tangent, and five tangent vectors in projective dimension four give zero. The ordinary opens can be restricted to $x_j F_j\ne0$, which still cover $X$ by the smoothness check. On them $V(e_j)=V_j$.

Let $Y$ be a smooth projective resolution, component by component, on which the torus boundary is normal crossing and the maps $A_1,A_2$ extend to morphisms into $\mathbb P^1$. We may preserve all the isolated points above. Use the opens
$$
 U_1=\{A_1\ne0\},\quad U_2=\{A_2\ne0\},\quad
 U_3=\{R\ne0,\ A_3\ne0\}.
$$
The first two include the respective poles. These three opens cover $Y$ by the no-escape assertion. On the common torus their cocycle is
$$
 C_{123}=-\frac{2}{6^5}
 \frac{d\log(w_0/w_2)\wedge d\log(w_1/w_2)}{A_1A_2A_3}.
$$
Indeed the three-column determinant in the last triple is $-2$. The lift denominators give $6^{-3}$ after canceling $R^3$ with the numerator and coordinate factors. Changing each logarithm of an $x$-ratio to one of a $w$-ratio supplies $1/6$.

**Why this three-open recipe computes a compact class.** Take its union with the six restricted Jacobian opens. The only pure new triple lies in $U_3$, hence in the torus. Every mixed triple is a sum of constant multiples of wedges of two logarithmic differentials of $x$-ratios times the three inverse $A$ factors. Any auxiliary index $j$ contributes
$$
 1/A(e_j)=6R/(x_j F_j).
$$
On its open the denominator is a unit in a local projective frame. On $U_1,U_2$ the other inverse factors are regular, including at poles. The logarithmic ratios have divisors supported on the torus boundary. In a normal crossing chart a wedge has at most one simple pole in each boundary coordinate, since $dz/z\wedge dz/z=0$. The section $R$ vanishes at least once on each such component. Consequently all the mixed entries extend holomorphically as ordinary two-forms on the indicated triple intersections. Their cocycle identity holds by density. Restricting this single cocycle to either subcover gives the same class in $H^2(Y,\Omega_Y^2)$. This argument uses no extension of the individual rational lifts to boundary vector fields and no decay estimate.

Choose radial cutoffs $\chi_j=\chi(A_j)$ equal to zero on a small disk and one outside a slightly larger disk, also one at infinity. The partition $\chi_1,(1-\chi_1)\chi_2,(1-\chi_1)(1-\chi_2)$ is subordinate once the disks are small. Its last support lies in the coordinate neighborhoods above. For the alternating cocycle the Dolbeault representative is $\sum\rho_i\bar\partial\rho_j\wedge\bar\partial\rho_k\wedge C_{ijk}$. This follows by twice contracting Čech indices with the partition. The coefficient multiplying $C_{123}$ is $2(1-\chi_1)\bar\partial\chi_1\wedge\bar\partial\chi_2$. In coordinates $z_j=A_j$ a term $h\,dz_1\wedge dz_2/(z_1z_2)$ therefore contributes $-h(0)$ after division by $(2\pi i)^2$. Angular integration takes the constant term, the two radial masses are one, and interleaving the holomorphic and antiholomorphic factors introduces a minus sign. This cancels the sign of the determinant above.


## 4. Independent finite trace

Write $p=p_u$. Direct differentiation of $p_u q_u d_u=1/u$ gives
$$
 d\log(w_0/w_2)\wedge d\log(w_1/w_2)
 = u\,dp_u\wedge dq_u
 =\frac{Z(\partial_r p_u)_u}{u\,p_u\,i\eta h_u}\,dr\wedge dt .
$$
On the chosen sheet $i\eta h_v=p_v-1/3$. Also $d_v-1/3=1/3-p_v$, so $g'=(1/3-p_v)\partial_t q_v$. It follows that
$$
 A_3\,\frac{\partial(A_1,A_2)}{\partial(r,t)}=2s'b^2g',\qquad
 Q=\frac{Z(\partial_r p_u)_u h_v}{2s'b^2 u p_u h_u(p_v-1/3)g'} .
$$
All derivatives of the first coordinate here hold $u$ fixed before specialization. In particular this calculation uses the abscissa itself and does not assume the prior differential multiplier.

Compute the residue sum on the $t$-line by reducing $Q$ modulo $n$, using $1/g'=m/n'$ at the roots. For the monic associate $t^k+a_1 t^{k-1}+\cdots +a_k$ the power sums start with $S_0=k$ and satisfy $S_j=-ja_j-\sum_{l=1}^{j-1}a_l S_{j-l}$ for $1\le j< k$. The program evaluates these Newton sums exactly.

| $c$ | $\sum 2s'b^2Q$ | $\sum Q$ | $(2\pi i)^{-2}\int_\Sigma e_2$ |
|---|---:|---:|---:|
| $10$ | $-2025/7$ | $-81/14$ | $-27/14$ |
| $8i$ | $-1296/5$ | $-81i/10$ | $-27i/10$ |

The final factor is $2\cdot 6^4/6^5=1/3$. There is one chosen sheet per root. An extra factor of two would be erroneous for this slice. This confirms the two absolute values, and with the stated convention the signs agree with the open calculation. The seventeen points in the second case differ from the sixteen points of H509 because the linear functions, and hence the finite slice, have changed.

## 5. What the audit establishes

The computation gives nonzero primitive algebraic classes on the two specific smooth fourfolds. Primitivity of $e_2$ follows by differentiating the primitive residue family against the flat hyperplane class. Subtracting $(\deg\Sigma/6)h^2$ thus preserves the pairing. The full inverse image is invariant. At Fermat, invariant degree-twelve monomials in the Jacobian ring have exponents equal modulo six, between zero and four, hence all equal to two. The primitive invariant $(2,2)$ dimension stays one by the equivariant Hodge bundles on the connected smooth pencil. This gives all rational invariant primitive Hodge classes there.

For the complement, [Chatzistamatiou, §1 and Theorem 2.3](https://arxiv.org/pdf/0804.2472#page=8) works with effective rational Chow motives and gives a Lefschetz twist of an effective summand for the complement of averaging on the smooth Dwork member. Here $n=5$, $\lambda=-c$ over $\mathbb C$, and the diagonal group is the one above. Taking Betti realization of the complementary projector, a rational degree-four Hodge class comes from a degree-two rational $(1,1)$ class on a smooth projective variety with an algebraic projector. The latter is a divisor class by Lefschetz $(1,1)$, and applying the correspondences preserves algebraicity. The remaining degrees follow from weak Lefschetz and duality.

**Scope.** This supplies a second mathematical derivation of the compact nonvanishing step for these two proposed special-fiber proofs. This internal review includes exact algebra checks. Formal verification remains separate. No issue with the earlier compact values was found. This argument alone does not prove the full period vectors, the open comparison or the claimed evaluations of the series. It supplies no surface for entry 13 and makes no general rational Hodge claim. The boundary extension method applies to a further surface as soon as the two rational functions have a finite simultaneous zero set on the torus, no escaping limits, and the third lift is nonzero there.
