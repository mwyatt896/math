# Recovering a complete intersection from a Hodge class

> **Work in progress** · [Research overview](../README.md) · [Verification scope](../CHECKS.md)

**Proposed converse for independent review · 20 December 2026**

## 1. The test and its range

Let $X=V(F)\subset\mathbf P^{2n+1}_{\mathbf C}$ be smooth of degree $d$, with $n\ge2,\ d\ge3,\ (n-1)(d-2)\ge2$. Write $S=\mathbf C[x_1,\ldots,x_N]$, $N=2n+2$, $s=(n+1)(d-2)$, and let $\Omega$ be the projective volume form. Let $u$ be a **nonzero rational primitive** $(n,n)$-class, also viewed as a homology class by duality. Define its degree-$s$ functional and the homogeneous ideal of factors it kills by
$$
 \ell(P)=\int_u\operatorname{Res}\frac{P\Omega}{F^{n+1}},
 \qquad I_j=\{a\in S_j:\ell(a S_{s-j})=0\}.
$$
Use zero spaces for negative indices. The ideal $I=\oplus I_j$ contains the Jacobian ideal $J(F)$. Indeed pole reduction puts the relevant classes in filtration at least $n+1$, which pairs to zero. By the primitive residue identification, $\ell\ne0$ and it determines $u$ linearly. The quotient $A=S/I$ has a perfect pairing between complementary degrees with top $s$, directly by the definition.

**Hypothesis.** $I$ is an Artinian complete intersection, so it has a homogeneous regular sequence of $N$ generators $f_i$ of degrees $e_i$. This is a condition on the class. We assume no representing cycle.

**Proposed equivalence.** Under this hypothesis the following statements are equivalent.

1. The full marked Hodge period scheme in the smooth polynomial parameter space is smooth and reduced at $F$.
2. Every tangent vector lifts to second order in that scheme, meaning a solution over $\mathbf C[\epsilon]/(\epsilon^3)$ with the given first derivative.
3. There exists a linear functional $\psi:S_{s+d}\to\mathbf C$ satisfying the two conditions
$$
 \psi((I^3)_{s+d})=0,\qquad
 \psi(F_k q)=\ell(\partial_k q)
 \quad(q\in S_{s+1},\ F_k=\partial_kF,\ 1\le k\le N).
 \tag{1}
$$
4. $F\in I^2$.
5. There exist homogeneous generators $p_1,q_1,\ldots,p_{n+1},q_{n+1}$ of $I$ with $\deg p_i+\deg q_i=d$ and
$$
 F=\sum_{i=1}^{n+1}p_i q_i .
 \tag{2}
$$

In that event $u$ is a nonzero rational multiple of the primitive class of $Z=V(p_1,\ldots,p_{n+1})$, with scheme multiplicities. Exchange each pair if necessary. One of the $p_i$ gives a detecting divisor of degree at most $\lfloor d/2\rfloor$. Conditions 3 and 4 are finite linear tests for a given $F,\ell$. Neither requires continuing a period numerically. The input still requires an exact functional or a proven description of $I$.

A smooth reduced support of a nonreduced period scheme is insufficient. A tangent calculation confined to a subfamily, such as the Dwork pencil, is also insufficient. The implication 4 to 5 below uses only polynomial algebra and smoothness of $X$.

## 2. From second-order propagation to (1)

The socle count gives $\sum(e_i-1)=s$, hence $\sum e_i=Nd/2$. All $e_i\le d-1$, since $J(F)\subset I$ is primary to the irrelevant ideal and fewer than $N$ generators cannot contain it. More precisely, choose the generators of degree $d-1$ among linear combinations of the $F_k$. Their images modulo the lower generators must span the degree-$(d-1)$ minimal generator block. Any deficit would again give fewer than $N$ generators whose ideal contained $J(F)$.

The tangent space to the marked Hodge scheme is $I_d$. The local equations are the periods against the filtration $F^{n+1}$ of the primitive variation. Differentiate the pole-order $n$ equations with numerators of degree $s-d$ to obtain the condition $\ell(GS_{s-d})=0$; lower pole orders impose no first-order condition at a Hodge point. This uses the classical residue description with polynomial numerators held fixed and the mark transported flatly. Smoothness gives statement 2.

Suppose every $G\in I_d$ lifts with equation $F+\epsilon G+\epsilon^2 H$. Test any fixed numerator $h\in I_{s-d}$ in pole order $n$. The order-two coefficient is
$$
 -n\ell(hH)+\frac{n(n+1)}2\int_u\operatorname{Res}
              \frac{hG^2\Omega}{F^{n+2}}=0.
$$
The first term vanishes because of $h$. Polarize in $G$. With $\psi(P)=(n+1)\int_u\operatorname{Res}(P\Omega/F^{n+2})$, this proves vanishing on $I_d I_d I_{s-d}$. The second identity of (1) is Griffiths pole reduction. Here $\psi$ is a functional on actual polynomials. Replacing it by a functional on the Jacobian quotient could lose precisely the derivative term needed below.

