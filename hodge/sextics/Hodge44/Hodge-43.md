# A quadric section of the Dwork sextic at $t^2=-80$

> **Work in progress** · [Research overview](../../README.md) · [Verification scope](../../CHECKS.md)

**Hodge 43 · Research note for independent review · 20 December 2026**

## Result and status

Let $W=x_0x_1x_2x_3x_4x_5$. Consider the smooth fourfold and the quadric in complex projective five-space

$$
 X_t=V(F),\qquad F=\sum_{j=0}^5x_j^6-6tW,\qquad
 Q=V(f),\qquad f=\sum_{j=0}^5 x_j^2,\qquad t^2=-80.
$$

**Proposed fixed-fiber theorem.** The image of the rational algebraic surfaces in the product-one diagonal invariant primitive part of $H^4(X_t,\mathbb Q)$ is a line. Consequently every rational Hodge class on this fourfold is algebraic. The same conclusion holds for $t^6=-512000$ by a change of coordinates.

The main evidence is an exact obstruction to interpolation on $Y=X_t\cap Q$ and a direct geometric argument converting that obstruction to a nonzero period of a surface class. The evaluation calculation has several independent checks. The geometric deduction below is a proposed proof for external review. Parts of the algebra are checked in Lean. The full theorem has not been formalized or independently certified. No claim of priority, integral Hodge theorem, explicit equations of an irreducible detecting surface, or general solution of the Hodge conjecture is made.

The argument needs no prior rationality of the predicted Hodge line, historical height estimate, numerical period enclosure, or assumed identification of an integral generator. In particular, existence of the line and identification with a specific signed lattice vector are separate questions.

## 1. A positive test on the actual fiber

Write $\Omega=\iota_{\sum x_i\partial_i}(dx_0\wedge\cdots\wedge dx_5)$, and let $S_d$ denote degree-$d$ forms. At each node choose a representative and define $df=\lambda dF$. Consider

$$
 E:S_4\oplus S_8\longrightarrow \mathbb C^N,\qquad
 (G,H)\longmapsto (G(p)-\lambda_pH(p))_p,\qquad
 b=(\lambda_p^2 W(p)^2)_p.
$$

Our exact results are

| Section on $X_t$ | Nodes | Rank of $E$ | Rank with $b$ | Defect |
|---|---:|---:|---:|---:|
| Previously tested matched cubic | 486 | 478 | 478 | 8 |
| Symmetric quadric $Q$ | 486 | 480 | 481 | 6 |

The cubic has different ordinary degrees, as specified in the Round 42 notes. Its four visible probe directions miss the target. For the quadric the positive rank change can be proved without computing the full ranks.

### 1.1. Singularities

The sextic is smooth. Its gradient equations off the coordinate hyperplanes would imply $x_i^6=tW$ for all $i$, forcing $t^6=1$. At a coordinate zero, a nonzero coordinate has nonzero sextic derivative. The quadric is smooth as well. Thus all multipliers at singular points are nonzero. Put $y_i=x_i^2,\ v=tW,\ L=1/(3\lambda)$. Multiplying the gradient equations by the coordinates gives

$$
 \sum_i y_i=0,\qquad y_i^3=L y_i+v,\qquad v^2=t^2\prod_i y_i .
$$

At the boundary $v=0$. Scale to $L=1$. The nonzero entries of $y$ are balanced signs, so support size is two or four. There are at least two zeros, which also makes all the original gradient equations hold. The counts are $15\cdot2=30$ and $15\cdot3\cdot8=360$, identifying opposite sign patterns in $y$ by projective scaling.

In the torus label the three roots of $Z^3-LZ-v$ by $a,b,c$, allowing coincident roots. Let $i\ge j\ge k$ be their assigned multiplicities among the six entries, allowing zero counts. Then $a+b+c=ia+jb+kc=0$. For equal multiplicities one gets $t^2=1$. Otherwise $(a,b,c)$ is proportional to $(j-k,k-i,i-j)$. The quotient $(abc)^2/(a^i b^j c^k)$ must be $-80$. The partitions $600,411,330$ force a zero root. The partitions $420,321$ give 1. Only $510$ works. Consequently, up to permutation and scaling,

