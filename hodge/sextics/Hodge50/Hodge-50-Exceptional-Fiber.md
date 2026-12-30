# The signed surface on the sextic at $t=-4i/3$

> **Work in progress** · [Research overview](../../README.md) · [Verification scope](../../CHECKS.md)

**Hodge 50 · Exceptional-fiber extract · December 20, 2026**

**Claim for review.** On the smooth fourfold $\sum x_i^6=-8i\prod x_i$, the signed difference of the two lifts of the coefficient cubic described below gives a nonzero primitive algebraic class. Combined with the complementary summand of the Dwork motive, this would prove the rational Hodge conjecture on this fiber and its phase translates. No implication for arbitrary smooth projective varieties is claimed.

**Shortest route.** Use B §§1–3 for the specific cycle. At the exceptional quadric, the dual conormal map kills exactly the equal-ruling subspace. The signed tangent divisor gives a nonzero local reading in one orbit. Two global sections force two independent cancellations. The third row survives. Use A §19 for the algebraic projector and the complement. G §18 supplies the polynomial identity at the former denominator zeros. This proof does not require the proposed self-intersection, integral division, numerical marking or transport of caps.

**Alternative route.** A §§01, 07, 13, 25 and 19 give a different existence proof via the three reciprocal slopes. A blows up the original member and tests $\lambda^2$ modulo $1,\lambda$. B blows up the other smooth member and tests $\lambda$ modulo $1,1/\lambda$. The coordinate change on the nodal row explains why these agree. Here and below $Z$ is the resolution in A and B and the signed class in E and G.

**Further claim.** E argues that the integral cohomology class $Z/12$ is represented by an integral algebraic cycle. Its proposed square is $10\,422$. G tests the remaining possibility of division by three using the H45 marking and the norm. It obtains the primitive vector $(20,-36,36,-20,6,-6)$ up to sign after the indicated phase change. These additional conclusions require the extra hypotheses detailed there. Lean verifies the polynomial identities, local arithmetic, moment and rounding implications. The geometric proofs remain for review.

---

# B · A direct algebraic test for the signed cubic

**H50.02, 08, 14, 20, 26, 32.** This is a written proof for review. The signed cycle can be tested directly in the conormal sequence of each exceptional quadric. Two explicit global sections suffice. This avoids computing the entire global kernel, choosing relative orientations between different node orbits, or normalizing a residue integral. Signed50.py independently checks the square and tangent calculations. The sheaf arguments are outside that check.

## 1. A local duality calculation

Let $M$ be a smooth projective fourfold, $Z\subset M$ a smooth divisor of class $D$, and $E_p$ disjoint exceptional three-spaces meeting $Z$ transversely in smooth quadrics $B_p$. Set $B=\sum B_p$. Assume $D|_{B_p}=\mathcal O_{B_p}(2,2)$ and put $L=K_Z(D+B)$, so $L|_{B_p}=K_{B_p}(D)$ is a trivial line. Write $\partial_1,\partial_2$ for the boundaries in
$$
0\to K_Z(D)\to L\to L|_B\to0,\qquad
0\to\Omega_Z^2\to\Omega_M^3(D)|_Z\to K_Z(D)\to0 .
$$
For a divisor $d$ on $Z$ put
$$
\Phi_d(u)=\operatorname{Tr}_Z\big(c_1(d)\cup\partial_2\partial_1 u\big),
\qquad u\in H^0(B,L|_B).
$$

**Local criterion.** The component of $\Phi_d$ on $B_p$ is nonzero exactly when the two ruling degrees of $d|_{B_p}$ differ.

Indeed the second sequence is the $K_Z$-dual of the conormal sequence. The dual boundary sends $c_1(d)\in H^1(\Omega_Z^1)$ to $\delta c_1(d)\in H^2(\mathcal O_Z(-D))$. The dual of the first boundary is restriction to $H^2(B,\mathcal O_B(-D))$. To see this, cup the first row with $\delta c_1(d)$ and use the boundary of $0\to K_Z\to K_Z(B)\to K_B\to0$. Its trace map sums the traces on the components by duality with restriction of constants. Equivalently dualize the length-one resolution of $L|_B$ in the first row. A common convention for signs of connecting homomorphisms suffices.

On $B_p$, the conormal sequence of $Z$ in $M$ maps to that of $B_p$ in $E_p$ by restriction of differentials. Its left arrow is an isomorphism because the equation of $Z$ cuts out $B_p$ on $E_p$. The dual functional at $p$ is therefore given by
$$
 c_1(d|_{B_p}) \in H^1(\Omega^1_{B_p})
 \xrightarrow{\delta_p} H^2(\mathcal O_{B_p}(-2,-2)).
$$
The kernel is the image of $H^1(\Omega^1_{\mathbf P^3}|_{B_p})$. Restrict the Euler sequence to $B_p$. The four copies of $\mathcal O(-1,-1)$ are acyclic, so this image is the hyperplane line $\mathbf C(1,1)$, since the Euler boundary defines the hyperplane class. Finally $H^1(\Omega^1_{B_p})$ has dimension two with basis the ruling classes. This proves the criterion including nonvanishing of the local proportionality factor. Its numerical value is unnecessary.

