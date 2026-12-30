# Reverse reconstruction audit and simultaneous Dwork jets

> **Work in progress** · [Research overview](../README.md) · [Verification scope](../CHECKS.md)

The five conditions in Hodge 46 Part I agree under the stated assumptions. I found no counterexample to that equivalence. I clarify the scheme, normalization and boundary below. For the nonzero Dwork line, the obstruction of rank 120 coexists with explicit spaces of directions admitting simultaneous lifts through orders two, three and four. These lifts concern the **full marked Hodge period scheme**.

## 1. Independent audit of the five implications

Work over $\mathbf C$ on the full smooth degree-$d$ hypersurface parameter space, with a flat marking of a nonzero primitive rational $(n,n)$-class on a $2n$-fold. Write $N=2n+2,\ s=(n+1)(d-2),\ S=\mathbf C[x_1,\ldots,x_N]$. Put
$$
L_r(P)=\int_u\operatorname{Res}(P\Omega/F^{r+1}),\qquad
\ell=L_n,\qquad I_j=\operatorname{Ann}(\ell)_j.
$$
Assume $I$ is an Artinian complete intersection and $s-d\ge d-2$. The latter restriction excludes the cubic fourfold among $n\ge2,\ d\ge3$.

**Tangent and pole equations.** Use the ideal of the period functions before taking a radical. Primitive residues of pole at most $n$ give the equations. Their polynomial numerators generate the required filtration locally by the residue theorem and constant filtration ranks. The first derivative of a pole-$n$ equation along $G$ is $-n\ell(hG)$, $\deg h=s-d$. Lower pole derivatives vanish at the marked point by type. Thus the tangent space is $I_d$. Smoothness supplies lifts of all tangents. In an order-two deformation $F+\epsilon G+\epsilon^2H$, testing $h\in I_{s-d}$ eliminates the term $-n\ell(hH)$. What remains is $n(n+1)L_{n+1}(hG^2)/2$. Polarization uses lifts of $G,K,G+K$ separately. The derivative of the usual rational primitive in Griffiths reduction gives
$$
 (n+1)L_{n+1}(F_i q)=\ell(\partial_i q),\qquad q\in S_{s+1}.
$$
So the correct functional is $\psi=(n+1)L_{n+1}$ on polynomials. There is no extra factorial. Its Jacobian contribution is essential.

**Products.** Since $J(F)\subset I$ has height $N$, the $N$ generators have degrees $e_i\le d-1$. Modulo those of lower degree the gradient spans the entire remaining degree-$(d-1)$ block by the same height argument. Choose that block from the gradient. A triple using it vanishes under $\psi$ because $\partial(I^2)\subset I$. Every remaining triple times a complementary monomial can be distributed into degrees $d,d,s-d$, since each generator degree is at most $d-2$. Thus $\psi((I^3)_{s+d})=0$. Without the degree condition or the generator argument one has only the restricted triple test.

**Matrix step.** Write $f$ for the column of generators, $\nabla F=M f$ and $D_{ij}=\partial_i f_j$. The perfect grading of $A=S/I$ gives symmetric $B_{ij}\in A_{e_i+e_j-d}$ from the functional $R\mapsto\psi(f_i f_j R)$, since changing $R$ modulo $I$ adds a triple. Negative-degree targets are zero. Test the derivative identity with $q=f_jR$ and $\deg R=s+1-e_j$. The term $f_j\partial_iR$ dies, so $MB=D$ in $A$. Euler expresses the regular sequence as $f_i=\sum_j x_jD_{ji}/e_i$. The induced map of Koszul complexes carries the top fraction for the $f_i$, multiplied by $\det D/\prod e_i$, to the coordinate top fraction. Hence $\det D\ne0\bmod I$. The Hilbert series yields $\sum(e_i-1)=s$, so each determinant term of $B$ has degree zero. Since $\det M\det B\ne0$, $B$ is invertible. Euler again gives $x^tD=0$ modulo $I$, whence $x^tM=0$ there and $d\cdot F\in I^2$.

**Splitting from square membership alone.** For $F=f^tCf/2$ use the symmetric weighted coefficient matrix. For each integer $a<d/2$ keep only the $h_a$ generators of degree at least $d-a$ and set the others to zero. Impose the $l_a$ rows of $Cf$ of degree index $e_i\le a$. These equations force a singular point of the cone, since high-high coefficients and their derivatives vanish identically. Height gives $l_a\ge h_a$. In sorted order each pair of opposite degrees sums to at most $d$. The socle sum forces equality throughout. A rank defect in a complementary constant block now removes one necessary row from $N$ equations, impossible by height. In even degree the same argument kills all low generators and imposes the low rows and the middle constant block. Its rank must equal the number of middle generators. Thus $C_0=C(0)$ is invertible. Entries of $T=C_0^{-1}(C-C_0)$ strictly raise generator degree. This makes $T$ nilpotent over $S$, and its self-adjointness yields $U^tC_0U=C$ for the finite binomial polynomial $U=(1+T)^{1/2}$. Split the complementary blocks and the even-size middle form over $\mathbf C$. The resulting generators satisfy $F=\sum p_iq_i$. This splitting over $\mathbf C$ makes no claim of descent of the individual equations.