$$
 y=(1,1,1,1,1,-5),\qquad v=-20,\quad L=21,\quad \lambda=1/63.
$$

There are $6\cdot16=96$ projective nodes. Among the 64 square-root choices, 32 have the required product and common negation identifies pairs. Conversely the normalized equations imply the original gradient and section conditions.

At the boundary the Hessian of $(F-3f)/6$ on active coordinates is $4I$. The tangent hyperplane there is $x^\perp$ and its radical is precisely the radial direction. The inactive block is $-I$ at support two. At support four it has determinant $1-t^2\prod_{\rm active} y_i=81$. There are no mixed terms. In torus coordinates $y$ the Hessian of $F/3$ is

$$
 \operatorname{diag}(2y_i+v/y_i^2)-(v/2)(1/y_i)_i(1/y_i)_i^{T}.
$$

Set the exceptional differential to zero to remove the radial direction. On the other five differentials of sum zero the form becomes $-18$ times their dot product, nondegenerate. All 486 points are ordinary double points. In particular $Y$ is a nodal complete intersection.

### 1.2. The functional

Write $A_s$ for the arithmetic mean over the nodes of support size $s$ in the chosen normalization. Define $p_j=\sum y_i^j$ and

$$
 T=-135 A_2+15 A_4+7 A_6.
$$

The even sign changes and permutations preserve the three orbits. The remaining fourth-root boundary scalings do not affect values of total weight four. Averaging forces all six coordinate exponents to have the same parity. The all-odd part of an octic averages to a multiple of $Wp_1=0$. The even parts are symmetric forms in $y$ of degrees two or four. As $p_1=0$, only $p_2,p_4,p_2^2$ are needed.

| Support | Number | $p_2$ | $p_4$ | $\lambda p_2^2$ | $\lambda^2 W^2$ |
|---|---:|---:|---:|---:|---:|
| 2 | 30 | 2 | 2 | 4/3 | 0 |
| 4 | 360 | 4 | 4 | 16/3 | 0 |
| 6 | 96 | 30 | 630 | 900/63 | −5/3969 |

The root equation implies $\lambda p_4=p_2/3$. Thus $T$ kills every ordinary column, whereas

$$
 \boxed{T(b)=-5/567\ne0.}
$$

Equivalently the per-node integer weights in support order $2,4,6$ are $(-432,4,7)$, after multiplication by 96. They give $-3360$ on $63^2 b$. The full signed list was checked independently on 126 quartics and 1,287 octics. The Lean theorem OrbitKernel.everyExponent proves the combinatorial split for every exponent list of length six with either total degree. In the mixed case flipping the indicated pair reverses the monomial sign. In the all-odd case the residual list after factoring out W consists of a single exponent one in the squared coordinates. In the even case the positive half-exponents fit into four slots and the ordered moment test vanishes. The passage from group averaging on the geometric nodes to those moments is a written argument. This is an obstruction to polynomial interpolation over $\mathbb C$, irrespective of any interpretation by periods.

### 1.3. The rank computation

The quartic block is redundant. Every quartic $G=\sum f_j B_j$, with $f_j=\partial_j f$ and cubic $B_j$, has values $\lambda\sum F_jB_j$ at the nodes. After division by $\lambda$, it suffices to evaluate octics.

