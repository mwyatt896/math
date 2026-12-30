# Integral realization and calibration on the special sextic

> **Work in progress** · [Research overview](../../../README.md) · [Verification scope](../../../CHECKS.md)

**Hodge 45, synthesis. Written argument for independent checking, 20 December 2026.**

## 1. Claim and assumptions

Put $F=\sum_{i=0}^5 x_i^6-6tW,\ W=\prod x_i,\ X=X_t=V(F),\ t^2=-80$. Write $h$ for the hyperplane class, $G$ for the product-one diagonal phase group modulo scalars of order 1296, and $e_G$ for its average. Use integral cohomology for the cycle lattice, with cup products evaluated on the complex orientation. Let $f=\sum x_i^2$, let $Z$ resolve $Y=V(f,F)$ by blowing up the nodes and let $g:Z\to X$. For an integral divisor $A$ put
$$
 S=g_*[A],\qquad d=S\cdot h^2,\qquad P(S)=e_G S-\frac d6 h^2 .
$$
An integral cycle can be signed. Primitivity under cup product with $h$ is distinct from indivisibility in integral cohomology.

Use the written comparison in Hodge 44, especially H44b §§1–4 and H44d §§1–2, the node ranks in Hodge 44 §§2–3, the primitive Jacobian identification, and the Fermat plane calculation in the archived Universal Detection §4. Those geometric inputs are subject to review. The argument below gives, subject to them,

* an integral divisor with ruling differences of magnitude one at precisely 246 nodes and zero elsewhere,
* an integral algebraic primitive invariant class $v$ with $v^2=174150$,
* the entire image of the resolved section under primitive invariant projection,
$$
 \{P(g_*[A]):A\in\mathrm{Pic}(Z)\}=\mathbf Z\,v/81,\qquad
 \{v\cdot g_*[A]\}=2150\,\mathbf Z.
$$

Here $\mathrm{Pic}(Z)$ denotes divisor classes, mapped by $c_1$. The formulas determine the image even if $v$ were divisible. The H650 marked enclosure, used separately in B1, would identify $v=\pm\gamma_*$ and make it indivisible. No such enclosure or arithmetic Frobenius bound is used in §§2–6. We do not give equations for an irreducible representative.

## 2. The local normalization

Allow a smooth auxiliary cut of degree $a$ temporarily. Use the projective volume $\Omega=\iota_{\rm Euler}(dx_0\wedge\cdots\wedge dx_5)$ and normal-first adjunction throughout. At a node choose a homogeneous lift, fixing one nonzero coordinate at its lifted value. On $Q=V(f)$, take local coordinates $z_1,\ldots,z_4$, and at the point let
$$
 \Omega/df=J\, dz_1\wedge\cdots\wedge dz_4,\qquad
 H=\mathrm{Hess}(F|_Q).
$$
Here the quotient is adjunction, with the homogeneous frame understood. Write $\delta_p(A)$ for the difference of the two ruling degrees on the exceptional quadric $B_p$. Denote the two boundaries of H44b by $\Phi=\partial_2\partial_1$. In the chosen frames its dual row has the form
$$
 r_p(A)=C\,\delta_p(A)\,J_p/\sqrt{\det H_p}.
 \tag{1}
$$
The two choices of orientation of the rulings correspond to the two signs of the square root. One common nonzero constant $C$ suffices. This last assertion is essential for the comparison of distinct cuts.

Here are the details behind the normalization. The dual of the second boundary is the conormal boundary $H^1(\Omega_Z^1)\to H^2(\mathcal O_Z(-Z))$, with $Z$ a divisor in the blown-up fourfold. The dual of the first is restriction to $B_p$. Mapping the conormal sequence to that of $B_p$ in its exceptional projective three-space gives the boundary into $H^2(B_p,\mathcal O_{B_p}(-2))$. The Euler sequence on projective three-space restricted to the quadric shows that the image in $H^1(\Omega^1_{B_p})$ is the span of the hyperplane class $(1,1)$. The boundary therefore reads the difference, with a fixed nonzero multiplier on a standard quadric.

To track its dual frame, write $z=r(1,u_2,u_3,u_4)$. The local volume on the blowup after dividing by $r^3$ has leading coefficient $J$ in $dr\,du_2\,du_3\,du_4$. The equation for the strict transform is $F|_Q/r^2$, with leading equation $q(1,u)$, $q(z)=z^t H z/2$. The adjunction identifying $\mathcal O((a+6)h)|_{B_p}$ with $K_{B_p}(Z)$ divides this volume by the normal differentials of the strict transform and exceptional divisor, retaining the twist by $Z$. Thus a unit evaluation coordinate pairs through the standard quadric residue with coefficient $J$. Under $z=Lz'$ taking the Hessian to a fixed form, the numerator gains $\det L$. The quadratic equation is now the same fixed equation, and $(\det L)^2=\det H_{\rm std}/\det H$. The orthogonal involution swapping the rulings changes the sign. This proves (1), including compatibility between the linear and quadratic auxiliary cuts. The $c_1$, comparison and boundary conventions contribute only a common scalar. The other factor in the pullback is already prescribed by H44b,
$$
 \langle \chi(P),S\rangle=\sum_p r_p(A)\lambda_p P(p),\qquad df=\lambda_p dF .
 \tag{2}