**Cycle and return.** The $p_i$ define a scheme complete intersection $Z$. The $q_i$ never vanish together on $Z$, making the normal sequence on $X$ surjective onto $\mathcal O_Z(d)$. With $a_i=\deg p_i$ and $E=\prod a_i$, self-intersection of this regular embedding gives $E[z^n]\prod(1+a_i z)/(1+dz)$. Subtracting $E^2/d$ gives $(-1)^n\prod a_i(d-a_i)/d\ne0$. Flat tuple variation in the open of regular sequences with smooth equation gives horizontal fundamental classes with multiplicities. This can also be seen by restricting the relative fundamental class to each fiber by flat base change. Its derivative in equation space fills $I_d$. Thus the cycle functional kills $I_d S_{s-d}=I_s$, using generation in degrees at most $d-1$. The residue pairing and the one-dimensional socle identify the primitive lines. Rational classes then give rational proportionality. Slicing tuple space transversely to the kernel produces a smooth submanifold of dimension $\dim I_d$ inside the period scheme. Equality with embedding dimension implies regularity even before reduction.

The degree bound concerns the transported mark on an irreducible marked component. For the proper family of cuts, the stalk of its higher direct image equals the cohomology of the cut. Restriction of a flat mark is a section of this sheaf. Vanishing of a germ is open and the rank condition is constructible on a finite algebraic stratification of an algebraic marked base. The nonzero locus is closed, and proper projection preserves closedness. For a purely local analytic marking one needs only analytic neighborhoods. Propagation to untracked jumps of the rational Hodge space does not follow.

## 2. Non-complete-intersection test

Put $C=I/I^2$, $\delta[c]=(\partial_i c\bmod I)_i$, and $\rho(a)=\sum a_i[F_i]\in C$. When $\psi$ kills all relevant triples, perfect duality gives a graded symmetric $A$-bilinear pairing $\beta$ of degree $-d$ on $C$ by $\ell(\beta(c,b)R)=\psi(cbR)$ in complementary degrees. Necessarily
$$
 \beta(\rho(a),b)=a^t\delta b,\qquad
 [F]\in\operatorname{rad}\beta\subseteq\ker\delta .
$$
The first assertion is pole reduction and the second uses Euler on $b$ and the first identity. Thus the conormal syzygy test is $\ker\rho\subseteq(\operatorname{im}\delta)^\perp$. The identity $MB=D$ alone supplies no invertibility in this setting.

Two controls distinguish the failures. For the transverse sum of six C marks at Fermat in Hodge 46 B5, its verified common-ideal input gives $I_5=J_5$ and $I_j=0$ below five. Smoothness supplies the $6+6+6$ test and any other triple of total degree 18 has a Jacobian factor. Hence the pairing exists while $(I^2)_6=0$, leaving $[F]\ne0$ in its radical. Conversely, on the nonzero Dwork line the pairing cannot exist. Write $m_{ijk}=x_i^3x_j^2x_k$, $T=x_3x_4x_5$. The relation
$$
 6(m_{120}m_{201}-t^3m_{351}m_{425})=
 F_2x_0^3x_1^4+F_1t x_0^4T+F_0t^2x_2T^2
$$
has left side in $I^2$. The coefficient vector on the right, applied to $\delta m_{012}$, gives $6t^2W^2$ in $A$, nonzero. This checks the pole normalization directly. The corresponding 120 polarized obstructions do not exclude higher lifts in special directions.

## 3. New simultaneous jets on the Dwork line

Let $F=\sum x_i^6-6tW$, $W=\prod x_i$, $t\ne0$, $t^6\ne1$. Assume a nonzero invariant primitive rational Hodge mark and normalize $\ell(W^2)=1$. A simultaneous lift through order $r$ on a space $U$ means a map to the full period scheme over $\mathbf C[U]/\mathfrak m_0^{r+1}$ whose derivative is inclusion into the deformation slice, with a possible overall sign. Here $\mathbf C[U]$ denotes polynomial functions on $U$.

