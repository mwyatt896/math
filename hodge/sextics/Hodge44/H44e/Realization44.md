# Which first-order obstructions have geometric probes?

> **Work in progress** · [Research overview](../../../README.md) · [Verification scope](../../../CHECKS.md)

**Hodge 44, branch 5.** Results here concern algebraic incidence and evaluation over characteristic zero. The positive conclusions about cohomology additionally require the comparison developed in branches 2 and 3. The number 300 measures the dimension of a first-order obstruction space for moving a nodal cut. The dimension of the rational algebraic classes is a separate question.

## 1. An exact algebraic obstruction on a fixed nodal section

Let $X=V(F)\subset\mathbf P^5$ be a smooth sextic fourfold. Suppose $f$ has degree $a\ge1$, its hypersurface is smooth, and $X\cap V(f)$ is nodal with nodes $\Sigma$. Use matching affine frames, write $df(p)=\lambda_p dF(p)$, and let $E_k$ be the image of evaluation of homogeneous degree-$k$ forms $S_k$ at the nodes. Put $C_k=\mathbf C^\Sigma/E_k$. A frame-free version uses the fibers of $\mathcal O(k)$ at the nodes and $\lambda$ of twist $a-6$.

For a candidate sextic direction $G$, let
$$
 \Phi(G)=[\lambda G]\in C_a,\qquad \mu_H:C_a\to C_{a+6},\quad[v]\mapsto[Hv],\quad H\in S_6.
$$
Multiplication is well defined since $H E_a\subset E_{a+6}$. The obstruction measured by the product $GH$ is $\mu_H\Phi(G)$. Any linear functional $T$ annihilating $E_{a+6}$ gives the symmetric **bilinear** test $B_T(G,H)=T(\lambda GH)$. It descends to both copies of $\operatorname{im}\Phi$. Its self-pairing need not be positive or even nonzero on a nonzero vector.

**Incidence criterion.** In the deformation $F_s=F-6sG$, a tangent vector with $\dot s=1$ preserving all labeled nodes and allowing $f$ to move exists exactly when $\Phi(G)=0$. To see necessity, differentiate the two defining equations at a moving node. They give
$$
 dF(\dot p)=6G(p),\qquad \dot f(p)+df(\dot p)=0,\qquad
 \dot f(p)=-6\lambda_p G(p).
$$
For the converse choose a degree-$a$ form $\dot f$ with these evaluations. Trivialize the moving smooth ambient $X_s$ to first order near each node by the implicit function criterion. The first-order variation of the function cut out by $f+s\dot f$ at the old critical point then vanishes. Its four first derivatives can be canceled by the unique tangent displacement obtained from the invertible Hessian. These are local linear equations at finitely many distinct points and supply the velocities of the marked points. The argument concerns dual numbers only. A tangent direction need not integrate.

Thus
$$
 B_T(G,H)\ne0\quad\Longrightarrow\quad \Phi(G)\ne0.
$$
The converse for *some* $H$ and one fixed $T$ is equivalent to nondegeneracy on $\operatorname{im}\Phi$. This converts a measurement search into a rank test on a specific quotient. When ranks match, a nonzero row in any chosen basis gives a complementary probe. Replacing the originally specified target $G^2$ by $GH$ changes the target. A projection or recovery argument is required before using the latter as a substitute.

## 2. The 486-node Dwork quadric

Use the section, representatives and three support orbits of Hodge 43. Take $a=2$, $\lambda=(1/3,1/3,1/63)$, and $T=T_8=-45 A_2+5 A_4+A_6/9$, with arithmetic means over the three orbits. The resulting form $B_T$ has the following exact ranks.

| Even sign character | Rows | $E_2$ | $E_6$ | $E_8$ | $\Phi$ | $B_T$ |
|---|---:|---:|---:|---:|---:|---:|
| Trivial | 66 | 5 | 35 | 60 | 30 | 30 |
| Each of 15 pairs | 28 | 1 | 19 | 28 | 18 | 18 |
| Combined | 486 | 20 | 320 | 480 | 300 | 300 |

Consequently for **every** sextic polynomial $G$,
$$
 [\lambda G]\ne0\pmod{E_2}
 \quad\Longleftrightarrow\quad
 \exists H\in S_6:\ T_8(\lambda GH)\ne0.
$$
A sextic monomial suffices for $H$, by linearity. For the original direction $G=W$, the choice $H=W$ succeeds with $-5/567$. The test has radical dimension $462-300=162$ on all sextics. It computes the infinitesimally admissible deformation directions without solving the moving-node system. This does not give the dimension of a global moduli component.

