# A compact residue calculation for the full inverse surface

> **Work in progress** · [Research overview](../../README.md) · [Verification scope](../../CHECKS.md)

Take the surface of §§1–2 and the appendix of *A surface on the Dwork sextic at parameter 10*. Write $R=\prod x_i$, $F_X=\sum x_i^6-10R$ and use the Euler contraction of the ordinary affine volume for $\Omega_{\rm std}$. With the tube residue divided by $2\pi i$, the result is

$$
\boxed{\left|(2\pi i)^{-2}\int_\Sigma
 2\operatorname{Res}\frac{R^2\Omega_{\rm std}}{F_X^3}\right|
 =\frac{27}{14}.}
$$

The cohomological input is the compact Carlson–Griffiths formula in H437, including its factorial and top trace convention. The computation uses the explicit rational maps to locate twelve points and evaluate a trace. The boundary argument is essential because the three chosen affine Jacobian functions need not give a projective cover.

## 1. Three functions and a finite fiber

On $R\ne0$, set

$$
 w_i=x_i^6/R,\quad s=w_0+w_1+w_2,\quad b=10-s,\qquad
 A_1=s-5,\quad A_2=w_3-5/3,\quad A_3=w_4-w_5 .
$$

Write $C=u^2-Tu+P$ and $\eta^2=uC$. Let $b(p_v,q_v,r_v)$ be the last three $w_i$. With the partner polynomials from the appendix write $C_v$ for the degree-six polynomial and $t=u/(sb)^3$. Then

$$
 p_v=-td/C_v,\qquad
 A_3=b(q_v-r_v)=
 \frac{i\eta\, b p_v J_v}{32 t^3s^9(s-10)^3 W^3}.
$$

Indeed $q_v-r_v=p_v B_v/v^2$ with $B_v=2Y_v+vX_v+v^2$. The factor $t^{-3}$ uses $v=1/t$.

At $s=5$, $t=u/15625$. The primitive integral polynomial proportional to $C_v+3td$ is

$$
\begin{aligned}
 f(u)={}&407u^6-2429550u^5+1700740625u^4-298814062500u^3\\
 &+34577666015625u^2-1201354980468750u+15016937255859375.
\end{aligned}
$$

The companion program Compact501.py verifies the following exact univariate facts at $s=5$.

* $C_v$ and $td$ are coprime of degree six, and $f$ is squarefree of degree six.
* $f$ is coprime to $u(u-27)(15625-27u)C$ and to each of the first section's $D,L_0,H,J$ and the partner's $W,d,C_v,J_v$. For $J_v$ the quotient in the appendix is evaluated after cancellation at fixed $t$.

Consequently the two equations $A_1=A_2=0$ on the parametrized locus give six values of $u$, each with two distinct sheets. All formulas for the two points are regular there and the triples have nonzero product. The sheets are separated by $A_3$, which changes sign and never vanishes there. Locally $s,u$ recover the base coordinates from the triples and $\eta$ is recovered using $A_3$. The identities for this inverse hold on the closure wherever their denominators are units, by density. Hence these are smooth points on the image. They belong to the declared closure even if the chosen open of the $s$-line omitted $5$, since the graph on the regular locus of the formulas is in the closure by density. The map of tori is étale of degree $6^4$, so all twelve points lift with that multiplicity. On each lift

$$
 \frac{\partial(A_1,A_2)}{\partial(s,u)}
   = b\,\partial_u p_v\ne0.
$$

Here and below $\partial_u$ holds $s$ fixed.

There is a stronger assertion. On the given surface the simultaneous small values $|A_1|,|A_2|\le\epsilon$ stay inside disjoint coordinate neighborhoods of these points for sufficiently small $\epsilon>0$. Take a sequence in the original dense parametrized locus with both functions tending to zero. Pass to a subsequence with $u$ convergent in $\mathbb P^1$. Near $s=5$ the polynomials defining $p_v$ have coefficients regular in $s$ and degree at most six in $u$. Their degree-six homogenizations have no common zero on this fiber. Thus $p_v\to1/3$ forces the limiting $u$ to be a root of $f$, whose leading coefficient excludes infinity. The equation for $\eta$ and the two regular point formulas then give one of the twelve limits. The torus covering is finite, hence proper over the torus. This excludes escape in the inverse image as well. Density extends the argument to the torus of the closed surface. It also works on a resolution isomorphic over these smooth neighborhoods. Shrink $\epsilon$ further so that $A_3$ stays bounded away from zero there and each chart contains the full closed $\epsilon$-bidisk in $(A_1,A_2)$.