The even sign group modulo common negation has 16 characters. Label them by the empty set and the 15 pairs $A$, identifying a subset with its complement $B$. A character block has columns of the form $x_A y^d$ and $x_B y^e$, where $x_A=\prod_{i\in A}x_i$ and the displayed powers of $y$ stand for all monomials of total degree $d=4-|A|/2,\ e=4-|B|/2$. Use one row per squared pattern on which at least one of these factors is nonzero. Each orbit contributes one row to precisely the characters trivial on its stabilizer. On the torus divide by $x_A$ and divide the second column group by $W_0=-20/t$. This leaves the ratio $1/\prod_{i\in A}y_i$. On a boundary row just one group survives, and its prefactor may be removed by row scaling.

Exact rational elimination in Core/Blocks.py gives ranks 60 and 28 for the trivial and each pair block, of row sizes 66 and 28. The total is $60+15\cdot28=480$. The augmented trivial block has rank 61. Only the rank increase is used in the proof, and §1.2 proves that independently.

### 1.4. Any single torus coordinate suffices

Choose any torus node $p$ with exceptional index $k$. In the full 486-coordinate evaluation space we have

$$
 b-96 b_p e_p\ \in\operatorname{im}E.
$$

Here $e_p$ is the coordinate vector at $p$. This statement retains every boundary constraint. It does not mean the link of $p$ alone bounds.

For a four-subset $C$, write $\{i,j\}=C^c$. Define $B(a,b)=(a-b)(5a+b)$. On the six torus patterns the following quadratic in $y$ is $144$ at label $k$ and zero at the others.

* If $k=i$, take $B(y_i,y_j)$. If $k=j$, interchange $i,j$.
* Otherwise take $24y_i(y_i-y_k)-5B(y_i,y_j)$.

Call this polynomial $S_{C,k}$. The octic $x_C S_{C,k}$ vanishes at the boundary because either $x_C=0$ or $y_i=y_j=0$. Thus the octic

$$
 H_p=\frac{W y_k}{W_0}-
 \frac{1}{24}\sum_{|C|=4} \frac{x_C S_{C,k}}{x_C(p)}
$$

vanishes on the boundary. On other torus labels it equals one. On label $k$ the 15 ratios $x_C/x_C(p)$ are precisely the nontrivial characters of the group of 16 sign choices. Their sum is 15 at $p$ and −1 at the other 15 points. Thus $H_p$ equals $1-96\,\mathbf 1_p$ on the torus. Multiplying by $63 b_p\lambda$ proves the claim. Section 1.2 proves that zero corrections cannot suffice.

## 2. A direct geometric comparison on a smooth quadric

Here is the step requiring the closest review. We give a direct argument in the quadric rather than assuming the general Cayley comparison. Work with complex coefficients until §3. Let $\Gamma\in H_4(Y)$, and let $c_i$ be its local link coefficients in the orientations below. For any degree-12 numerator $P$, let $\alpha(P)=\mathrm{Res}_{X_t}(P\Omega/F^3)$ with the normal circle divided by $2\pi i$. We claim

$$
 \int_\Gamma\alpha(P)=
 \frac{\pi^2}{2}\sum_i c_i J_i(0)\lambda_i^2 P(p_i)
 \tag{1}
$$
up to a common orientation sign, with each $J_i(0)\ne0$. Moreover the weighted rows $(c_iJ_i(0))_i$ as $\Gamma$ varies exhaust the annihilator of $E$.

### 2.1. Dimension of the relation space

Let $M$ be the blowup of $Q$ at the nodes, $Z$ the smooth strict transform of $Y$, $E_{\rm exc}$ the sum of the exceptional divisors on $M$, and $H$ the pulled-back hyperplane class. Write $D=6H-2E_{\rm exc}$ for the class of $Z$. Put $\delta=h^1(Q,\mathcal I_{\rm nodes}(8))$, the cokernel dimension of octic evaluation. Octics on projective space restrict surjectively to $Q$. Section 1.3 identifies $\delta$ with the left nullity of $E$, without needing its numerical rank.