| Coordinates of the generating $m_{ijk}$, all indices distinct | Dimension | Order reached | Multisets checked by order |
|---|---:|---:|---|
| $j\in\{0,1,2\},\ k\in\{3,4,5\}$ | 36 | 2 | 666 |
| $k=j+3,\ 0\le j\le2$ | 12 | 3 | 78, 364 |
| $i\in\{3,4\},\ j\in\{0,1\},\ k\in\{3,4,5\}$ | 8 | 4 | 36, 120, 330 |

**Proof.** On the degree-six monomial slice complementary to $J(F)_6$ take the scalar function
$$
 \Phi(G)=\int_{u(G)}\operatorname{Res}\frac{\Omega}{F-G}.
$$
Its zero and derivative equations give the marked Hodge scheme. Indeed they read the pole-one period and all pole-two periods in slice directions. The omitted directions are supplied by infinitesimal linear coordinate changes of the moving polynomial, which together with the fixed slice span $S_6$ near zero. Their periods are scalar multiples of $\Phi$ by infinitesimal change of variables, or by pole reduction with a linear coefficient. This proves the assertion as equations, including on nilpotent bases.

The product-one diagonal group acts on the slice and fixes $\Phi$ by flat transport. Its Hessian at zero is $2\ell(GH)$. The independent degree-six test in jets.py partitions 462 monomials into 426 characters. Removing the 36 distinct high terms in $x_j(x_i^5-tW/x_i)$ leaves one representative per character. Its only radical directions are the 120 monomials $m_{ijk}$, since the invariant degree-12 monomials are $W^2,x_i^6W,x_i^6x_j^6$, each with nonzero reading. The script verifies the complementary monomial for every other surviving character. Denote this radical by $V$ and the span of the other 306 representatives by $B$.

Solve $d_B\Phi(v+b)=0$ uniquely for $b=b(v)\in B$ by the implicit function theorem. The Hessian on $B$ is invertible and $b(0)=db(0)=0$. Uniqueness makes the solution equivariant. Put $\phi(v)=\Phi(v+b(v))$. Its derivative equals the remaining derivative $d_V\Phi$ on this graph. The constant and linear parts of $d\phi$ vanish. In a homogeneous term of order $a$ in this derivative evaluated on $h\in V$, the $a$ inputs and $h$ must have trivial product character by invariance. We must check **every** $h\in V$, even those outside $U$.

The script tests the complete set of multisets of $a$ inputs drawn from each row for $2\le a\le r$. For each sum of exponent vectors it subtracts the last coordinate from every other coordinate modulo six. The negative of that character never occurs among the 120 test characters. As a direct check in order two, any compatible triple has directed edges $j\to k$ forming a triangle. Two edges from the first block to the second cannot occur in such a triangle. Thus $d\phi|_U$ vanishes through order $r$ as a full covector. Integrating along the line from zero implies $\phi|_U$ vanishes through order $r+1$. The graph $v+b(v)$ truncated to degree $r$ is the claimed simultaneous lift.

The corrections can be computed recursively without solving a nonlinear system. If $b_{<a}$ consists of the corrections already chosen, define the homogeneous degree-$a$ term by
$$
  2\ell(b_a(v)H)=-[d\Phi(v+b_{<a}(v))(H)]_a
  \quad(H\in B).
$$
In particular $2\ell(b_2(v)H)=-\psi(v^2H)$. This is unique on $B$ and uses the same pole normalization as the audit. The coefficients require the higher period data. The absence of the obstructing characters is independent of those coefficients.

At the next order each row admits invariant terms. For example the sixth power of one $m_{ijk}$ is invariant and can contribute to degree five of the reduced gradient. Symmetry alone cannot decide its coefficient. The table gives lower bounds on jet orders without asserting optimality, an analytic Hodge branch, or a cycle away from the marked fiber.

## Inputs and reproduction

The geometric inputs include Griffiths residues, pole reduction, flatness of relative fundamental classes, the regular embedding self-intersection formula, and the analytic implicit function theorem. Background includes [Duque Franco and Villaflor Loyola, §6](https://arxiv.org/pdf/2112.14818#page=17), [Villaflor Loyola, Theorem 1.2](https://arxiv.org/pdf/1812.03964#page=2), [Kloosterman's complete-intersection theorem](https://arxiv.org/pdf/2104.14845) and [the Stacks Project, regular immersions](https://stacks.math.columbia.edu/tag/0638). The non-CI controls use Hodge 46 B5 §3 and Hodge-Seventh-Branch §3.

Run python3 -B jets.py in this directory. It checks the finite characters, dimensions of the graded pieces by monomial counts, numerical degree ranges and the allowed next-order examples. Cohomological and implicit-function arguments remain written mathematics.