## 2. The Jacobian lifts

For any coefficient vector $a=(a_0,\dots,a_5)$ put

$$
 A(a)=\sum a_j(w_j-5/3),\qquad
 V(a)=\frac{\sum a_j x_j\partial_{x_j}}{6R A(a)} .
$$

On its domain $dF_X(V(a))=1$. The vectors for our three functions have first three entries zero and last three entries

$$
 (-1,-1,-1),\quad (1,0,0),\quad (0,1,-1).
$$

Use also the six standard basis vectors for an auxiliary cover. Their homogeneous denominators $x_j F_j=6x_j^6-10R$ with $F_j=\partial F_X/\partial x_j$ have no common zero on $X$. At $R=0$ at least one $x_j$ is nonzero, and at $R\ne0$ the product of the six $w_j$ excludes all six being $5/3$. On its open $V(e_j)=\partial_{x_j}/F_j$.

By H437, up to the common convention for the cohomological comparison, the relevant Čech cocycle on any triple is

$$
 \theta_{ijk}=R^2\Omega_{\rm std}(V_i,V_j,V_k,-,-).
$$

In particular, expanding the determinant on the torus gives

$$
 \theta_{123}=-\frac{2}{6^5}\,
 \frac{d\log(w_0/w_2)\wedge d\log(w_1/w_2)}
      {A_1 A_2 A_3}.
$$

In the determinant with columns Euler, three lifts, two tangent vectors, moving the tangent columns immediately after Euler takes six swaps. The last-three-entry determinant is $-2$. Factoring all the $x_j$ out of the affine volume supplies $R$, cancelling the last power of $R$ in the three lifts. The two ratios of $x_j$ in the remaining minor change to ratios of $w_j$ at cost $6^{-2}$. More generally every $\theta_{ijk}$ on the torus is a constant linear combination of wedges of two logarithmic differentials of $x$-ratios divided by its three affine $A$ functions.

## 3. Localization on the compact resolution

Work componentwise on a smooth projective resolution $Y$ of the surface. Resolve further so that the support of the pullback of $R=0$ together with the zero and pole divisors of $A_1,A_2$ has simple normal crossings. These operations can preserve the indicated coordinate neighborhoods, since $A_1,A_2$ are already transverse there. Every component meets the original dense locus by the cycle definition.

Choose a smooth radial cutoff $\chi(z)$ which is zero for $|z|\le\epsilon/2$ and one for $|z|\ge\epsilon$. In the torus set $\chi_i=\chi(A_i)$ and take the partition

$$
 \rho_1=\chi_1,\qquad \rho_2=(1-\chi_1)\chi_2,\qquad
 \rho_3=(1-\chi_1)(1-\chi_2).
$$

It is subordinate there by the finite-fiber argument. Let $\mu=|R|/\|x\|^6$ and $\lambda_\delta=\lambda(\mu/\delta)$ for a fixed smooth cutoff equal to zero up to $1$ and one from $2$ onward. On $Y$ use the following nine weights.

$$
 \lambda_\delta\rho_i\quad(1\le i\le3),\qquad
 (1-\lambda_\delta)\psi_j\quad(0\le j\le5),
$$

Here $\psi_j$ is a fixed smooth partition on the compact resolution with supports inside the auxiliary opens $x_j F_j\ne0$. Thus both $|x_j|$ and $|F_j|$ are bounded below by positive constants on the corresponding supports for $\|x\|=1$. Extend the first weights by zero near the boundary. Let $\sigma$ denote the combined weights. The top Čech-to-Dolbeault representative, up to a common sign, is

$$
 \sum_{i,j,k}\sigma_i\,\bar\partial\sigma_j\wedge\bar\partial\sigma_k
                       \wedge\theta_{ijk}
$$

with ordered indices. Its integral is independent of $\delta$.

Every term using an auxiliary index tends to zero in integral as $\delta\downarrow0$. Indeed these terms are supported in $\mu\le2\delta$. On the support of $\psi_j$ or its derivative,

$$
 |A(e_j)^{-1}|=\left|\frac{6R}{6x_j^6-10R}\right|\le K\mu .
$$

Any active first or second torus weight or derivative requires $|A_i|\ge\epsilon/2$ for its own index. The third weight and its derivatives vanish near the boundary. Thus each such cocycle has a coefficient $O(\mu)$ in front of holomorphic logarithmic wedges. The holomorphic logarithmic poles occur only over $R=0$. In normal crossing coordinates the antiholomorphic differentials of the weights have bounded coefficients in the logarithmic frame, uniformly in $\delta$. Explicitly,