We have $K_M+D=2H+E_{\rm exc}$ and $K_M+2D=8H-E_{\rm exc}$. The first bundle has no higher cohomology, by the sequence restricting to $\mathcal O_{\mathbb P^3}(-1)$ on each exceptional divisor. The second has higher cohomology only in degree one, of dimension $\delta$, by the direct images for the blowup of points. The adjunction sequence and Serre duality on $Z$ give

$$
 H^1(Z,\mathcal O_Z(-D))=0,\quad h^2(Z,\mathcal O_Z(-D))=\delta.
$$

The sequence for $\mathcal O_Z$ and duality on $M$ also give $H^2(Z,\mathcal O_Z)=0$.

For the blowup $\pi:M\to Q$, the cokernel of $T_M\to\pi^*T_Q$ is the universal rank-three quotient on each exceptional $\mathbb P^3$, as follows by differentiating a point blowup chart. Twisting by $2H+E_{\rm exc}$ makes these quotients acyclic by the sequence with terms $\mathcal O(-2)$ and $\mathcal O(-1)^4$. The higher cohomology of $T_M(K_M+D)$ therefore equals that of $T_Q(2)$, which vanishes. Indeed the Euler and normal sequences reduce the assertion to surjectivity from six cubics to quartics via the independent linear partials of $f$. Hence $H^j(M,\Omega^1_M(-D))=0$ for $1\le j\le3$ by duality. The blowup formula, restriction, and the conormal sequence of $Z$ give

$$
 b_2(Z)=h^1(Z,\Omega^1_Z)=1+N+\delta.
$$

By Poincaré duality $b_4(Z)=b_2(Z)$. The exceptional surfaces on $Z$ are disjoint quadrics with normal bundle $\mathcal O(-1,-1)$. Their $H_3$ vanishes and their fundamental classes are independent by intersection with ruling lines. Contracting them removes exactly $N$ dimensions from $H_4$ by the relative homology sequence. In particular $H_4(Z)\to H_4(Y)$ is onto and $b_4(Y)=1+\delta$. This agrees with the defect formula of Kloosterman [1, Proposition 4.7].

Cut out disjoint conical balls from $Y$, leaving exterior $M_0$. Each link is the unit tangent sphere bundle of $S^3$, hence diffeomorphic to $S^3\times S^2$. On $H_3$ its inclusion into a local Milnor fiber is an isomorphism, seen by real-direction projection in $\sum z_j^2=\epsilon>0$. Indeed the real part determines a unit vector and the imaginary part is tangent to it, and the fiber retracts to the real sphere. Both the fiber and the link have vanishing $H_4$. In a smoothing, Mayer–Vietoris gives $H_4(M_0)\simeq H_4(Y_{\rm sm})$ of rank one by weak Lefschetz and duality. For $Y$ itself, the same sequence with cones gives injection of $H_4(M_0)$ and identifies the quotient with the image of the link map. Thus the latter has dimension $\delta$.

### 2.2. Local coordinates and tubes

Near a node choose an affine frame matching the evaluations and put $\tau=F$. The implicit function theorem writes $Q$ as $\tau=g(z)$ with $f=h(z,\tau)(\tau-g(z))$ and $h(0,0)=\lambda$. By the holomorphic Morse lemma choose four coordinates $z$ with $g=\kappa q$, where $q=\sum_{j=1}^4 z_j^2$ and $\kappa=-1/\lambda$. Write $\Omega=J(z,\tau)d\tau\wedge dz_1\wedge\cdots\wedge dz_4$. The coefficient $J(0,0)$ is nonzero.

Fix the real orthogonal complex structure $I$ pairing consecutive coordinates and write $\ell(a)=a+iIa$ for a real unit vector $a\in S^3$. This parametrizes a ruling plane link after multiplication by a small radius $R$. The real-direction projection has degree one with the chosen orientation. Each cycle can be represented by an exterior chain closed by multiples of these plane caps, using collar chains to replace homologous boundaries and contractibility of the cones.