**How to verify.** In probes.py, the order-16 sign group consists of product-one sign changes modulo common negation. Its characters are the empty set and the 15 coordinate pairs $A$, identified with their complements $C$. Write $y=x^2$ coordinatewise. Representatives are all permutations of $(1,-1,0,0,0,0)$ and $(1,1,-1,-1,0,0)$ up to sign, and all six permutations of $(1,1,1,1,1,-5)$. For a degree $k$ use the two types of columns
$$
 x_A y^r,\quad(x_C/W_0)y^s,\qquad
 |r|=(k-|A|)/2,\quad |s|=(k-|C|)/2,
$$
omitting negative degrees. Here $x_A=\prod_{i\in A}x_i$, $W_0$ is the common torus product and $W_0^2=-5$. Each squared pattern is one sign orbit. At a boundary orbit one type survives at most, and both types occur on the torus. If neither survives, omit the row. Divide by $x_A$ when nonzero, otherwise by $x_C/W_0$. On the torus the ratio of the two types is $1/\prod_{i\in A}y_i$. This leaves rational evaluation matrices. In the bilinear form restore the square of the removed factor, respectively $\prod_{i\in A}y_i$ or $\prod_{i\in C}y_i/(-5)$. The orbit weight is the corresponding coefficient of $T_8$ divided by the number of squared patterns in its support group, multiplied by $\lambda$. Distinct characters are orthogonal because their product is nontrivial.

The obstruction rank is the rank of the concatenation of $E_2$ and the scaled $\lambda E_6$, minus the rank of $E_2$. For the smooth quadric $E_2\subseteq\lambda E_6$ also follows immediately by writing a quadratic in the linear derivatives of $f$ and replacing these by $\lambda\partial_iF$. The script performs rational row elimination. independent.py bypasses the character calculation by listing all 486 points over $\mathbf F_{41}$, checking the gradients, all octic columns and the same ranks. Reduction alone supplies lower bounds in characteristic zero under the indicated integral model. The rational block calculation supplies both bounds. These linear computations rely on the geometric node list from Hodge 43.

## 3. A sharp family of controls in all degrees

Let $d\ge3$, $m=d-2$, and use coordinates $x_i,y_i$ for $1\le i\le3$ on $\mathbf P^5$. Here the letters $y_i$ are independent coordinates. Put
$$
 Q=\sum x_i y_i,\quad F=\sum (x_i^{d-1}y_i+c_i y_i^d),\quad
 c_i=\frac{d-2}{d b_i^{d-1}},\qquad (b_1,b_2,b_3)=(1,2,4).
$$
The ambient hypersurfaces are smooth. Indeed simultaneous vanishing of the two partials of each summand of $F$ forces that pair of coordinates to vanish. At a singularity of their intersection write $dF=\rho\,dQ$ with $\rho\ne0$. If $y_i\ne0$, then $x_i^m=\rho/(d-1)$ and $(y_i/x_i)^{d-1}=b_i^{d-1}$. All nonzero $x_i y_i$ therefore have absolute values proportional to the corresponding $b_i$ with the same proportionality constant. No nonempty subcollection can sum to zero since its largest magnitude exceeds the sum of the others. Hence $y=0$.

Rescale so $\rho=1$. The singular points are exactly the nonzero elements of $(\{0\}\cup\mu_m)^3$ modulo common $\mu_m$. Their number is
$$
 N=\frac{(m+1)^3-1}{m}=1+(d-1)+(d-1)^2.
$$
The mixed Hessian of $F-Q$ there is diagonal with values $m$ on active coordinates and $-1$ on inactive ones. The pure blocks vanish. Restriction to the tangent space of the quadric imposes $x\cdot dy=0$. Since the mixed block is invertible and sends $x$ to $m x$, the resulting radical is exactly the radial line. Each projective singularity is a node.