$$
In particular the Hessian in (1) is on $Q$.

For the quadratic cut one obtains the following entries. Here $i^2=-1$, $a_0=-20/t$ and $a_0^2=-5$. Permutation and sign choices change the square-root conventions but preserve the listed squares.

| Active | Representative | $J^2$ | $\det H$ | $J/\sqrt{\det H}$ up to sign |
|---|---|---|---|---|
| 2 | $(1,i,0,0,0,0)$ | $-1/4$ | $6^4$ | $i/72$ |
| 4 | $(1,1,i,i,0,0)$ | $-1/4$ | $24^2\cdot36\cdot81$ | $i/2592$ |
| 6 | $(1,1,1,1,1,a_0)$ | $-5/4$ | $216^4\cdot5$ | $i/93312$ |

Fix the last displayed nonzero coordinate and eliminate a coordinate of value one. The constrained Hessian is the restriction of $F''-\lambda^{-1}f''$. On support two it is $-6I$. On support four the active block is $24(I+uu^t)$, $u=(1,i)$, and the inactive block has diagonal $-6$ and off-diagonal $-6t$ times the active product. On the torus the four-dimensional matrix is $-216(I+\mathbf1\mathbf1^t)$. These computations give all three determinants. Choose the orders of the rulings so the entries in the last column have the indicated signs.

## 3. Which integral rows occur?

**Saturation.** Take the compact exterior $U$ of the nodes with boundary $L$ the disjoint union of links. The neighborhoods glued to $U$ in $Z$ retract to the exceptional quadrics. On each, restriction to the link is onto in degree two, by the Gysin sequence of the circle bundle with Euler class $(-1,-1)$. The quotient $\mathbf Z^2/\mathbf Z(1,1)$ is identified with $\mathbf Z$ by degree difference. By Mayer–Vietoris every degree-two integral class on $U$ extends to $Z$. By Poincaré–Lefschetz duality the restriction image in $H^2(L,\mathbf Z)$ corresponds to
$$
 \ker\big(H_3(L,\mathbf Z)\longrightarrow H_3(U,\mathbf Z)\big).
$$
This kernel is saturated. Indeed smooth the complete intersection by a general small change of the sextic nonvanishing at the finitely many nodes, keeping $Q$ fixed. Away from disjoint balls the exterior is unchanged up to diffeomorphism by smooth proper triviality with boundary. The local smoothing $\sum z_j^2=\epsilon>0$ in a ball is a disk tangent bundle of $S^3$, with $z=x+iy$ mapping to $(x/|x|,y)$, since $x\cdot y=0,\ |x|^2=\epsilon+|y|^2$. Its boundary is the sphere bundle. Triviality of $TS^3$ makes the link-to-fiber map an isomorphism on integral $H_3$. In the Mayer–Vietoris sequence for the smoothing this gives an injection of $H_3(U)$ into $H_3$ of the smooth complete intersection. The latter is torsion-free by integral weak Lefschetz in degree two in homology, universal coefficients and integral duality in real dimension six. The kernel is therefore saturated. Finally $H^2(Z,\mathcal O_Z)=0$ by H44d §1, so all integral classes in $H^2(Z)$ come from line bundles by the exponential sequence and projectivity.

**Complex span and normalization.** By Serre duality the complex span of divisor rows in (1) equals the annihilator of the octic evaluation image by H44b. More explicitly, $\ker\Phi=E_8$ and the row span is $E_8^\perp$. H44 gives six independent rows indexed by the six one-factorizations of $K_6$. A factorization is a partition of the 15 edges into five perfect matchings. Multiply each row of pattern means by 16 and divide by the number of sign choices per pattern. Its entries on individual nodes are
$$
 -1296,\quad 36\,\mathbf1_{\text{matching selected}},\quad 1
$$
on supports two, four and six. Remove the common constant $Ci/93312$ in (1). The corresponding degree differences are now
$$
 -1,\quad\mathbf1_{\text{matching selected}},\quad 1 .
$$
These are integral, hence occur by saturation. There are $30+5\cdot24+96=246$ nonzero differences. The use of saturation avoids an unknown index in the lattice.