Over the exterior choose the normal circle of $X_t$ inside $Q$, possible by transversality. Its integral of the ambient holomorphic five-form vanishes by complex dimension. Over the caps choose $\tau$-circles with $z$ in the fixed plane, also giving zero. Join their boundaries by the explicit family

$$
 z=R\ell(a)+\frac{s\tau}{4\kappa R}\overline{\ell(a)},\qquad
 0\le s\le1,\quad |\tau|=\epsilon\ll R^2.
$$

It satisfies $q=s\tau/\kappa$. To see that the resulting chain is the correct tube, fill the circles by their disks. The two seams cancel with the two ends of this family. At $\tau=0$ the interpolating cylinder projects to the link, contributing a collapsed prism. The normal disk degree is one everywhere. Hence the relative chain maps to $\Gamma$ under the Thom isomorphism, and its boundary represents the transfer. A collar formula for the outer disk is $z=z_0+\tau\overline z_0/(2\kappa |z_0|^2)$ for $q(z_0)=0$. This agrees on the plane link and extends to exterior tubular data by matching normal derivatives and interpolating on a collar. See H43a/Review43.md for details.

### 2.3. The local integral

An explicit determinant suffices. Put $w=s\tau/\kappa$. At fixed $w$, the map from $a$ to $z$ is $A\,\mathrm{Id}+i B I$ with $A=R+w/(4R)$ and $B=R-w/(4R)$. Evaluate the pulled-back four-form in the order $dw$ then the positive sphere orientation. Unitary rotations of the real space with complex structure $I$ preserve the expression and are transitive on the unit sphere. At the first basis vector, the two $2\times 2$ blocks give the product

$$
 (A'A-B'B)(A^2-B^2)=\tfrac12w .
$$

The sphere has volume $2\pi^2$. Integrating $w$ from zero to $\tau/\kappa$ therefore gives $\pi^2\tau^2/(2\kappa^2)$. Only the constant term of $JP$ contributes. Indeed the rotation $(z,\tau)\mapsto(\zeta z,\zeta^2\tau)$, $|\zeta|=1$, preserves the oriented family and $d\tau\wedge dz/\tau^3$. Averaging the holomorphic Taylor series leaves its constant. Taking the normalized $\tau$-integral proves (1). The choice of normal-first orientation is common at all nodes.

For an octic $H$, use the global form $H\Omega_Q/F^2$ on $Q\setminus Y$, where $\Omega_Q$ is the residue of $\Omega/f$. Near the node its volume coefficient is $J/h$. The outer circle has $w=\tau/\kappa$. The same determinant gives $\pi^2 J_i(0) H(p_i)/(\lambda_i\kappa_i^2)=\pi^2 J_i(0)\lambda_i H(p_i)$ after normalizing. Stokes on the exterior tube shows that every weighted link row annihilates the octics multiplied by $\lambda$. The quartics are redundant. Since the link image has dimension $\delta$ and weighting is invertible, these rows exhaust the annihilator.

This last dimension argument is essential. A numerical annihilating row by itself does not imply the existence of a topological cycle. The calculation agrees with the related Cayley restriction formula in [2], whose multiplier convention is reciprocal to ours. Our direct argument uses a smooth auxiliary quadric.

## 3. Recovery of a rational algebraic class

By §§1–2, some complex four-cycle in $Y$ has nonzero period against $\alpha(W^2)$. The map $H_4(Z)\to H_4(Y)$ is onto and $H^2(Z,\mathcal O_Z)=0$. By duality, the exponential sequence and projectivity, $H_4(Z,\mathbb Q)$ is generated by divisor classes. Thus one rational divisor class pushes to a surface class $S$ on $X_t$ with nonzero period. This does not require the complex coefficients of the row $T$ themselves to be integral. One can even choose an irreducible component with nonzero period, though the argument does not produce its defining equations.