For a product of three generators and a complementary monomial, there are two cases. Any generator chosen from the $F_k$ gives vanishing by pole reduction because the derivative of an element of $I^2$ is in $I$. Otherwise all three degrees are at most $d-2\le s-d$. Distribute the remaining monomial among the three factors to reach $d,d,s-d$. This proves (1).

## 3. The decisive matrix identity

Write $F_k=\sum_i M_{ki} f_i$, $D_{kj}=\partial_k f_j$. Since $\psi$ kills $I^3$, perfect pairing gives a unique symmetric matrix over $A$ determined by
$$
 B_{ij}\in A_{e_i+e_j-d},\qquad
 \psi(f_i f_j R)=\ell(B_{ij}R),\quad R\in S_{s+d-e_i-e_j}.
$$
A negative-degree entry is zero because that complementary piece of $A$ is zero. For $R\in S_{s+1-e_j}$, (1) gives
$$
 \ell((MB)_{kj}R)=\psi(F_k f_j R)=\ell((\partial_k f_j)R).
$$
Thus $MB=D$ in $A$. The determinant of $D$ is nonzero in $A_s$, the complete-intersection socle theorem in characteristic zero. It can also be seen by applying the Koszul comparison from B1 to $f_i=\sum_k x_k(\partial_k f_i)/e_i$. The top cohomology class with numerator $\det D/\prod_i e_i$ and denominator $\prod_i f_i$ is the nonzero coordinate generator. A numerator in $I$ would give a coboundary.

Every determinant term of $B$ has degree $2\sum e_i-Nd=0$. Hence $\det B$ is a nonzero scalar. Euler now gives
$$
 x^t MB=x^tD=0\text{ in }A,\qquad x^tM=0\text{ in }A,\qquad
 dF=x^tM f\in I^2 .
$$
Here $dF$ in the last equality means $d$ times the polynomial. This is the point at which a first-order description of an annihilator has become an equation for a supported cycle.

## 4. Splitting the equation

Write $F=f^t C f/2$ with $C$ symmetric and entries homogeneous of degree $d-e_i-e_j$. Negative degrees mean zero. For (1) there is a quick check. Differentiating this presentation and comparing in the free conormal module $I/I^2$ gives $M=DC$ over $A$. Therefore $\det D=\det D\det C\det B$. Both latter determinants are constants, so $\det C\det B=1$.

For the implication from 4 alone, here is a separate polynomial argument. Write $l_a=\#\{e_i\le a\}$, $h_a=\#\{e_i\ge d-a\}$, $1\le a<d/2$ integral. Set all generators except the $h_a$ high ones to zero. The remaining generators cannot multiply one another in $F$. Impose also the $l_a$ equations $(Cf)_i=0$ on low rows. Every point of the resulting set is singular on the affine cone of $F$, since the terms with derivatives of coefficients vanish too. Only the origin is possible, so height gives $N-h_a+l_a\ge N$.

In increasing degree order this gives $e_i+e_{N+1-i}\le d$: a degree above half needs enough low partners, and two low degrees already satisfy the inequality. Since the total sum is $Nd/2$, all these pair inequalities are equalities. Thus $h_a=l_a$. On the locus just used, each row of exact degree $a$ has only the constant block on degree $d-a$ left. Any rank deficiency in this square block would allow at least one equation to be dropped, contradicting height. For even $d$, put $l=\#\{e_i<d/2\}$. Kill those low generators, impose the $l$ low rows of $Cf$, and impose the middle constant block times the middle generators equal to zero. Again these equations force a singular point of the cone. The height bound gives $2l+\operatorname{rank}(C_{\rm mid})\ge N$, so this block too is invertible. Therefore $C_0=C(0)$ is invertible.

Set $T=C_0^{-1}(C-C_0)$. Its nonzero entries have strictly positive degrees $e_i-e_j$, so $T$ is nilpotent and self-adjoint relative to $C_0$. The finite binomial series $U=(1+T)^{1/2}$ is a graded invertible change and $U^t C_0 U=C$. The constant form pairs complementary degrees. The equal-degree middle block has even size and splits into hyperbolic pairs over $\mathbf C$. Applying these changes to the generators gives (2) without a square-root choice in a polynomial function field.

## 5. Algebraic recovery and propagation

The $p_i,q_i$ form a regular sequence. The surface or higher-dimensional complete intersection $Z$ cut by the $p_i$ lies on $X$, and has dimension $n$. Put $a_i=\deg p_i,\ E=\prod a_i,\ h=c_1(\mathcal O_X(1))$. Along $Z$ the $q_i$ do not vanish simultaneously. Thus $Z\hookrightarrow X$ is a regular embedding with normal sequence given by the kernel of $\oplus_i\mathcal O_Z(a_i)\to\mathcal O_Z(d)$. The self-intersection formula gives
$$
 [Z]^2=E[z^n]\frac{\prod_i(1+a_i z)}{1+dz},
 \qquad
 ([Z]-E h^n/d)^2=\frac{(-1)^n}{d}\prod_i a_i(d-a_i)\ne0 .