**Full lattice.** For row coefficients $c_1,\ldots,c_6$ let $n=\sum c_i$. The differences are $-n$, one of $c_i+c_j$, and $n$, respectively. In fact each matching is in two factorizations and every pair shares one matching, as recorded in the archived incidence checks. Every pair sum occurs. Recover $2c_i$ as $(c_i+c_j)+(c_i+c_k)-(c_j+c_k)$. Integral pair sums imply that all $2c_i$ are integers of the same parity. Conversely this condition gives integral pair sums and integral $n$. Thus the exact lattice in these coordinates is
$$
 \mathbf Z^6+\mathbf Z(1/2,\ldots,1/2).
$$
In particular $n$ runs over every integer. The symbol $n$ here counts torus degree difference, with its sign. H650 uses a different integer.

## 4. A comparison with a Fermat plane

Use the linear cut $f_0=\sum_{j=0}^2(x_{2j}-i x_{2j+1})$ at $t=0$ and its plane $\Pi$ with the three terms zero separately. Every singular point of the cut is projectively
$(ir_0,s_0,ir_1,s_1,ir_2,s_2)$ with $r_j^5=s_j^5=1$ and $\sum r_j=\sum s_j$. This follows by proportionality of gradients. The ambient diagonal Hessian is invertible and its pairing with the radial vector is a multiple of $df_0$. Its restriction to the affine cone hyperplane has exactly the radial radical. All projective singularities are nodes.

The plane meets precisely the 25 nodes with $r_j=s_j,\ s_2=1$, and the exceptional curve of its strict transform there is a line of one ruling. Put $x_{2j+1}=u_j,\ x_{2j}=iu_j+v_j,\ u_2=1,\ v_2=-v_0-v_1$. The plane is $v=0$. The density $J$ is a constant of magnitude one, up to sign, by the unit coordinate Jacobian. At these nodes the Hessian in $(u_0,u_1,v_0,v_1)$ has block form
$$
 \begin{pmatrix}0&M\\ M^t&D\end{pmatrix},\qquad
 M=\operatorname{diag}(30i s_0^4,30i s_1^4).
$$
Complete the mixed quadratic form by a shear in $u$ followed by the linear map determined by $M$. This preserves the marked isotropic plane and normalizes the form with determinant $1/\det M$. Thus there is a common sign across all 25 nodes when the square root is taken as $\det M=-900s_0^4s_1^4$. Here $\lambda_0=1/(6i)$, $W^2=-s_0^4s_1^4$. These powers cancel.

Put $\xi_t=\chi_t(W^2)$, $p_0=\langle\xi_0,\Pi\rangle$. At the special parameter only the 96 torus nodes contribute to (2), each with $W^2=-5$, $\lambda=1/63$. The ratio is therefore
$$
 \frac{\langle\xi_t,S\rangle}{p_0}
 =\pm n\,\frac{96}{25}\frac{5\cdot 6}{63}\frac{900}{93312}
 =\pm n\,\frac{10}{567}.
$$
The only ambiguity is a common orientation. The constant $C$ cancels. By the Fermat orbit intersection count $(e_G\Pi)\cdot\Pi=1/3$, so $\Gamma_0=e_G\Pi-h^2/6$ has square $1/6$.

## 5. The moving cup product

One must divide by the changing square of $\xi_t$. Here this can be done algebraically. With the normalization of H44b and $F_j=\partial_j F$, the trace of $\xi_t^2$ is a fixed nonzero scalar times the trace on projective space of
$$
 \frac{W^4\Omega}{F_0F_1F_2F_3F_4F_5}.
 \tag{3}
$$
We supply the normalization argument to rule out a parameter-dependent multiplier. On the cone over $X$ split $dF$ by $v_j=\partial_{x_j}/F_j$. Contractions of $\Omega$ descend with their indicated twists because they are horizontal. On $X$ one has $dF\wedge\Omega=0$ by Euler's identity. Applying the two exterior boundaries on this cover gives the Čech representative $P\,\iota_{v_k}\iota_{v_j}\iota_{v_i}\Omega$ on a triple overlap, up to one fixed sign. Indeed the first local lift is $P\iota_{v_i}\Omega$, and the successive differences are the normal wedge of the next contracted expression by the contraction rule.

On a fivefold overlap, multiply two such representatives sharing the middle index $k$. Modulo $dF$, one can use $v_k$ as the common normal and the four differences $v_j-v_k$ for the other indices as tangent vectors. Wedging the two complementary contractions of the four-volume gives, up to the fixed permutation sign, the contraction of all five vectors into $\Omega$ times the adjunction generator of $K_X$. This is the elementary four-volume identity, checked on a basis and extended by multilinearity. For the set of indices omitting $j$, the scalar is therefore $\pm(-1)^j W^4 x_j/\prod_{i\ne j} F_i$. Use these scalars to lift the cocycle to $K_{\mathbf P^5}(X)=\mathcal O$ using the volume generator. Taking its alternating difference introduces $\sum x_j F_j=6F$. Dividing by $F$ gives (3) up to a fixed sign and factor 6. The adjunction trace commutes with the boundary. This is the same kind of cup calculation as in Movasati–Villaflor, §7.7 [1].