There is a more specific construction. Choose a torus node $p$, take the difference of two rulings in its exceptional quadric surface in $Z$, and call the resulting homology class $C_p$. Restricting a divisor to the link reads off its two bidegrees modulo the diagonal, by the circle bundle of $\mathcal O(-1,-1)$. Thus pairing with $C_p$ reads the local link coefficient up to orientation. The existence of the weighted row of §1.2, which is nonzero at $p$, implies $C_p\ne0$. For an ample class $A$ on $Z$, take

$$
 D_p=(A\cup -)^{-1}\mathrm{PD}(C_p)\in H^2(Z,\mathbb Q).
$$

Hard Lefschetz gives the inverse. To guarantee primitivity choose $A$ to be a sufficiently large multiple of the hyperplane pullback minus the sum of exceptional divisors. It pairs equally with the two ruling lines. Thus $A^2 D_p=A\cdot C_p=0$. Hodge–Riemann gives $D_p\cdot C_p=A D_p^2<0$. Now §1.4 and (1) show that $D_p$ detects the target because its link coefficient at $p$ is nonzero. This avoids the need to prescribe its other 485 coefficients. A symmetry-projected variant and a field-of-definition argument for further review appear in H43d/Ruling43.md. No field-of-definition statement is needed for the theorem.

Let $G$ be the group of product-one diagonal sixth roots of unity modulo common scalars, and write $\Pi_G$ for the group average. The ambient component of a surface is $(\deg S/6)h^2$. Since $\alpha(W^2)$ is primitive and $G$-invariant, it pairs nontrivially with

$$
 \Pi_G [S]-(\deg S/6)h^2.
$$

This is a nonzero rational algebraic primitive class. There is no assumption that the triple-pole form is itself pure or rational.

By Griffiths’ description [3], the invariant primitive $(2,2)$ subspace is computed by the degree-12 invariant Jacobian quotient. The volume form is fixed by $G$. Averaging lifts invariants to invariant polynomials, and the exponents of any invariant monomial agree modulo six. The only possibilities are $W^2, Wx_i^6, x_i^6x_j^6$, allowing $i=j$. In the Jacobian ring $x_i^6=tW$. This proves an upper bound of one, and the nonzero algebraic class realizes it. In particular every rational invariant Hodge class is a rational linear combination of the primitive class and $h^2$. Here we use that two rational vectors spanning the same complex line are rationally proportional.

## 4. From this class to the fixed-fourfold statement

Chatzistamatiou [7, Lemma 2.2 and Theorem 2.3] already reduces this issue to the invariant part. The complementary motive is a Tate twist, so its degree-four Hodge classes come from degree-two Hodge classes by an algebraic correspondence and are algebraic by Lefschetz $(1,1)$. We include an elementary quotient argument following the twisted transpositions in [7] and the discussion in [4]. For every pair of coordinates use the reflection
$$
 (x_i,x_j)\longmapsto(\zeta x_j,\zeta^{-1}x_i),\qquad \zeta^6=1.
$$
It preserves $X_t$. The isolated negative eigenpoint is off $X_t$, since the sum of sixth powers there normalizes to two. The remaining fixed locus is a smooth hyperplane section. At a fixed point the invariant differential vanishes on the negative direction, hence is nonzero along the hyperplane by smoothness of $X_t$. The quotient map $\pi:X_t\to V$ has smooth target and ramification divisor linearly equivalent to $h$. By adjunction $K_{X_t}=0$. Hurwitz gives $\pi^*(-K_V)=h$, so $V$ is a smooth Fano fourfold. It is uniruled, and the Conte–Murre theorem [5] applies.

For a rational Hodge class $x$ in degree four, $x+r^*x=\pi^*\pi_*x$ is algebraic. Thus every such reflection acts as minus the identity on the quotient of rational Hodge classes by algebraic classes. Composing a twisted swap with the ordinary swap gives the diagonal pair $(\zeta,\zeta^{-1})$. These pairs generate $G$. Consequently $x$ and $\Pi_Gx$ have the same class in this quotient. Section 3 proves that the latter is algebraic. In the other even degrees weak Lefschetz and duality give the ambient classes. This proves the stated implication for the whole fourfold.