$$
These formulas apply to the scheme cycle without a smoothness assumption on $Z$.

Vary all $p_i,q_i$ freely near the tuple. The complete intersections are a flat family, so their classes are locally horizontal. The derivative of the map to equations $\sum p_i q_i$ has image $I_d$. The period functional of the primitive cycle therefore annihilates $I_d S_{s-d}=I_s$. As $A_s$ is one-dimensional it is proportional to $\ell$. The primitive residue pairing identifies the two cohomology lines, and rationality gives rational proportionality. The nonzero self-intersection implies $u|_{V(p_i)\cap X}\ne0$ by factoring restriction through the supported cycle.

The flat family of these cycles preserves the original marked class. Slice the tuple space transversely to the kernel of the derivative. Its image germ is a smooth submanifold of dimension $\dim I_d$ contained in the period scheme, whose Zariski tangent has this same dimension. The local ring is regular by equality of dimension and embedding dimension. This proves 5 implies 1 and completes the equivalence. This direction agrees with the known variational theorem for complete intersections.

On any irreducible marked Hodge component reached by this argument, the bound $m=\min a_i$ holds throughout for this mark. Near the tuple the incidence fills an open neighborhood of the component. The locus of cuts preserving a nonzero reading is closed analytically by proper base change and the vanishing-germ property, and is constructible by stratification, hence closed algebraically. The projective bundle of all degree-$m$ cuts projects it properly to the component. This proof allows reducible and singular limits and does not assume the limiting annihilator is still a complete intersection. Each component of a system of several marks can be treated the same way for a common cut if injectivity holds generically. See B5 for the additional rank conditions.

## 6. Two tests against overstatement

**The dimension and degree restriction matters.** Take the Fermat cubic fourfold, so $s-d=0$. Choose two planes agreeing in the first two coordinate-pair equations, but with distinct final slopes $a,b$, $a^3=b^3=-1$. Use plane equations $x-\alpha y=0$ in each pair. Their difference is primitive. In the Jacobian ring modulo all coordinate squares, the plane residue determinant has pair factor $3\alpha(x+\alpha y)$, from differentiating the linear factor and the complementary quadratic. Subtraction gives final factor proportional to $x+(a+b)y$. The annihilator of each such nonzero two-variable factor upstairs is $(x-cy,y^2)$ for its coefficient $c$. Tensoring the pairs gives a complete intersection with degrees $1,1,1,2,2,2$. But $(a+b)^3=1$. The three linear generators cut a plane outside the cubic in the sense that it is not contained in it. In degree three every product in $I^2$ contains a linear generator, so $F\notin I^2$. The full Hodge scheme is nevertheless a smooth divisor because $h^{3,1}=1$ and its single differential is nonzero. This computation uses the complete-intersection residue determinant formula [2].

**Special Dwork direction.** At a smooth nonzero parameter of the sextic fourfold, the invariant functional has no annihilator of positive degree at most four. Distinct degree-$j\le4$ monomials have distinct product-one phase characters. For a given monomial choose a multiple of degree 12 of the form $W^2,\ x_i^6 W$ or $x_i^6x_j^6$, allowing $i=j$. This is always possible by the partitions of $j$. In the Jacobian ring $x_i^6=tW$, so that multiple has nonzero pairing with the invariant class, since $t\ne0$ and the invariant middle pairing is nondegenerate. Other terms of the same polynomial are killed by their characters for the same multiplier. Thus the six-generator hypothesis, which would require average degree three, fails here. This explains why our special class requires further geometry. It does not exclude a combination of several complete-intersection classes.

## 7. Prior work and verification boundary

* See [Duque Franco and Villaflor Loyola, §6](https://arxiv.org/pdf/2112.14818#page=17) for the second-order invariant of Maclean and fake linear cycles. We worked directly with the pole-order equations to retain the derivative term.
* [Villaflor Loyola, Theorem 1.2](https://arxiv.org/pdf/1812.03964) gives the complete-intersection residue formula used for the cubic control [2]. [Kloosterman, Theorem 1.1](https://arxiv.org/pdf/2104.14845#page=2) treats Hodge loci starting with complete intersections.
* [Li, Theorem 5.1](https://rstation.ai/problems/hodge_conjecture/papers/41/v1) gives a sufficient splitting criterion for a specific sextic degree list. The proposed converse here derives square-ideal membership and nondegeneracy from the given assumptions. No priority claim is made.
* The socle theorem can also be found in [Eisenbud and Ulrich, Theorem 7.1](https://www.math.purdue.edu/~bulrich/papers/published%20version%20of%20Duality%20for%20Residual%20Intersections.pdf).
* Reverse.lean checks selected integer degree, pairing, determinant and rank implications, with maps and perfectness supplied. It does not define a Hodge structure, a polynomial period scheme, the Jacobian ring or the cycle class map. The finite binary tests in reverse46.py are controls. None of the software establishes the geometric equivalence.