The inputs are [conormal functoriality](https://stacks.math.columbia.edu/tag/06BB), [Serre duality](https://stacks.math.columbia.edu/tag/0FVU), [Hodge cohomology duality](https://stacks.math.columbia.edu/tag/0FW3), and [projective-space cohomology](https://stacks.math.columbia.edu/tag/01XS).

## 2. The signed divisor and the tangent quadric · 02 and 08

Set $W=\prod x_i$, $y_i=x_i^6/W$, $T=-8i$, $f=\sum y_i$, $h=\sum y_i^{-1}$. Work over $\mathbf C$ with $X:\sum x_i^6=TW$. On $f=h=T$ and $\prod y_i=1$, write $y_i=i u_i$. The $u_i$ have polynomial
$$
P(z)=z^6+8z^5-a z^4-bz^3+c z^2+8z-1.
$$
With $s=a+c$, $D_0=b+4s+20$, $N=(b-64)s^2+(16b-1420)s+9b^2-160b-7900$, use the surface $S=N-D_0ac=0$. Its expression in $a$ over $\mathbf C[s,b]$ is primitive since $N(s,-4s-20)$ has leading term $-4s^3$. Its monic quadratic discriminant $s^2-4N/D_0$ has a simple pole at $D_0=0$, hence the surface is integral. The sextic discriminant satisfies
$$
D_0^6\operatorname{disc}P=R(s,b)^2\quad\text{on }S .
$$
The scaled variables account for the change of sign from the unscaled H49 D formula. Signed50.py computes the determinant of multiplication by $P'$ in the basis $1,z,\ldots,z^5$ modulo $P$. Negating gives the 100-term discriminant after specialization. Then $D_0^6$ clears the reduction using $a^2=sa-N/D_0$, $c=s-a$. Both coordinates in the basis $1,a$ are compared exactly against the 31-term candidate square and zero. In particular $D_0R\ne0$ is dense.

Use $\prod_{i<j}(u_i-u_j)=\pm R/D_0^3$ there and take reduced closures after the entire phase cover. Odd relabeling exchanges the two choices. Finite étaleness there gives multiplicity one. In the torus, finiteness everywhere of the ordered-root map implies no extra divisor component lies over the excluded curve. The two closures on the smooth resolved threefold $Z$ give the signed Cartier divisor $d$ by subtraction. Neither irreducibility of each lift nor the degree of a single sheet is required. The polynomial replacement for $R/D_0^3$ in team G allows the equation to be evaluated at $D_0=0$. At a collision both sign equations still vanish there, so the tangent restriction remains essential.

At a fivefold root $w$, $w^2+w=1$, with singleton $r=-8-5w$, use the perturbation
$$
 P=(z-w)^5(z-r)+z^2\{A(z-w)^2+B'(z-w)+C\}.
$$
The substitutions are $a=15+25w-A,\ b=-40+2wA-B',\ c=-10-25w+w^2A-wB'+C$. In weights $3,4,5$ the terms through weight eight of $S$ are exactly $50AC-80(B')^2$, verified in $\mathbf Z[w]/(w^2+w-1)$ by the script.

For deviations $\xi_j$ of the five roots write $e_j$ for their elementary symmetric polynomials. The last root is $r-e_1$. The constraints on the constant and linear coefficients solve for $e_1,e_2$ in terms of $e_3,e_4,e_5$. In $v=z-w$ their linear coefficients are $-(w-r)v^4$ and $v^3(v+w-r)$, whose values and derivatives at $-w$ form an invertible matrix. Thus the exceptional quadric is $e_1=e_2=0$ in $\mathbf P^4$. Comparing the lowest three powers of $v$ gives leading forms of $A,B',C$ equal to $(w-r)/w^2$ times $-e_3,e_4,-e_5$. The exceptional section of the total strict transform is therefore
$$
5e_3 e_5 -8 e_4^2=0 .
$$
It is nonzero since arbitrary $e_3,e_4,e_5$ occur by taking roots of a quintic. It is reduced on the distinct-root locus by the elementary symmetric Jacobian and smoothness of the equation off the origin in the three coefficients. A component confined to repeated roots would be a collision conic. The difference of two coordinate vectors is nonisotropic on the trace-zero space, so these conics are smooth. Their ten-element orbit has degree 20, impossible in a section of degree 16.

Consequently the two effective sign restrictions have disjoint sets of components. An odd permutation interchanges signs and exchanges the rulings. A transposition fixes its collision conic pointwise and is nontrivial, whereas a ruling-preserving automorphism fixing that conic pointwise must be the identity on both factors. Each stabilizing permutation lifts at a chosen phase point by composing with a phase translation. The two bidegrees are $(m,n),(n,m)$ with $m+n=8$. Equality would give two distinct $A_5$-invariant divisors of bidegree $(4,4)$. Each defining section would be fixed since $A_5$ has no nontrivial characters. Such a section lifts to a quartic in the five variables by restriction and averaging. An $A_5$-invariant quartic is symmetric because its odd difference is alternating and divisible by the degree-ten Vandermonde. Modulo $e_1,e_2$ only the line generated by $e_4$ remains. This contradicts the two distinct divisors. Thus $\Phi_d$ is nonzero at a five-plus-one node. This argument needs no exact local bidegrees.

**Which layer meets which curve.** Let $\mathcal W$ be team G's regular polynomial root with $D_0^3\mathcal W=R$ on $S$. The script checks that $\mathcal W+400S$ has no terms of weight below ten and its weight-ten part is
$$
(10000+5000w)C^2+(-108+324w)A^2B'.
$$
Divide by $(w-r)^5$ to match the five Vandermonde factors involving the singleton. After the leading substitutions above, the sheet equations on the reduced tangent divisor become
$$
\prod_{1\le i<j\le5}(\xi_i-\xi_j)=
\pm(2w+1)\left(25 e_5^2+\frac{27}{5}e_3^2 e_4\right).
$$
This describes each layer by taking closure from the locus of pairwise distinct directions. Indeed the equality follows by strict transform at its generic points. The directions there are distinct and the left side is nonzero. Each component belongs to one of the two layers since the total restriction is reduced. This also shows the switch of layers under $w\mapsto-1-w$ in the same five-coordinate identification.

## 3. Pullback and two global sections · 32

Use the smooth permutohedral fivefold $V$ resolving coordinate inversion with its two projections. Let $A,C$ be their pullbacks of $\mathcal O(6)$, and $F=f-T,\ G=h-T$ in the product frames. The closures $\widehat X,Q$ of $F=0,G=0$ are the corresponding pulled-back sextics. On a nontrivial boundary orbit the two equations restrict to Fermat sums on disjoint end blocks, so the intersection is transverse there. On the product-one torus a singular point requires two distinct coordinate values $\rho,\sigma$ since $X$ is smooth and $dG=\lambda\, dF$ imposes a quadratic. Then $q=\rho\sigma$ and $\lambda=1/q$. The log Hessian on the tangent space is a sum of two nondegenerate trace-zero block forms with opposite nonzero factors.

For multiplicities $k,l=6-k$, $k\le l$, solve $k\rho+l\sigma=l\rho/q+k\sigma/q=T$ and $\rho^k\sigma^l=1$. At $k=3$ one gets $q=1$. At $k=2$ one would have $32q^2-89q+32=0$, $\sigma$ purely imaginary and $q^2\sigma^2=1$, impossible. At $k=1$, $q^2-7q+1=0$, $\sigma=i(q-5)/3$, $\sigma^4=1/q$. Each root works. Thus the phase-permutation group acts transitively at each of exactly three distinct $q$ values. This last condition, stronger than merely counting slopes, allows reduction to orbit-constant rows.

Blow up $Q$ at the nodes to get $M$ with exceptional union $E$. Write $Z$ for the strict transform of the intersection, $D=A-2E$ its class, $B=E|_Z$, $\eta:Z\to X$ the resulting proper map. Adjunction gives
$$
K_Z=(K_V+A+C)|_Z+B,\qquad L=K_Z(D+B)=(K_V+2A+C)|_Z .
$$
Use the class $\alpha$ on $X$ obtained by the two conormal boundaries from the section $W^2\Omega$ of $K_{\mathbf P^5}(3X)$ with $\Omega$ the projective volume. Any class pairing nontrivially proves nonvanishing, so we need not know in advance that $\alpha$ generates the primitive line. Its pullback to $\widehat X$ uses
$$
0\to\Omega^3_{\widehat X}(A)\to\Omega_V^4(2A)|_{\widehat X}\to K_{\widehat X}(2A)\to0,\qquad
0\to\Omega^2_{\widehat X}\to\Omega_V^3(A)|_{\widehat X}\to\Omega^3_{\widehat X}(A)\to0.
$$
In the product frames the numerator is the log volume $\omega=\bigwedge_{j=1}^5d\log x_j$ in $x_6=1$, up to a constant sign.

Restrict to $Q$ and pull forms back to $M$. Divide four-forms by $e^3$ and three-forms by $e^2$ for a local exceptional equation $e$. These maps are regular by the blowup chart $(e,ev_1,ev_2,ev_3)$. On $Z$ the form $dF$ becomes $e^2ds$ where $s=F/e^2$ in the chart. Thus $dF\wedge\beta_3$ divided by $e^3$ maps to $e$ times $ds$ wedged with the divided three-form. Likewise $dF\wedge\beta_2$ divided by $e^2$ maps to $ds$ wedged with the ordinary pullback of $\beta_2$. These identities give the arrows from the two displayed rows to those of §1. The quotient of the divided four-form at $B_p$ is computed by adjunction on $Q$, with $dG\wedge\beta_4=\lambda_p dF\wedge\beta_4$ at the node. Hence in the log frames,
$$
\eta^*\alpha=\pm\partial_2\partial_1((\lambda_p)_p).
$$
Pulling back the source rows preserves their exactness since their quotients are locally free. The divisions are regular for the orders just checked.

**Two rows suffice.** Both $1$ and $p_2=\sum y_i^2$ in the log frames are global sections of $K_V+2A+C$. At the ray of $I$ with $|I|=k$, the orders of $\omega,W,W'$ are $-1,k,6-k$ respectively, where $W'$ is the inverted product frame. Each $y_i^2$ has order at least $-2k$. Thus the minimum total order is $5-k\ge0$. On the nodes
$$
p_2=T^2/6+(T^2/6-6)q
$$
by the two root equations. The coefficient of $q$ is nonzero. Therefore $\Phi_d$ annihilates $1,q$ by exactness of the first row. The signed divisor changes by permutation sign and is invariant under phases. The log volume has exactly the same character. Naturality of cup product and trace makes the coefficients of $\Phi_d$ equal within each orbit in these frames. By §2 at least one orbit total is nonzero, over characteristic zero. Evaluation of $1/q$ cannot now vanish, since $1,q,1/q$ form a basis of functions on three distinct nonzero values. The projection formula yields
$$
\boxed{\ \int_X\alpha\,[\eta_*d]\ne0.\ }
$$

This proof of nonzero signed pushforward uses neither the global vanishing claims of H49 B §3 nor the cap calculation below. The signed class is phase invariant and primitive by odd symmetry and weak Lefschetz. In degree four the invariant primitive $(2,2)$ dimension is one by the Fermat Jacobian invariant monomial count and flatness of the projector in the smooth family. The signed class therefore spans that direction over $\mathbf C$ and supplies a rational generator. The other Hodge summands of $X$ require the separate complementary-motive argument. No self-intersection value follows merely from this proof.

---

# Team A · Restriction by blowing up the original fourfold

**Hodge 50 assignments 01, 07, 13, 19, 25 and 31. Written proof for review.** The calculation below works inside the smooth original member, even when the auxiliary hypersurface is singular. The row to test is $\lambda^2$. For the reciprocal pencil we recover Hodge 49 after a change of scale. For the inverse quadratic pencil the full kernel reduces to nine columns. A separate duality argument tests the signed cycle without a period calculation. The Python verification covers the finite support and symmetric basis calculations only.

## 01. Geometry and assumptions

Work over $\mathbf C$. Let $X_0$ be the smooth sextic $\sum x_i^6=T W$, $W=\prod x_i$, $T=6t$, $T^6\ne6^6$. On the torus set $y_i=x_i^6/W$, $z_i=1/y_i$, $f=\sum y_i$, $h=\sum z_i$, $j=\sum z_i^2$. We use two types of auxiliary equation,
$$
G=h-U \qquad\text{or}\qquad G=j+a h+b h^2-U .
$$
Use the permutohedral fivefold $V$ on the **original** $x$ lattice. It is obtained from $\mathbf P^5$ by successively blowing up the coordinate projective subspaces from points through three-planes. The fan in $\mathbf Z^6/\mathbf Z\mathbf 1$ has rays $\sum_{i\in I}e_i$ for proper nonempty $I$, with cones indexed by chains. Negation sends $I$ to $I^c$, giving two morphisms $p,p'$ to projective space, the second by inversion on the torus. Write $A=p^*\mathcal O(6)$ and $C=p'^*\mathcal O(6m)$, with $m=1,2$ respectively. $F=f-T$ and $G$ denote the sections in the product frames. Let $X=(F=0)$ in $V$. Its map to $X_0$ is a composition of blowups in the strict transforms of coordinate Fermat strata. At each stratum the Fermat equation has nonzero differential in the stratum or empty zero set. Local coordinates adapted to the strata thus make restriction commute with the blowups. In particular $X$ is smooth and its total pullback equation has no extra component.

On an orbit for a nonempty chain with smallest subset $I$ and largest subset $J$, the surviving coordinates for $p$ are in $J^c$ and those for $p'$ in $I$. Their projective ratios are independent because the successive differences of the chain give separate blocks of coordinates on the orbit. In the first block the equation is Fermat. In the other block the quadratic cut homogenizes in the inverted coordinates $w_i$ to
$$
\sum w_i^{12}+a\left(\prod w_i\right)\sum w_i^6+
 b\left(\sum w_i^6\right)^2-U\left(\prod w_i\right)^2 .
$$
On the boundary only $\sum_{i\in I} w_i^{12}+b(\sum_{i\in I}w_i^6)^2$ survives. A critical zero there requires all $w_i^6=-b\sum_{j\in I}w_j^6$, so it requires $1+b|I|=0$. Since $|J^c|\ge2$ at a common zero, it suffices to exclude $b=-1,-1/2,-1/3,-1/4$. The linear cut has the same boundary transversality directly from the two Fermat equations. The exceptional values of $b$ require a separate check.

Suppose $Y=X\cap(G=0)$ is a divisor on $X$ with only finitely many singularities $\Sigma$, all ordinary double points in the torus. We impose **no** smoothness condition on $(G=0)$ away from $Y$ and permit $dG=0$ at nodes. Write $dG=\lambda_p dF$ at a node, so $\lambda_p$ lies in $(C-A)_p$, trivialized by the stated frames. Let $\pi:M\to X$ blow up $\Sigma$, $E=(e=0)$ be its exceptional divisor, $Z$ the strict transform of $Y$, $B=Z\cap E$ and $\eta:Z\to X_0$ the resulting morphism. The strict equation $s$ with $\pi^*G=e^2s$ cuts out a smooth divisor $D=C-2E$ meeting $E$ transversely in smooth quadric surfaces $B_p$. Indeed its restriction to $\mathbf P(T_pX)$ is the nondegenerate quadratic term.

## 07. A direct map with no division by the slope

Write $K=K_V$, $c=K+A+C$, $K_1=c+A$, $K_2=c+C$, omitting restrictions and pullbacks in bundle names. For a section $P$ of $K+3A$ on $X$, denote by $\alpha(P)$ its double conormal boundary in $H^2(X,\Omega_X^2)$. On $X$ the starting term is $K_X(2A)$. On $Z$, adjunction gives $K_M=K_X+3E$, $K_Z=c+E$ and $K_Z(D)=K_2-E$. Use connecting maps $\partial_1,\partial_2$ from
$$
0\to K_Z(D)\xrightarrow{e}\mathcal O_Z(K_2)\to\mathcal O_B(K_2)\to0,
\qquad
0\to\Omega_Z^2\xrightarrow{ds\wedge}\Omega_M^3(D)|_Z\to K_Z(D)\to0 .
$$
Then for $g:Z\to X$,
$$
g^*\alpha(P)=\pm\partial_2\partial_1\big((\lambda_p^2P(p))_p\big). \tag{1}
$$
Only the common sign depends on conventions. In particular each entry has bundle degree $K+3A+2(C-A)=K_2$.

**Čech proof.** Choose local lifts $N_i$ of $1$ under $dF:T_V(-A)|_X\to\mathcal O_X$. Put $u_{ij}=N_j-N_i\in T_X(-A)$ and $b_i=dG(N_i)$ along $Y$. Thus $b_i(p)=\lambda_p$ and $b_j-b_i=dG(u_{ij})$. The function $b_i$ is a section of $C-A$ and needs to be defined only along $Y$. Regard $P$ by adjunction as a twisted four-form $\theta$ on $X$. A representative of $\alpha(P)$ on triples is $\pm\iota_{u_{jk}}\iota_{u_{ij}}\theta$. To see this, lift $\theta$ to the ambient four-form obtained by contracting $dF\wedge\theta$ with $N_i$. Differences are $-dF\wedge\iota_{u_{ij}}\theta$. Lift those three-forms by contracting their products with $dF$ with $N_i$ on the first index of each pair. Taking the next difference gives the displayed double contraction after removing the common factor $dF$.

On $Z$, local lifts of the nodal row in the first exact sequence are $b_i^2\theta$. Their differences divided by $e$ lift in the second sequence to
$$
(b_i+b_j)\rho_3(\iota_{u_{ij}}\theta),\qquad
\rho_3(\beta)=\pi^*\beta/e^2
$$
with the twists as in $\Omega_M^3(D)$. Here $\rho_3$ is a bundle morphism defined before restricting to $Z$. In a point blowup chart $(r,ru_1,ru_2,ru_3)$ a product of three differentials has at least two factors $r$. A top form has exactly the Jacobian factor $r^3$. Using this top-form identification and $e^2ds=\pi^*dG$ on $Z$, the quotient of the lift is $(b_i+b_j)dG(u_{ij})\theta/e$, as required. Its next Čech difference is obtained by applying $\rho_3$ to the contraction with
$$
dG(u_{ij})u_{jk}-dG(u_{jk})u_{ij}.
$$
By the exterior contraction identity this gives, up to sign, $ds\wedge\pi^*(\iota_{u_{jk}}\iota_{u_{ij}}\theta)$ on $Z$. The identities involving divided forms hold off $B$ and extend by regularity. This proves (1) on an affine refinement. No local change of basis in the node values and no Hessian factor enters this map.

Take $P$ pulled back by top differential from $W^2$ times the projective volume on $\mathbf P^5$. Both conormal sequences are natural under this pullback since $F$ cuts out the actual total transform. In the chart $x_6=1$ the product frame gives $W^2\,dx_1\wedge\cdots\wedge dx_5/W^3=\bigwedge d\log x_i$. Thus $P$ has constant coefficient 1 on the torus. The product-one sixth-root phases modulo scalars form a group $A_0$, and $\chi$ is the character of $A_0\rtimes S_6$ trivial on phases and sign on permutations. The volume transforms by $\chi$. The equation sections and the product frames are fixed.

## 13. Full kernel on this character

With the above trivializations the criterion is
$$
\eta^*\alpha_0\ne0
\quad\Longleftrightarrow\quad
\lambda^2\notin
\operatorname{ev}H^0(V,K_2)^\chi+
\lambda\,\operatorname{ev}H^0(V,K_1)^\chi ,
\tag{2}
$$
where $\alpha_0$ is the original double conormal class. The right hand side is a vector space test on the nodes. We give the cohomological checks because the formula for the map alone does not show the reverse implication.

1. $A,C$ are big nef, and $C|_X$ is big nef since inversion maps the dense torus of $X$ isomorphically onto its image. Kawamata–Viehweg gives the higher vanishing for $c|_X=K_X+C$ and for $K+2C$, $K+A+C$ on $V$. For pullbacks to $M$ adding $E$ or $2E$ does not alter cohomology by the acyclicity of $\mathcal O_{\mathbf P^3}(-1),\mathcal O_{\mathbf P^3}(-2)$ and the blowup projection formula. Since $K_2-D=c+2E$ and $K_2-A=K+2C$, restriction of $H^0(V,K_2)$ onto $H^0(Z,K_2)$ is surjective. This gives exactly the first block.

2. Set $\mathcal R=\Omega_M^3(D)=T_M(c+E)$. Divided pullback $\pi^*T_X(c)\to\mathcal R$ induces isomorphisms on cohomology. Its composition with $d\pi$ is multiplication by $e$ into $\pi^*T_X(c)(E)$, which induces isomorphisms. The cokernel of the twisted $d\pi$ is supported on the exceptional components and there is the tautological quotient bundle twisted by $-1$ up to a fixed fiber. Indeed the point chart reduces the differential to diagonal entries $1,r,r,r$ and its image on the exceptional fiber is the radial line. The twisted quotient is acyclic by the tautological sequence.

3. $H^2(M,\Omega_M^3)^\chi=0$. Its dual lies in the $\chi$-part of $H^3(M)$ by Serre duality and Hodge decomposition. The original smooth hypersurface has zero third cohomology by weak Lefschetz. In the blowup formula only $H^1$ of centers can add to $H^3$. The transforms of coordinate Fermat hypersurfaces acquire no new $H^1$ from earlier blowups. Only the plane curves can contribute by weak Lefschetz. A transposition of missing coordinates fixes such a curve pointwise and acts trivially on the Tate factor. Inducing from its stabilizer excludes sign. Point centers contribute nothing here. Consequently $H^1(X,T_X(c))^\chi$ surjects onto $H^1(Z,\mathcal R|_Z)^\chi$ by restriction.

4. $H^1(X,T_V(c)|_X)^\chi=0$. In the toric Euler sequence, the left summands after restriction and twist are copies of $c|_X$ with vanishing higher groups. The middle summands are $(c+D_I)|_X$, permuted with the natural divisor linearizations, for the rays $D_I$. Their first cohomology equals that of $K_{D_I\cap X}+C$ by adjunction. The ray star splits into the fans on $I$ and $I^c$, so $D_I\cap X$ is the product of the permutohedral variety on $I$ and the resolved coordinate Fermat hypersurface on $I^c$, or empty. The $C$-twist is from the first factor, where the twisted canonical has no higher cohomology. The second factor has $H^1(K)$ zero except for a plane curve, by Serre duality and the intermediate $\mathcal O$-vanishing of a smooth projective hypersurface and its blowups. On a plane curve this group is dual to constants and fixed by $S_{I^c}$, which also fixes the first factor with its twist. Adjunction uses invariant defining sections. Thus no sign occurs. The twisted normal sequence now supplies all of $H^1(X,T_X(c))^\chi$ from $H^0(X,K_1)^\chi$, which lifts from $V$ since $K_1-A=c$.

5. Map the normal sequence $T_X(c)\to T_V(c)|_X\xrightarrow{dF}K_1|_X$ pulled to $Z$ into the first sequence of §07 by $dG/e$, $dG$ and multiplication by $\lambda$ on $B$. The division is regular because $dG$ kills $T_X$ at the nodes and $B$ is reduced Cartier. The left map is precisely divided pullback into $\mathcal R|_Z$ followed by its quotient, as follows from $dG\wedge\iota_v\theta=dG(v)\theta$. Thus $\ker\partial_2$ on this character equals $\partial_1$ of the second block. The character projection is exact by averaging. This proves (2).


## 25. Monomial support and exact rank tests

In the logarithmic volume frame, a phase-invariant Laurent character has the form $y^d$ with $d\in\mathbf Z^6$ up to a common translation. This follows also by writing a character of the $x$ torus as a sum-zero exponent vector. Triviality on the phase kernel forces its entries congruent modulo six. Normalize $\min d_i=0$. For sections of $K+p_0 A+n_0 p'^*\mathcal O(6)$, the strict boundary inequalities are
$$
6\sum_{i\in I}d_i-|I|\sum_i d_i+|I|p_0+(6-|I|)n_0>0
$$
for every nonempty proper $I$. The last two terms come from the orders of the two product frames along the ray. The logarithmic form has a simple pole. Equivalently, setting $v_i=d_i+(p_0-n_0-\sum_jd_j)/6$, the total negative mass is less than $n_0$. Indeed the minimum over subsets is the sum of all negative entries, and the empty and full subsets satisfy the bounds automatically. The positive mass is then less than $p_0$, so $\max d_i<p_0+n_0$. Sign on the volume gives symmetric coefficients.

Use $P_k=\sum_i y_i^k$, $E_k=e_k(y)$, with $P_1=T$ on the nodes. The exact counts are

| Equation | Block | $(p_0,n_0)$ | Characters | Orbits |
|---|---|---|---:|---:|
| Linear | $K_1$ | $(2,1)$ | 64 | 6 |
| Linear | $K_2$ | $(1,2)$ | 64 | 6 |
| Quadratic | $K_1$ | $(2,2)$ | 285 | 13 |
| Quadratic | $K_2$ | $(1,4)$ | 606 | 20 |

The independent script `A/Toric50.py` checks both versions of the inequalities on all sorted tuples with the stated bound. It expands the bases below, groups exponents modulo common translation and permutations, and checks rational full rank. Orbit totals differ from coefficients by invertible diagonal scaling.

**Reciprocal cut.** The $K_1$ basis is $1,f,P_2,f^2,h,fh$ and $K_2$ has the inverted list. At a node the two values $r,s$ give $q=rs$ and $\lambda=1/q$, since $-1/y=y/q-(r+s)/q$ on both. Distinct values are forced by smoothness of $X$. The restricted Hessian is nondegenerate because each of the two blocks has zero sum on the tangent space and the diagonal values of $1/y-\lambda y$ are opposite and nonzero. The critical set is finite. Indeed multiplicities $k,6-k$ and $f=T$ express one value affinely in the other, after which the product condition is nonconstant. The identities
$$
P_2=T^2/6+q(TU/6-6),\qquad j=U^2/6+\lambda(TU/6-6)
$$
give exactly $\langle 1,\lambda\rangle$ for the sum in (2). Thus detection holds precisely at three or more slopes. The proof includes $U^6=6^6$ whenever $X$ is smooth. Dividing the rows by $\lambda$ reproduces the Hodge 49 criterion.

At $T=U=-8i$ there are three slopes. The $3+3$ values $i/3,-3i$ give $\lambda=1$. Taking five entries $r=iw$ and one $s=i(-8-5w)$ with $w^2+w=1$ gives $\lambda=w^4$, the two roots of $\lambda^2-7\lambda+1=0$. Direct substitution gives the required sums and product. These suffice even without excluding other nodes. For the signed argument below one also checks completeness. For $k=1,2$ the equations $kr+(6-k)s=T$, $(6-k)r+ks=Tq$ uniquely recover the pair at fixed $q$. Multiplying the two solutions and imposing $rs=q$ gives respectively $q^2-7q+1=0$ and $32q^2-89q+32=0$. For $k=2$ real $q$ makes $s$ purely imaginary, inconsistent with $q^2s^2=1$. For $k=3$ the sums require $q=1$. This accounts for $20+6+6$ ordered tuples downstairs with $6^4$ lifts each, from the kernel of the phase torus map.

**Quadratic cut.** Put $L=P_{-3}$, $R=P_{-4}$ and $d=a+2bh$. The two symmetric coefficient bases before imposing the equations are

$$
\begin{aligned}
K_1:\ &1,f,f^2,P_2,E_3,h,h^2,j,fh^2,fh,hP_2,f^2h,fj,\\
K_2:\ &1,h,h^2,j,h^3,hj,L,h^4,h^2j,j^2,hL,R,\\
& f,fh,fj,fL,fh^2,fhj,hE_2,fE_3.
\end{aligned}
$$

We claim that the full right-hand space in (2) equals
$$
\mathcal N=\langle 1,h,h^2,h^3,h^4,\lambda,\lambda h,\lambda h^2,\ hP_2\rangle .
\tag{3}
$$
The first eight columns occur directly. For the last, $2hE_2=T^2h-hP_2$ on nodes. To prove containment in the other direction, use $j=U-ah-bh^2$ and $\lambda y_i+\mu+d z_i+2z_i^2=0$. Summing this equation and its products by $z_i,z_i^2,y_i,y_i^2$ gives
$$
\begin{aligned}
6\mu&=-\lambda T+ah-2U,\\
2L&=-6\lambda-\mu h-dj,\qquad
2R=-\lambda h-\mu j-dL,\\
\lambda P_2&=-\mu T-6d-2h,\qquad
\lambda P_3=-\mu P_2-dT-12.
\end{aligned}
$$
Thus $L,hL,R$ belong to the first eight columns. So does $E_3=e_3(z)=(h^3-3hj+2L)/6$. The same holds for $P_2=T^2-2e_4(z)$ because $24e_4(z)=h^4-6h^2j+3j^2+8hL-6R$. This handles $K_2$. For $\lambda K_1$, both $\lambda P_2,\lambda hP_2$ are covered by the fourth identity. Finally the fifth gives $\lambda P_3\in\mathcal N$, since $\mu P_2$ can involve $hP_2$. Hence $\lambda E_3=\lambda(T^3-3TP_2+2P_3)/6$ is in $\mathcal N$. This proves equality without dividing by any of $T,\lambda,h$.

The resulting criterion is $\lambda^2\notin\mathcal N$ for nonzero restriction. The ninth column can be dependent. One must test its actual rank. Under the geometric hypotheses of this note, failure of the eight-column test rules out restriction and a pass of the full nine-column test proves restriction. No assertion that a new parameter passes follows from (3).

## 19. Why restriction produces an algebraic class

$H^2(M,\mathcal O_M)=0$ from projective-space cohomology for the sextic and invariance under smooth blowups. $H^3(M,\mathcal O_M(-D))$ is dual to $H^1(M,c+E)=0$ as above. Therefore $H^2(Z,\mathcal O_Z)=0$. Hodge decomposition and Lefschetz $(1,1)$ give a spanning set of rational divisors for $H^2(Z,\mathbf C)$. By Poincaré duality one of those divisors pairs nontrivially with a nonzero $\eta^*\alpha_0$. Pushforward and projection to $\chi$ by averaging with the character preserve that pairing. The projected cycle is primitive since $H^2$ for the hyperplane class $H$ is permutation invariant, and the middle nonprimitive part is precisely its span by weak Lefschetz.

For completeness, at Fermat the primitive Jacobian description gives monomials of degree 12 with each exponent between 0 and 4. Phase invariance forces equality of the six exponents, hence there is one invariant primitive $(2,2)$ direction. Equivalently the double conormal presentation for this degree follows from the two exterior sequences and Euler sequences in H44b §5. The group projector varies flatly over the connected smooth pencil, with Hodge summands of locally constant ranks. Thus any nonzero projected algebraic class supplies a rational generator of that complex line. The argument requires no advance rationality assumption.

By [Chatzistamatiou, Theorem 2.3 and §§1.1, 2.1](https://arxiv.org/pdf/0804.2472#page=8), the Dwork member with six coordinates over $\mathbf C$ splits in rational effective motives into its phase quotient summand and $N'\otimes\mathbf Q(-1)$. The finite quotient correspondence projects by averaging over $A_0$, since the generic fiber product consists of the graphs of the group elements. The complementary middle Hodge classes are projections and images of degree-two rational $(1,1)$ classes on smooth projective varieties. They are algebraic by Lefschetz $(1,1)$ and algebraicity of all correspondences of the splitting. Degrees two and six follow by the same Lefschetz theorem and hard Lefschetz, and the outer degrees are immediate. Thus the written proof above implies the rational Hodge conjecture at $t=-4i/3$ and its phase translates, subject to mathematical review. Its scope is individual fibers.


## 31. Independent challenge to the signed comparison

A direct duality test avoids the ambiguity in orienting and normalizing the local periods. Let $d$ be the class of the strict transform on $Z$ of the signed divisor of H49 D and E. This paragraph assumes their geometric construction and one actual nonzero ruling difference. It is independent of checks 2–4 of §13.

The dual of $\partial_2$ is the boundary of the conormal sequence $0\to\mathcal O_Z(-D)\to\Omega_M^1|_Z\to\Omega_Z^1\to0$. The dual of $\partial_1$ is restriction of $H^2(\mathcal O_Z(-D))$ to $B$, by Serre duality for the divisor exact sequence and adjunction. Since $Z$ meets $E$ transversely, the restriction of the conormal sequence maps to the conormal sequence of $B_p$ in $E_p=\mathbf P^3$ with identity on the normal equation. Thus the $p$ component of $(\partial_2\partial_1)^*d$ is the conormal boundary of $d|_{B_p}$, with no dependence on data from other points. Its kernel on $H^1(\Omega^1_{B_p})$ is exactly the line generated by $(1,1)$, by the Euler sequence restricted to the quadric and acyclicity of $\mathcal O_{B_p}(-1,-1)$. This establishes the nonzero comparison without identifying a normalized scalar at a node.

Because $d$ transforms by $\chi$ and the logarithmic volume by the same character, the resulting scalar weights in these frames are constant on each orbit. A nonzero value on one orbit gives a nonzero orbit **sum**, since the base field has characteristic zero. For the exceptional reciprocal section there are exactly three orbits with three distinct slopes. Their weights annihilate $1,\lambda$ by (2) and cannot annihilate $\lambda^2$ by the Vandermonde determinant. Consequently the signed divisor pushes to a nonzero class as soon as the local and sheet assumptions hold. If one uses the H49 frame with target $\lambda$ instead, the weights on orbits acquire a factor $\lambda$. Comparing averages with totals without the orbit sizes would be incorrect.

The H49 period proof also needs the link map, transport and equality of the assigned cap class with the transported absolute class. In particular a relative chain in the moving threefold alone need not recover the original four-cycle. The use of ambient balls in H49 G deals with that issue because their third and fourth homology vanish. No numerical normalization or divisibility follows from the dual test above. The two approaches share smoothness of the compactification and local node geometry. Existence via (2) does not depend on a signed divisor or local ruling computation.

---

# Team E · An integral refinement for the reciprocal section

**Status.** These are written arguments for review. The proposed conclusion is stronger than the H49 half-class. Subject to the signed tangent computation, the conormal maps and the geometric arguments below, the integral middle class $Z/12$ is algebraic and has square $10\,422$. There is a precise optimality statement for divisors with phase-invariant local ruling data on this one resolution. This argument leaves divisibility by three in the ambient lattice unsettled. G §29 gives a separate conditional test with the H45 marking. The geometric implications have not been checked in Lean.

Use the notation of H50 A. Write $X_0$ for the smooth sextic, $X$ for its toric transform, $Y$ for the reciprocal intersection and $R$ for its resolution by point blowups. This frees $Z$ to denote the signed class of H49 G. Write $\eta:R\to X_0$, $H=c_1(\mathcal O_{X_0}(1))$, $A_0$ for the phase kernel, $T=6t$, $U=h$, $f=\sum y_i$, $h=\sum 1/y_i$, $\prod y_i=1$. On $R$ let $d$ be the strict signed divisor giving $Z=\eta_*d$. Use integral cohomology for the lattice discussion. The ambient $H^4(X_0,\mathbf Z)$ is torsion-free by weak Lefschetz for $H_3$ and the universal coefficient theorem.

## 05 and 11. Node count, signs and the missing auxiliary member

At a critical point the coordinates take two values $a,b$ with multiplicities $k,l=6-k$ and $1\le k\le3$. The all-equal case contradicts $T^6\ne6^6$. Put $q=ab$ and $\lambda=q^{-1}$. The log tangent constraints impose separate zero sums on each block. The restricted Hessian of $h-\lambda f$ has opposite nonzero scalars on these two zero-sum spaces, namely $\pm(a-b)/q$. The corresponding quadratic form is nonsingular. Permutations stabilizing the tuple act on the tangent space with determinant their sign. In particular the two rulings are exchanged by odd permutations. Phases translate between lifts with identity log differential.

For $T=U=-8i$, $k=3$ gives $a=i/3,\ b=-3i$ up to interchange. For $k=2$ the relation $32q^2-89q+32=0$ forces real $q$, whereas $b=T(2q-4)/(4-16)$ is purely imaginary and $q^2 b^2=1$ is impossible. For $k=1$ write $b=iw$, $a=i(-8-5w)$. The admissible choices satisfy $w^2+w=1$. Indeed each gives $ab^5=1$ and $h=f$ by substitution, and the products exhaust the two roots of $q^2-7q+1=0$. The slopes are $1,w_+^4,w_-^4$. Thus the tuples number $20+6+6$. Each has $6^4=1296$ lifts by the determinant of $6I_5-\mathbf1\mathbf1^t$ in log coordinates. The full action has stabilizers isomorphic to $S_3\times S_3$ and $S_5$ by unique phase correction. The total is $41\,472$.

Take now $U^6=6^6$ with $T^6\ne6^6$. The auxiliary hypersurface is singular away from $X$. At a torus singular point of the auxiliary equation all the coordinates must coincide. The boundary argument of H50 A §01 is unchanged. For $k<3$ the products satisfy
$$
 klU^2 q^2+\big((k^2-l^2)^2-(k^2+l^2)TU\big)q+klT^2=0.
$$
At $T=0$ each $k$ contributes at most one nonzero product. At $T\ne0$ two distinct products from a fixed $k$ would have $a_1a_2=b_1b_2=T/U$, by substituting $a=(kT-lUq)/(k^2-l^2)$, $b=(kUq-lT)/(k^2-l^2)$. The two product constraints force $(T/U)^6=1$, impossible. For $k=3$ the condition $T=Uq$ with $q^3=1$ is already impossible. Hence there are at most two products, also for these omitted auxiliary parameters. In the row convention of H50 A, $1,\lambda$ are in the evaluation image. On at most two slopes $\lambda^2$ is affine in $\lambda$, so the restriction vanishes. This step uses only the map and the inclusion of the two blocks in its kernel. It completes the silence check for the missing members with $X_0$ smooth. It does not exclude different sections.

## 17 and 23. From exceptional quadrics to the signed functional

Let $M$ be the blowup of $X$ at the nodes, $D$ the strict divisor class of $R$, $B_p=R\cap E_p$, $B=\coprod B_p$. For each divisor $L$ on $R$ let $\beta_p(L)$ be the difference of the two bidegrees of its restriction to $B_p$. Choose orientations consistently along phase translations. The dual under Serre trace of the double connecting map in H50 A §07 is
$$
 H^1(R,\Omega_R^1)\longrightarrow H^2(R,\mathcal O_R(-D))
 \longrightarrow H^2(B,\mathcal O_B(-D)).
$$
The first arrow comes from the conormal row and the second is restriction, by Cartier adjunction. Restrict the conormal row to $B_p$ and project the ambient cotangent onto $\Omega^1_{E_p}$. The resulting row is the conormal row of the quadric in $\mathbf P^3$ with identical left term, since $R$ and $E_p$ are transverse. Thus the transpose evaluates on the two rulings. This calculation concerns the ordinary blowup and involves no small resolution.

For the scalar, in tangent coordinates on $X$ write the quadratic part of $G|_X$ as $z^t L_p z/2$ and the volume as $J_p\,dz_0\wedge\cdots\wedge dz_3$. Here $J_p$ is **before** Morse normalization. In the blowup chart $z=r(1,u_1,u_2,u_3)$ division of the four-form by $r^3$ has leading term $J_p\,dr\wedge du_1\wedge du_2\wedge du_3$. Adjunction on $E_p$ retains precisely the standard projective frame times $J_p$. For $Q=z_0z_3-z_1z_2$ the conormal boundary of this frame is primitive since the hyperplane class lifts. Its restriction to the line $z_2=z_3=0$ is represented by the double contraction of the projective Euler form with $\partial_2/Q_2,\partial_3/Q_3$. On that line the form is
$$
 \pm (z_0\,dz_1-z_1\,dz_0)/(z_0 z_1),
$$
of trace $\pm1$. This fixes the class as the difference of ruling generators up to sign. The Hessian of $Q$ has determinant one. Changing to split coordinates therefore contributes $\pm1/\sqrt{\det L_p}$, with its sign fixed by the ruling order. The resulting local factor is $J_p\beta_p(L)/\sqrt{\det L_p}$. Compare the other calculation by a product cover in H46 B1 §2.

Consequently the functional is
$$
 \mathcal C_L(u)=\sum_{p\in\Sigma}\frac{J_p\beta_p(L)}{\sqrt{\det L_p}}\,u_p.
$$
It annihilates $1,\lambda$ and the full evaluation blocks. Pairing with the double conormal class on $X_0$ gives $\pm\mathcal C_L(\lambda^2)$. In the H49 B convention the row weights are multiplied by $\lambda$ and the input is $1/q$. Indeed switching ambient members multiplies the volume by $1/\lambda$ and the tangent Hessian by $-1/\lambda$, so the multiplier changes by $\lambda$. This geometric computation fixes the relative factor independently of the interpolation argument. The row weights are **summed** over nodes for a constant orbit input. In particular a permutation sign from the signed cycle cancels the volume sign, and reversal of the choices of ruling changes both orientation signs. The summands agree within each orbit.

## 29. A conormal norm calculation

At a five-plus-one point write $r=iw_+$ for the repeated root and $s=i(-8-5w_+)$ for the singleton. In log coordinates $J_p=\pm1/(1296(r-s))$ by adjunction and $L_p=-(r-s)\lambda(I_4+\mathbf1\mathbf1^t)$. Use $\lvert\beta_p(d)\rvert=12$ from H49 E §3. The orbit has $6\cdot1296$ points. Up to a common factor $\pm i$ its total is
$$
 c_+=\frac{72}{\sqrt5(6w_++8)^3\lambda_+^2}=\frac{9(2+w_+)}{25}.
$$
The other totals follow from annihilation of $1,\lambda$ and distinct slopes. They are $c_-=9(1-w_+)/25$, $c_0=-27/25$. The second moment is $27/5$. This yields nonvanishing without assuming the cap calculation. For the square use the projective trace of the double conormal generator. In H46 B1 §5 the Euler and Koszul factors give its absolute value $6/(6^6\lvert1-t^6\rvert)$. One check of the factor is that the fivefold Čech products on the gradient cover have alternating numerators proportional to $x_j$, with one denominator $F_j$ omitted. The last coboundary gives $\sum x_j F_j=6F$. For $F_i/6$ the matrix with diagonal $x_i^4$ and next entries $-t\prod_{j\ne i,i+1} x_j$ sends $x$ to that gradient vector and has determinant $(1-t^6)W^4$. This yields the reciprocal trace factor by Koszul functoriality. The signed class lies in the one-dimensional invariant primitive $(2,2)$-space, so positivity fixes the sign and
$$
 Z^2=(27/5)^2\,7776(1+4096/729)=1\,500\,768.
$$
The calculation bypasses the analytic normalization of the caps. It still depends on the cited projective trace and local bidegrees. It is a geometric argument under review.

## 29 continued. Integral lifting in the reciprocal toric model

The next steps address the divisibility issue in H49 G. The smooth complete-intersection assertion of H46 B1 cannot simply be invoked for big nef toric pullbacks. We supply the topology needed in this model.

**Step 1. Smooth the nodes by moving only $U$.** Let $S$ be a nearby smooth reciprocal intersection in the same $X$, and $S^\circ$ its part in the dense torus $\mathcal T$ of $V$. There are finitely many critical values near the central value, and changing $U$ smooths all the central nodes. The system cutting out $S^\circ$ consists of full-dimensional Laurent simplices with opposite orientations in the original torus. For every nonzero covector the face equations are Fermat sums in disjoint extremal blocks after clearing the torus units. Their differentials are independent at a common zero by the same block-ratio argument as on the toric boundary. The zero covector gives the smooth complete intersection. The single equations are also nondegenerate since both members are smooth. Thus [Oka, Main Theorem (1.1)](https://doi.org/10.1017/S0027763000003421) applies with $m=5,k=2,I=\varnothing$. In particular $\pi_1(S^\circ)\simeq N=\mathbf Z^6/\mathbf Z\mathbf1$ and $\pi_2(S^\circ)=0$. The Hopf exact sequence gives $H_2(S^\circ,\mathbf Z)\simeq H_2(\mathcal T,\mathbf Z)=\bigwedge^2N$ by inclusion.

**Step 2. Boundary tori kill these generators integrally.** Write $e_I=\sum_{i\in I}e_i$ in $N$. For each nested pair $I\subsetneq J$ with $|I|\ge2,\ |J|\le4$ there is a point of $S$ on this two-ray orbit. Indeed the two extremal blocks each support a Fermat sum with nonzero coordinates. Near such a point, two normal circle directions in $S^\circ$ form a torus representing $e_I\wedge e_J$ under inclusion. The primitive ray loops occur with multiplicity one by toric smoothness and transversality. This torus bounds in $S$. For any four different indices,
$$
 e_{\{i,j,k\}}\wedge e_{\{i,j,k,l\}}-e_{\{i,j\}}\wedge e_{\{i,j,l\}}=e_k\wedge e_l.
$$
Thus the entire $H_2(S^\circ)\to H_2(S)$ map is zero. The $H_1$ meridians generate $N$ since $e_{\{i,j,k\}}-e_{\{i,j\}}=e_k$. For the simple normal crossings boundary with irreducible components indexed by $P$, excision and the Thom isomorphism in degrees one and two give
$$
 0\longrightarrow H_2(S)\longrightarrow\mathbf Z^P\longrightarrow N\longrightarrow H_1(S)\longrightarrow0 .
$$
Indeed the pairwise intersections have real codimension four and can be avoided by chains of dimension at most three. It follows that $H_1(S)=0$, $H_2(S)$ is free and its image is a direct summand. Thus $H^2(S)$ is generated **integrally** by boundary component classes, and $H_3(S)$ is torsion-free by Poincaré duality and the universal coefficient theorem.

**Step 3. The ruling map has saturated image.** Identify the exteriors of the two threefolds $S,R$ outside disjoint node neighborhoods by a smooth trivialization off the singularities. Denote the common exterior by $P_0$ and its boundary by $L$. The link at each node is the circle bundle of $\mathcal O(-1,-1)$ on the exceptional quadric, so the map $H^2(B_p)\to H^2(L_p)=\mathbf Z$ is the difference of bidegrees. The resolved neighborhood retracts to $B_p$. Mayer–Vietoris therefore identifies $\beta(H^2(R))$ with the image of $H^2(P_0)\to H^2(L)$. Its cokernel injects into $H^3(P_0,L)\simeq H_3(P_0)$. The Milnor pieces on $S$ are disk bundles in $TS^3$. Their boundary maps induce isomorphisms on $H_3$ because $S^3$ is parallelizable. Thus $H_3(P_0)$ injects into $H_3(S)$ by Mayer–Vietoris for $S$, proving saturation. Also $H^2(R,\mathcal O_R)=0$ by H49 B §5, equivalently H50 A. Hence the integral lifts are algebraic by the exponential sequence and projectivity.

If $\beta(L')=0$, its exterior restriction glues to zero on the Milnor pieces, giving a class on $S$. Write that class as an integral sum of boundary components. These divisors persist in the deformation and their restrictions agree on the exterior. In fact the toric boundary equations do not depend on $U$, and the exterior can be trivialized preserving those transverse strata. Subtract those components on $R$. The remaining class restricts to zero on the exterior and so is supported on exceptional quadrics by the Thom sequence. Such quadrics push to zero. A boundary component pushes to zero if its image has dimension below two, and otherwise to an integral multiple of a coordinate-pair surface. Indeed at the ray $I$ the image has at least $|I|$ zero coordinates, with $|I|\ge2$ for either equation to vanish there. When $|I|=2$ the image surface is cut by two coordinate hyperplanes on $X_0$. Therefore
$$
 \eta_*(\ker\beta)\subset\mathbf Z H^2.
$$

**Step 4. Divide the signed class by six.** H49 E gives differences of magnitude 12 on the five-plus-one orbits and six on the balanced orbit. Saturation gives a divisor $D_6$ with $\beta(D_6)=\beta(d)/6$. Thus $Z=6\eta_*D_6+mH^2$ integrally. Odd permutations negate $Z$ and preserve $H^2$, so $2mH^2$ is divisible by six. The primitive nature of $H^2$ follows from its square six being squarefree. Since H49 E §9 also gives an integral half of $Z$, both three and two divide $m$. Consequently $Z/6$ is integral algebraic. Alternatively the norm gives $(\eta_*D_6)^2=Z^2/36+m^2/6$, forcing the same conclusion.

## 29 continued. A half-step beyond the uniform ruling differences

**Step 5. Extend exactness to all phase-invariant rows.** In H50 A §13 let $\Phi$ denote the double boundary on the node inputs before substituting the numerator. On $A_0$ invariants the node domain is the sign twist of the permutation modules on triples and two separate sets of singletons. For each subgroup $S_I$ on three letters this domain has zero fixed vectors. Every two-valued tuple has two equal entries among the three, so a transposition fixing it acts by minus one in the volume frame. By semisimplicity this holds on every irreducible constituent. In H50 A §13 steps 3 and 4, the only potential extra cohomology is induced from modules fixed by a three-letter subgroup of the stabilizer, acting trivially on the coordinate curve in step 3 or on its top trace in step 4 and on the complementary twisted factor. After restriction to permutations alone, Frobenius reciprocity excludes every constituent of the node domain just identified. Taking phase invariants cannot add constituents. All the other exactness arguments of A are equivariant. Thus the kernel on all phase-invariant inputs is exactly the sum of the two blocks with phase invariants taken, **without** imposing permutation invariance. In H49 B frames the same argument applies on exchanging $X,Q$.

By duality the complex span of phase-invariant ruling rows is the annihilator of those blocks after weighting by $J_p/\sqrt{\det L_p}$. Here $H^1(R,\Omega_R^1)$ is spanned by divisor classes by Step 3. Averaging over phases realizes invariant rows, and the annihilator statement follows from finite-dimensional transpose duality. For an integral ruling vector in that complex span, saturation in Step 3 gives an integral divisor lift. The lift itself need not be equivariant.

**Step 6. Use a balanced selection of ten triples.** Choose frames so $\beta_p(d)=12$ on each singleton orbit and six on the triple orbit. Transport the ruling orientations by a permutation with the extra sign, well-defined because the stabilizer acts on the rulings by sign. With this convention the scalar $J_p/\sqrt{\det L_p}$ is constant within each orbit. On six letters labeled $\infty,0,\ldots,4$ take the five triples $\{\infty,i,i+1\}$ and the five complements of $\{i,i+2\}$ **within the five finite letters**, using indices modulo five. Each pair lies in two of the ten chosen triples, each letter in five. Let $\gamma$ equal one on both singleton orbits, and on the balanced orbit equal one on the chosen triples and zero on the other ten, always constant on phase lifts.

The difference $\gamma-\beta(d)/12$ is supported on the balanced orbit and has zero sums tested by any polynomial of degree at most two in the six membership indicators. On that orbit every $y_i$ and $y_i^{-1}$ is affine in the corresponding indicator, and $\lambda=1$. The two unsymmetrized evaluation blocks consist of the 64 monomials listed in H49 B §4 and their inverses, with the indicated slope factor. Every one restricts to such a polynomial. Therefore $\gamma$ is in the required annihilator in the sense of Step 5. Obtain an integral divisor $D_{12}$ with $\beta(D_{12})=\gamma$.

Average $D_{12}$ over phases. Its difference from the original lies in $\ker\beta$ over $\mathbf Q$ and pushes to an ambient class by Step 3. Its primitive pushforward is phase-invariant, hence transforms by permutation sign by the Fermat computation on the primitive Dwork invariants. Taking the sign projection consequently preserves that primitive pushforward. On ruling differences this projection is ordinary averaging in the chosen orientations, giving $\beta(d)/12$. Once more use Step 3. Thus $\eta_*D_{12}=Z/12+rH^2$ with $r\in\mathbf Q$. The degree gives $6r\in\mathbf Z$. The norm now gives
$$
 (\eta_*D_{12})^2=10\,422+6r^2.
$$
Since six is squarefree we have $r\in\mathbf Z$. Subtracting $rH^2$ proves the integral algebraicity assertion for $Z/12$.

**Scope and sharpness.** For a phase-invariant integral ruling vector, the singleton entries must be constant separately on the two singleton orbits. Indeed the H50 A blocks include $y_i,y_i^{-1}$ in the first and $\lambda y_i,\lambda y_i^{-1}$ in the second. Taking differences of indices $i,j$, the rows $y_i-y_j$, $y_i^{-1}-y_j^{-1}$ and $\lambda(y_i^{-1}-y_j^{-1})$ give, up to signs, the three moment rows $1,\lambda,\lambda^2$ on the orbit differences of incidence sums, each weighted by the nonzero local scalar and $a-b$. The three slopes separate the three orbit differences. On each singleton orbit equal incidence sums mean equal entries. The orbit averages annihilate the two rows $1,\lambda$, so their triple of averages is proportional to that of $\beta(d)$. The singleton entry is an integer, giving a multiple of $\beta(d)/12$ after averaging. Step 3 then shows that the primitive projection of the image for divisors with phase-invariant ruling data is exactly $\mathbf Z(Z/12)$. Divisors with arbitrary ruling data on this resolution and cycles on other supports lie outside the sharpness assertion. Since $10\,422=9\cdot1158$ and $1158=2\cdot3\cdot193$ is squarefree, only an additional factor of three could divide this class in integral cohomology. The geometric argument alone leaves that possibility open. See the separate marking check in G §29.

---

# G · What the computations add to the geometric arguments

## 18. A regular orientation formula on the whole affine cubic

Keep the coordinates in B §2. In this section $u=ac$, $s=a+c$ and $D=b+4s+20$. Write
$$
N=(b-64)s^2+(16b-1420)s+9b^2-160b-7900,\quad S=N-Du .
$$
For $P(z)=z^6+8z^5-az^4-bz^3+cz^2+8z-1$, set
$$
\begin{aligned}
W_0={}&8u^2+(4000+1600s+16s^2)u\\
&+2055000+34900b-1930b^2-27b^3\\
&+s(495200-8140b+18b^2)+s^2(30000-452b)+s^3(288-4b).
\end{aligned}
$$
Then there is a polynomial $Q$ over the integers such that
$$
\boxed{\operatorname{disc} P=W_0^2+S Q,\qquad D^3W_0=R\ \text{on } S=0.}
$$
Here $R$ is the H49 root with its previous choice of sign. The second equality fixes the orientation. At the fivefold collisions the old expression $R/D^3$ is undefined. The new one is regular. The two closures can therefore be taken starting from the simple-root locus on the affine cubic, including points where $D=0$. At collisions the two equations can still agree. B §2 computes the order-ten term after adding $400S$ to $W_0$, which distinguishes the tangent layers.

**Verification.** Let $B$ be the six by six coefficient matrix in ascending powers of $x,y$ of
$$
\frac{P(x)P'(y)-P(y)P'(x)}{x-y}.
$$
For distinct roots $r_i$ and the Vandermonde matrix $V_{ij}=r_i^j$, $j=0,\ldots,5$, one has $VBV^t=\operatorname{diag}(P'(r_i)^2)$. Taking determinants gives $\det B=\operatorname{disc}P$, extending by polynomiality. For the original monic polynomial in the $y_i$ of H49, rotating the roots by $i$ multiplies the discriminant by $i^{30}=-1$. Thus its square root on the cubic is $iW_0$.

In `G/Determinant50.lean`, `rotate` and `bezout` verify the change of polynomial and the cleared coefficient identity. The definitions `m0` through `m012345` are explicit Laplace expansions on the last rows with the indicated column set. `expand` checks the full expression in terms of $s,b,u$. `global_factor` gives the polynomial cofactor named `factor`, `no_denominator` proves the rotated identity with no inverse hypothesis, and `agree` checks compatibility with H49. The numerical polynomial equalities hold over a commutative ring with the displayed parameters. The identification of the normalized matrix with the discriminant by Vandermonde and the interpretation of the expanded minors are written above. The generator compares the 100-term determinant with the prior Sylvester computation. B uses multiplication in the sextic algebra as an independent check.

## 29. Supplementary lattice check and its assumptions

The signed conormal argument gives a route to nonvanishing without evaluating periods. The following separate check uses the earlier H45 marking solely to test divisibility and identify the integral class. Work in integral cohomology modulo torsion. Transport $t=-4i/3$ to $t=+4i/3$ by negating one coordinate. Mark the latter along the positive imaginary segment from Fermat as in H45 B1. Both the hyperplane class and the product-one invariant space are preserved.

Use the following inputs.

1. H45 B1, `Lattice45.md` §2 describes the pairing coordinates $q_j$ with $\sum_{j=0}^5 q_j=0$ and the norm form $N(q)$ using the [Pham intersection form](https://arxiv.org/pdf/1005.1733#page=5). Integrality in the primitive invariant subspace is equivalent to integral $q$ with $q_0+q_2+q_4$ even. Its adapted coordinates are $((q_0+q_2+q_4)/2,q_1,q_2,q_3,q_4)$.
2. H45 B1, `Marked.md` gives two complex necessary equations for a marked real Hodge class using the [Fermat period formula](https://arxiv.org/pdf/1803.08068#page=21). Apply the same derivation at $4/3$ in place of $\sqrt{80}$. The change of endpoint does not affect the Taylor estimates there. The full H45 archive is inside the frozen verification history.
3. The geometric inputs from E are that the signed class $Z$ is nonzero invariant primitive with square $1\,500\,768$, and that an integral algebraic lift of $Z/12$ exists. The latter requires the topological saturation and balanced selection argument. We also give a check of divisibility at the level of the cohomology lattice independent of that lift.

`G/marking50.py` adapts the integer interval code of H45. The first sixteen steps multiply the argument by $17/16$, starting from $1/2$. The last ends at $4/3$. Rounding outwards on the $2^{-640}$ grid, the four real equations have a nonzero maximal minor omitting column zero. Therefore the normalized solution $X$ with $X_0=1$ is unique. With $q_*=(20,-36,36,-20,6,-6)$ the bounds give
$$
26.05499999\le N(X)\le26.05500001,\qquad
\|X-q_*/20\|_\infty < 2^{-250}.
$$
All comparisons are exact integer comparisons conditional on the period formula and its tail estimates. No vanishing is inferred from proximity.

**Identification.** Orient an integral lift $v=Z/12$ so $q_0(v)>0$. It has square $10\,422$. Thus $26q_0^2<10\,422<27q_0^2$, forcing $q_0=20$. Each integer $20q_j(v)-q_0 q_{*,j}$ has magnitude at most $400\cdot2^{-250}<1$, hence vanishes. The adapted coordinates are $(31,-36,36,-20,6)$ and $31-36+6=1$. This proves indivisibility in the invariant lattice. That lattice is saturated in the full torsion-free cohomology because it is cut out by integral linear equalities. Equivalently, a further division by three would require an integer $k$ with $26k^2<1158<27k^2$, which is impossible. This answers the extra factor left by E **conditional on the H45 marking**. It does not assert divisibility in a Chow group.

Even without the construction of the integral algebraic lift, apply the tighter norm interval to $Z$ itself. Its zeroth coordinate in absolute value must be 240 since $239^2(26.05500001)<1\,500\,768<241^2(26.05499999)$. The same integral rounding gives $q(Z)=\pm12q_*$. The parity condition shows $q_*$ is integral in the lattice. This argument supplies cohomological divisibility only. The integral algebraic representative requires a separate construction such as E.

`G/Mark50.lean` checks the integer bounds for the factor of three, coordinate 20, rounding and the Bézout identity for the adapted coordinates. The geometric norm and the period enclosure are external inputs. The same division issue can also be checked against the conditional lower bound in H45 B3, but that larger computation is unnecessary here.