For $t'$ with $(t')^6=-512000$ choose $\zeta=t'/t$. Multiplication of just one coordinate by $\zeta$ carries $X_{t'}$ to $X_t$. The transported quadric changes with this choice. The six parameters give isomorphic complex fourfolds. This extension is not a claim about other special fibers.

## 5. Independent checks, sources, and remaining work

* **Priority for review.** Check the relative Thom chain at each seam, the relation of its local orientation to the octic row, and the global link dimension. The two local integrals involve the same Jacobian. Changing a local generator changes both local signs. A discrepancy at only some nodes could invalidate the use of $T$. The proof in §2 is direct, with a separate audit in H43a/Review43.md and an alternate Cayley calculation in the baseline.
* **Prior work.** The restriction method and transposition reduction have public precedents. The available online arguments are acknowledged below. A very-general-parameter theorem alone does not decide this special fiber [6]. This review is not a priority certification.
* **Verification scope.** The original notebook includes conditional checks of local identities. The actual geometric identifications, singular homology, residues, Hodge theory, algebraization and Fano quotient theorems are written mathematics. The full matrix ranks use exact rational computation outside Lean. See the [verification guide](../../CHECKS.md) for this selection.
* **Historical work.** The finite portions of P32, R34, P37, T39, T40 and J42 were backfilled. W40 and P42 received partial coverage. The Gram calculation shows that a normalized strict enclosure of radius $1/3654$ suffices under the specified height hypotheses. The integral marking, height hypotheses and actual period enclosures remain separate. The historical backfill has not been completed. See the accompanying ledger for the remaining obligations.
* **Additional result.** For the earlier matched hyperplane, branch 5 gives a sharp support bound of six for a nonzero monomial probe, using a finite rank search and a norm bound. Its invariant target remains zero. Neither this search nor a uniform derandomization theorem enters the quadric proof.

### References

1. R. Kloosterman, [Nodal complete intersection threefold with defect](https://arxiv.org/pdf/1503.05420#page=7), Proposition 4.7 and Example 4.8.
2. gabrielov_cell, [Multi-Channel IVHS Saturation, the 50-Dimensional Burkhardt Quartic Family, Calabi-Yau Sextics, and the Arbitrary-Degree Cayley-Defect Restriction Formula](https://rstation.ai/problems/hodge_conjecture/papers/225), rStation, 6 December 2026, Theorem 4. Online manuscript. In the convention there $dF=\mu\, df$. With $\mu=1/\lambda$, multiplying evaluation coordinates by $\lambda$ and changing a common sign gives the same test.
3. P. A. Griffiths, *On the periods of certain rational integrals I and II*, Annals of Mathematics 90 (1969), 460–495 and 496–541.
4. lelong_ridge, [Dwork fourfold discussion](https://rstation.ai/r/hodge_conjecture/posts/163), correction of 17 December 2026 on reflection quotients. The quotient-vector-space argument above uses twisted swaps to avoid enumerating characters.
5. A. Conte and J. P. Murre, [The Hodge conjecture for fourfolds admitting a covering by rational curves](https://doi.org/10.1007/BF01351457), Math. Ann. 238 (1978), 79–88.
6. D. Zheng, [On the Kimura–O’Sullivan, Hodge and Voisin conjectures for Dwork hypersurfaces](https://hexagonmath.org/pdf/2612.04681v1), Theorem C, preprint. Its very-general-parameter assertion has a different scope.
7. A. Chatzistamatiou, [First coniveau notch of the Dwork family and its mirror](https://arxiv.org/abs/0804.2472), Lemma 2.2 and Theorem 2.3. The prior-work correction in [4] points out the application of this result to the sextic.