Compute (3) modulo every power of $t$ at zero. Over this nilpotent thickening the partial-derivative cover equals the coordinate cover since $F_i/6=x_i^5-tW/x_i$. Expand the inverses on the total overlap as finite geometric series at each order. A term with multiplicities $m_i$ has variable exponents $-1+\sum_j m_j-6m_i$ after canceling $W^4$. The only Laurent monomial contributing to the top trace has all exponents $-1$, hence $m_0=\cdots=m_5$. The trace divided by its nonzero Fermat value is $\sum_{r\ge0}t^{6r}$. Since the coherent trace is algebraic on the smooth parameter open set (the six partials have no common projective zero there), equality of the formal expansions gives
$$
 \frac{\xi_t^2}{\xi_0^2}=\frac1{1-t^6}.
$$
Only a formal-series identity has been used. No numerical continuation is required.

## 6. Integral cycle and its image

The invariant primitive complex $(2,2)$ space has dimension one. For example compute the invariant degree-12 Jacobian part at Fermat, then use the constant ranks of the finite group projectors on the smooth pencil. By §5, $\xi_t$ spans it. Hence the square of the orthogonal projection is the square of the pairing divided by $\xi_t^2$. For a row with $n=1$ this gives
$$
 \Gamma=P(S),\qquad
 \Gamma^2=\frac16\left(\frac{10}{567}\right)^2(1-t^6)
          =\frac16\left(\frac{10}{567}\right)^2\,512001
          =\frac{2150}{81}.
$$
Every other row projects to $n\Gamma$ by the linear pairing formula. The denominator still needs to be removed by an integral cycle.

The stabilizer $K$ of $Q$ consists of the 16 even signs modulo common negation. They preserve $F,f,\Omega$ and act on the node values by permutation in the normalized frames, since the only compensating scale for the sign choices is $\pm1$ and the evaluation degree is eight. The individual row coefficients in §3 are constant on these orbits. Equation (2) for **all** degree-12 polynomials therefore shows $\sigma_* S-S$ pairs trivially with all primitive $(2,2)$ classes for $\sigma\in K$. It has zero degree and is itself of type $(2,2)$. Nondegeneracy gives equality in rational cohomology.

Choose one representative per coset. The integral cycle $L=\sum_{\sigma\in G/K}\sigma_* S$ represents $81 e_G S$. Its square satisfies
$$
 L^2=81^2\Gamma^2+(81d)^2/6=174150+(81d)^2/6.
$$
Since $L^2$ is integral, $d$ must be even. Consequently
$$
 v=L-\frac{81d}{6}h^2
$$
is represented by an integral algebraic cycle, has square 174150, and $v=81\Gamma$. The cycle by which the degree is removed may be taken to be any linear section of codimension two with the stated multiplicity. This proves the claims of §1. In particular $v\cdot S=2150$ for the chosen $S$, although the primitive projection $P(S)$ itself is fractional.

## 7. What still needs checking

The identity $174150=86\cdot45^2$ does not alone certify indivisibility. There is a quick second test independent of the H309 lattice. If $v=bw$ with $b>0$ integral and $w$ integral, $b^2$ divides $174150$, so $b\mid45$. But $v\cdot S=2150$ also forces $b\mid2150$. Thus $b\mid5$ and the only possible generator squares are **6966 and 174150**. This uses neither periods nor Frobenius. Using the H309 marking and the geometric identification of the H650 test, the separate computation in B1/Marked.md and the rounding in B1 §3 give the marked vector up to sign, hence exclude 6966. In that case the H650 integer multiplying $\gamma_*/162$ is exactly $\pm 2n$ on the section. This answers the local attainment question for this section only. There may be other cycles on $X$ with smaller nonzero projected coefficient.

The highest priority independent checks are the normalization in (1), the old kernel and pullback diagrams, the integral saturation step and the comparison of the two trace conventions in §§4–5. The checks in calibration.py recompute the constrained Hessians on all 486 nodes and the 25 plane contributions over each of three finite fields, then use exact fractions for the ratio. Calibration.lean checks arithmetic consequences only. Neither verifies the geometric comparison.

[1] [Movasati and Villaflor, *A course in Hodge theory*, §7.7, cup product for hypersurfaces](https://www.mat.uc.cl/~roberto.villaflor/pdf2/res/33CBM17.pdf#page=144). See also [Rossi, *Deforming geometric transitions*, local smoothing discussion](https://arxiv.org/pdf/1304.1695#page=8) for the topology of the node. See the [quadric calculation](../../Hodge44/Hodge-44.md) and [lattice calculation](../B1/Lattice45.md).