This reaches the lower bound in [Kloosterman, Theorem 1.1](https://arxiv.org/pdf/1503.05420#page=2) for a nodal complete intersection of type $(2,d)$ with defect and without induced defect. The only defining quadric up to scalar is smooth because $d>2$, so induced defect is excluded. A plane lies on this threefold. Its class and the hyperplane surface class are independent in rational homology. One way to see this is to push them to the smooth degree-$d$ fourfold. There the plane has intersection with $h^2$ equal to 1 and self-intersection $d^2-3d+3$ from its normal sequence, while the second surface has class $2h^2$. Proportionality would force plane self-intersection $1/d$. Weak Lefschetz for the complete intersection gives $b_2=1$, so there is defect. Equivalently the defect calculation of [Kloosterman, Prop. 4.7](https://arxiv.org/pdf/1503.05420#page=7) uses columns of degrees $d-2,2d-4$ weighted by the node relation. As the derivatives of $Q$ span the linear forms, the first group becomes redundant after row scaling. The remaining evaluation has defect one by the following calculation.

**Exact measurement.** On the grid, replace $x_i^{m+1}$ by $x_i$. Monomials with individual exponents between zero and $m$ form a basis of functions on the full grid by univariate interpolation and tensor product. All nonconstant basis monomials vanish at the origin, so remain independent upon deleting it. Invariants under common scaling have total degree divisible by $m$. Nonconstant invariant basis monomials have total degrees $m,2m,3m$. All except $P=(x_1x_2x_3)^m$ lift to degree $2m$ by increasing a positive exponent by $m$ if necessary. Therefore the evaluation rank is $N-1$, and adjoining $P$ increases it to $N$. The separator is the sum of the means over nonempty supports $S$ with coefficients $(-1)^{3-|S|}$. Root averages first force every exponent to be divisible by $m$, then inclusion-exclusion requires all three variables to occur. This gives zero on all degree $2m$ columns and one on $P$.

### A counterexample to relying on a self-pairing

For the sextic, $m=4$, $N=31$, and $\lambda=1$ in these frames. The image of $\Phi$ has basis the 19 monomials with individual exponents at most four and total six. Indeed reduction of a degree-six monomial has total six or two, the latter killed by the quotient. The basis count is $\binom82-3\binom32=19$. The separator pairing is an invertible permutation matrix, pairing exponent $u$ only with $(4,4,4)-u$. This follows because products must have three strictly positive exponents divisible by four and total twelve.

| Sextic direction | Nonzero obstruction | Self-test | Complement |
|---|---|---:|---|
| $G_+=x_1^2x_2^2x_3^2$ | Yes | 1 | $G_+$ |
| $G_-=x_1^4x_2^2$ | Yes | 0 | $x_2^2x_3^4$ |

In fact $G_-^2=x_1^4x_2^4$ on the grid, so every separator misses that square. Both directions obstruct a first-order deformation, but the equal-direction test loses one. Using the displayed complement restores a response of 1 on the mixed product. The plane is visible from the original equations. The example tests the method in a family with a known witness.

## 4. The cost of finding the next section

Fix $a$ and a pencil $F_s=F_0-6sG$ of sextics defined over $\overline{\mathbf Q}$. Consider smooth members and auxiliary degree-$a$ forms with nodal intersection. For this fixed degree only **finitely many algebraic pencil parameters** can admit a cut and a probe with $[\lambda GH]\ne0$ modulo $E_{a+6}$.

Indeed the number of nodes is at most $6a(a+4)^3$ by intersecting the complete intersection with three general combinations of the Jacobian minors of degree $a+4$. Their base locus on the threefold is finite, so each successive general member cuts down all remaining positive-dimensional components. For each permitted positive number of nodes take the locally closed incidence of marked distinct nondegenerate nodes. We need not exclude extra nodes for this argument. The locus where the differential to the pencil vanishes on the full Zariski tangent space is constructible by augmented Jacobian rank tests. On any irreducible smooth stratum of that locus the restricted differential vanishes too. A function on a smooth irreducible variety over characteristic zero with zero differential is constant. A finite stratification therefore gives finitely many parameters, algebraic since the data and the constructible image are defined over $\overline{\mathbf Q}$. Section 1 places every positive mixed probe in that locus.

This is an elimination target for each fixed degree. The bound on node count does not supply a degree bound for the first successful section. For Dwork, take $G=W$. A pencil-tangent test sees only the specified direction. The statement gives no exclusion of other Hodge directions on other fibers.

On a smooth projective fourfold, a primitive middle cohomology class restricts to zero on each smooth section of a positive multiple of the chosen polarization. Indeed the Gysin image of its restriction is cup product with the section class, zero for the chosen polarization and its multiples. Gysin in degree four from a smooth ample section is injective by duality with weak Lefschetz in degree two. Thus a continuous sampling law giving the discriminant measure zero has zero detection probability. Any viable distribution for a primitive class must charge the relevant singular strata. This fits the [restriction formulation of Brosnan–Fang–Nie–Pearlstein, Theorem 6.5](https://math.umd.edu/~pbrosnan/Papers/gg-current.pdf#page=16). Its universal existence condition remains open.

## Verification boundary

- probes.py checks the grid reduction for degrees 3 through 20, the sextic 19-dimensional pairing and the exact Dwork character blocks. independent.py checks all Dwork rows by a separate finite-field computation.
- Realization44.lean checks the inclusion-exclusion arithmetic, complement and orthogonality conditions, controls, rank additions and the velocity implication. It assumes the indicated root averages or identities as inputs to the corresponding arithmetic. The scripts supply the matrix ranks. Incidence geometry, geometric comparison, smoothness, interpolation basis, the character decomposition and the universal realization problem are outside the Lean certificates.
- The sharp plane family is an example of the known type of defect in Kloosterman’s theorem. No priority claim is made.