$$
 \bar\partial\lambda_\delta
 =(\mu/\delta)\lambda'(\mu/\delta)\,\bar\partial\log\mu,\qquad
 \bar\partial\chi_i
 =\tfrac12 |A_i|\chi_{\rm rad}'(|A_i|)\,
           \frac{\bar\partial\overline{A_i}}{\overline{A_i}}.
$$

The scalar prefactors are uniformly bounded. The logarithmic differentials have the asserted form by the local monomial-times-unit expressions for $R$ in a projective chart and for $A_i$.

Write locally $\mu$ as a smooth positive factor times $\prod_{j\in V}|z_j|^{m_j}$, $m_j\ge1$, where $V$ indexes components over $R=0$. If $H$ indexes the remaining normal crossing components, the absolute density is bounded by a constant times

$$
 \prod_{j\in V}|z_j|^{m_j-2}\prod_{j\in H}|z_j|^{-1}
$$

against smooth volume. A horizontal component can give only an antiholomorphic logarithmic pole. This bound is integrable in complex dimension two. Dominated convergence proves the claim, including intersections of boundary components.

The surviving terms use all three torus indices, so they are supported away from the boundary where $\lambda_\delta=1$ for small $\delta$. With the displayed ordered-index convention their sum is

$$
 2(1-\chi_1)\,\bar\partial\chi_1\wedge\bar\partial\chi_2
                      \wedge \theta_{123}.
$$

Indeed the ordered sum gives $2\bar\partial\rho_1\wedge\bar\partial\rho_2$ times the cocycle. In coordinates $z_1=A_1,z_2=A_2$, if $\theta_{123}=h\,dz_1\wedge dz_2/(z_1z_2)$ then the integral over this bidisk divided by $(2\pi i)^2$ is $-h(0)$. Moving $dz_1$ past the second antiholomorphic factor gives the minus sign. Angular integration keeps the constant term of $h$ and the radial weights have integrals $\int_0^1 2(1-y)\,dy=1$ and $\int_0^1dy=1$. The sign is common to all points. This proves the compact localization with no unaccounted contribution at infinity.

## 4. Rational trace

Let $p,q,r$ be the first normalized triple, so $u=1/(pqr)$, $p+q+r=1$. Direct differentiation gives

$$
\begin{aligned}
 d\log(w_0/w_2)\wedge d\log(w_1/w_2)
 &=u\,dp\wedge dq
 =\frac{dp\wedge du}{up(q-r)}\\
 &=\frac{\partial_s X_u}{2Y_u+uX_u+u^2}\,ds\wedge du.
\end{aligned}
$$

The last equality uses $X_u=-u/p$ and $2Y_u+uX_u+u^2=u^2(q-r)/p$. At the twelve points the coefficient is $-144i/\eta$. For an independent check at $s=5$, use the first section's notation and evaluate its polynomials at this value after differentiation at fixed $u$. Then

$$
 H=(u-27)^4(u^2+690u+50625),\qquad D=CH^2,\qquad
 (\partial_sL_0)D-L_0(\partial_sD)=-288JH.
$$

Substitution into $X_u=-uL_0/D$ gives the displayed coefficient. These identities are also checked by the companion calculation.

After dividing that coefficient by $A_3$ and the Jacobian $b\,\partial_u p_v$, we obtain the same rational value on both sheets,

$$
 Q(u)=
 \left.
 \frac{-144\cdot32\, t^3s^9(s-10)^3W^3}
 {uC\,b^2p_vJ_v\,\partial_u p_v}
 \right|_{s=5,\ t=u/15625}.
$$

Here $\partial_u p_v$ means the derivative after setting $t=u/(sb)^3$. The denominator is a unit modulo $f$. Compute in $\mathbb Q[u]/(f)$ by ordinary Euclidean division. For $r_Q=Q\bmod f$, Lagrange interpolation gives

$$
 \sum_{f(\alpha)=0}Q(\alpha)
 =\frac{[u^5]\big((r_Q f')\bmod f\big)}{[u^6]f}
 =-\frac{81}{28}.
$$

Compact501.py checks the last equality both by this formula and by the trace of the multiplication matrix. Counting the torus lifts and the two sheets, the absolute period is therefore

$$
 6^4\cdot\frac{2}{6^5}\cdot 2\cdot\frac{81}{28}=\frac{27}{14}.
$$

This proves nonvanishing of the compact surface pairing using the explicit graph. The computation does not identify a full cohomology direction or fix the global sign of the cohomological comparison. Run the standalone check with Python 3 and SymPy, with assertions enabled.
