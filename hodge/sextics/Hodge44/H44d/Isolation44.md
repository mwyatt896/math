# Four translated cycles and the marked Hodge locus

> **Work in progress** · [Research overview](../../../README.md) · [Verification scope](../../../CHECKS.md)

**Hodge 44, branch 4, second note.** This is a written argument for review. It assumes the conormal comparison in Conormal44.md and the exact orbit test in Normalized.md. It also uses standard infinitesimal variation of Hodge structure (IVHS), Serre duality and complex comparison. The matrix entries below need no period integration. The determinant is an exact finite computation outside Lean.

## Claim and scope

Let $X$ be the smooth sextic $F=\sum x_i^6-6tW=0$ in $\mathbb P^5$, with $W=\prod x_i$ and $t^2=-80$. The inputs above yield a primitive rational algebraic class whose four specified translates, summed with coefficients $(1,1,1,4)$, give a class with **reduced isolated Hodge locus in a marked local deformation slice of dimension 426**. The resulting cycle can be taken integral with signs. This is a statement about one parallel-transported class. In the projective space of smooth equations its local locus is the 35-dimensional coordinate-change orbit. The full group average giving a class on the invariant line has a different infinitesimal rank.

Write $S=\mathbb C[x_0,\ldots,x_5]$, $R=S/(\partial_0F,\ldots,\partial_5F)$, and $G$ for the product-one diagonal sixth roots modulo common scalars. Work with the quadric $Q$, its resolved section $g:Z\to X$, the node-value space $U$ of degree eight, and the map $\Phi$ of the comparison. In this degree the additional quartic columns are redundant. Put
$$
 v(P)=(\lambda_pP(p))_p,\qquad
 L_0(P)=3402\,T_8(v(P)),\qquad
 T_8=-45 A_2+5 A_4+\tfrac19 A_6 .
$$
Here $P$ is a form of degree 12 and the three averages use the normalized frames in Hodge 43. In particular $L_0(W^2)=-30$. The factor 3402 is a computational normalization.

## 1. Why one rational cycle can be used for every translate

Let $K$ be the group of product-one signs modulo common negation, extended by permutations. Let $\epsilon$ be the permutation sign. The group preserves both equations, acts on the blowup, and stabilizes $W^2$. Under a signed permutation $k$, the adjunction volume transforms by $\det k=\epsilon(k)$. Every conormal boundary is natural, hence
$$
 k^*\chi(P)=\epsilon(k)\chi(k^*P).
$$
The action on homogeneous forms by substitution is unambiguous for these representatives in the even degrees used here. The quotient class of $v(W^2)$ is nonzero by the orbit separator. Its image by $\Phi$ is nonzero by the comparison isomorphism. By Cycles44.md §1 choose an integral divisor $A$ with $g^*\chi(W^2)\cdot A\ne0$.

Use the unnormalized sign projector
$$
 A'=\sum_{k\in K}\epsilon(k)k_*A,\qquad D_0=g_*A'.
$$
The pairing of $D_0$ with $\chi(W^2)$ is $|K|$ times the original one. A transposition reverses $D_0$ and preserves $h^2$, so $D_0\cdot h^2=0$. Thus the signed integral cycle is primitive in cohomology. The functional $\ell(P)=\chi(P)\cdot D_0$ is invariant under ordinary substitution by $K$, since the two signs cancel.

For precision, define $L:U\to\mathbb C$ by $L(v)=\Phi([v])\cdot A'$. It kills octic evaluations and $L(v(P))=\ell(P)$. Average $L$ over $K$ acting on $U$ by the ordinary fiber action. The map $v$ commutes with substitution because the two equations are fixed and $df=\lambda\,dF$ at the nodes. Therefore the average still takes the value $\ell(P)$ on every $v(P)$. This argument needs no assertion of equivariance of $\Phi$ without its determinant twist.

There are three orbits on the normalized nodes. At the boundary the change of representative is a fourth root of unity, invisible in degree eight, and on the torus it is at most a common sign. Thus invariant functionals on $U$ are combinations of the three means. The octic columns $p_4$ and $p_2^2$, with $p_j=\sum_i(x_i^2)^j$, have respective orbit values $(2,4,630)$ and $(4,16,900)$. They are independent. Their common annihilator on orbit means is the one-dimensional space spanned by $T_8$, which kills all octic columns. It follows that
$$
 \ell(P)=c L_0(P)\quad\text{for all }P\in S_{12},\qquad c\ne0.
$$
This proves representability up to one common scalar by an integral algebraic cycle. There is no assertion that the arithmetic normalization 3402 itself gives integral periods.

For $\sigma\in G$, use product-one lifts. They preserve the adjunction volume, and projection gives
$$
 \chi(P)\cdot \sigma_*D_0=cL_0(\sigma^*P).
$$
The scalar is identical for all translates, including those for which the original quadric is moved. Taking a weighted sum of these pushforwards is therefore legitimate. Averaging the class over all of $G$ at the outset would change the test.

## 2. The differential is the polynomial product pairing

Here is a verification for the specific double connecting map, independent of identifying it by residue integrals. Let $T=T_{\mathbb P^5}|_X$, $N=\mathcal O_X(6)$ and $a=dF:T\to N$. Let $\omega$ be the chosen nowhere vanishing adjunction form. The normal sequence identifies the Kodaira–Spencer map of equation deformations, up to convention of sign, with the boundary $\kappa:H^0(N)\to H^1(T_X)$. The Euler sequence gives $H^1(T)=0$, so this is onto and induces $R_6\simeq H^1(T_X)$. Here $F\in(\partial F)$ by Euler. The partials are a regular sequence since $X$ is smooth and the gradient ideal has only the origin as its affine zero set. At degree six there are no degree-one relations among the partials. Thus $\dim R_6=462-36=426$.

Using $\omega$ as in Cycles44.md §4, the two exterior conormal sequences are the tangent sequences
$$
 0\to T_X\otimes N\to T\otimes N\xrightarrow{a} N^2\to0,\qquad
 0\to\wedge^2T_X\to\wedge^2T\to T_X\otimes N\to0.
$$
In the second sequence use $v\wedge w\mapsto a(w)v-a(v)w$. On an affine trivializing cover choose splittings $s_i$ of $a$, viewed as sections of $T\otimes N^{-1}$ with $a(s_i)=1$. For $U_1,U_2\in S_6$, the first boundary of $U_1U_2$ is represented by $(s_j-s_i)U_1U_2$. A lift to the middle bundle of the second sequence is $(s_j-s_i)\wedge s_i\,U_1U_2$. Its coboundary on a triple overlap equals
$$
 (s_k-s_j)\wedge(s_j-s_i)\,U_1U_2.
$$
This is the negative of the cup product followed by exterior multiplication for the two Kodaira–Spencer cocycles in that ordering. Contraction into $\omega$ proves
$$
 \chi(U_1U_2)=\pm(\kappa(U_1)\wedge\kappa(U_2))\mathbin{\lrcorner}\omega.
$$
Only a common convention sign is relevant. The form is symmetric, with the exterior sign canceled by the cohomological sign.

Let $D$ be a fixed rational Hodge class, transported locally by the flat connection. Its Hodge locus is the vanishing of its image in the quotient by $F^2$ of the Hodge filtration. Reality makes this equivalent on points to type $(2,2)$. Infinitesimally the derivative lands in $H^{1,3}$ by Griffiths transversality and is, up to sign, contraction of $D$ by the Kodaira–Spencer class. This is the standard IVHS formula [1, (2.a.7)]. Pair it against the spanning classes $\kappa(U_2)\mathbin{\lrcorner}\omega\in H^{3,1}$. Contraction is a derivation, and the exterior product of the original forms of degrees 2 and 3 vanishes in complex dimension four. Moving the contraction to the other factor thus gives, up to the same fixed conventions,
$$
 B_D(U_1,U_2)=D\cdot\chi(U_1U_2).
$$
Serre duality is perfect and contraction with $\omega$ identifies $T_X$ with $\Omega_X^3$. Hence the tangent space on a marked transverse slice is precisely the radical of $B_D$ on $R_6$. This proof also establishes descent of the pairing to the Jacobian quotient. It computes a first derivative of the Hodge condition on a fixed class, not a dimension count for a space of cycles.

## 3. The rank certificate and its interpretation

Take $z$ a primitive cube root of unity and $\sigma_u=\mathrm{diag}(z^{2u_i})$. In order, use the four tuples
$$
 (0,0,0,0,0,0),\quad(0,1,0,0,0,2),\quad
 (0,1,2,0,1,2),\quad(0,0,0,1,2,0).
$$
Their entries sum to zero modulo 3. Put $D=\sum_u w_u(\sigma_u)_*D_0$ with weights $(1,1,1,4)$. This is a signed integral primitive algebraic class. The matrix tested by H44e/translates.py is
$$
 \sum_u w_u L_0(\sigma_u^*(U_1U_2))=B_D(U_1,U_2)/c.
$$
The normalization in this display fixes the convention that the cohomological pairing is defined by $\chi$. The IVHS interpretation is unchanged by a common sign.

I reran the finite-field script. The symmetric matrix on the 426 monomials of degree six with each exponent at most four had determinant **31 modulo 61**. The chosen reductions are $i=11$, $W_0=19$, $z=13$, $t=15$ in $\mathbb F_{61}$, where $i^2=-1$, $W_0^2=-5$, $tW_0=-20$, $z^2+z+1=0$. The three independent quadratic subfields used to generate the coefficient field correspond to the independent square classes $-1,-5,-3$ in $\mathbb Q^*/(\mathbb Q^*)^2$. Thus these choices define a simultaneous reduction on the coefficient ring with the indicated denominators inverted. All denominators from the orbit means and multipliers are prime to 61. Each normalized boundary point is included once by fixing its first nonzero entry to 1. On the torus use common sign to fix the first square-root choice. Substituting the translates before evaluation gives exactly the pullback action on polynomials. Consequently the determinant in characteristic zero is nonzero. This inference reduces the matrix coefficients only, with no reduction of the unknown scalar $c$ or the geometric class.

For an independent basis check, the 36 degree-six Jacobian multiples have distinguished monomials $x_i^5 x_j$ with coefficient 6. The other term of each is a scalar times $x_j\prod_{k\ne i}x_k$, with every exponent at most two. Thus the 426 monomials used are a basis on every smooth member here.

The radical in §2 is zero. In a marked 426-dimensional local slice there are 426 equations with invertible derivative. Equivalently, the local maximal ideal of the zero germ has zero cotangent space and vanishes by Nakayama. The marked locus is therefore a reduced point. In the smooth open of $\mathbb P(S_6)$ of dimension 461 the infinitesimal projective action has dimension 35 by the same Jacobian calculation. A local transverse slice times a neighborhood of the identity in $\mathrm{PGL}_6$ gives analytic local coordinates by the inverse function theorem. The family and the marking are locally transported along this action. Thus the corresponding germ in the equation space is exactly the smooth local projective orbit. No assertion about global components or other marked classes follows.

## 4. Sharpness within the specified family

**At least four diagonal translates are needed.** For any at most three translates, repeat them to make three. Let $q_1,q_2,q_3$ be their diagonal quadric equations. The sextic $U=q_1q_2q_3$ vanishes on all their node sets, so is in the common radical of the translated pairings. It is nonzero in $R_6$. Indeed a Jacobian multiple involving only even exponents can only be a linear combination of $x_i^6$ with coefficients summing to zero, by inspecting the distinguished monomials and the term in $W$. In variables $y_i=x_i^2$ this is a diagonal cubic. A nonzero diagonal cubic cannot have a linear factor $\sum b_i y_i$ with all $b_i\ne0$. Eliminating $y_0$ using that linear form forces the coefficient of $y_0^3$ to vanish by the mixed terms, and then all others must vanish. This applies to each $q_i$. The lower bound applies to arbitrary weights, even complex ones, on this family. It is not a lower bound for arbitrary algebraic cycles.

**The full group average has rank 306.** For $\bar D_0=\Pi_G D_0$, averaging monomials kills every product with exponents not all congruent modulo six. The 426 basis exponents $e$ in degree six give distinct characters. Indeed two representatives of a character differ by a uniform shift modulo six. For a shift $d=1,2,3$, preserving the sum would require exactly $d$ entries to wrap. For $d=1$ this requires an exponent 5. For $d=2,3$ it requires a sum at least $d(6-d)>6$. Larger shifts reduce to these by reversing the roles. In a surviving product the common residue $r$ is 0, 1 or 2, and the unique possible partner is $f_i=(r-e_i)\bmod 6$. The following table suppresses zeros.

| Partition of 6 in the basis | Residue giving a partner |
|---|---:|
| 42, 33 | 0 |
| 411, 3111 | 1 |
| 222, 2211, 21111, 111111 | 2 |
| 321 | none |

For 321 the three choices each force an exponent 5. In every surviving product $x^{e+f}=t^{2-r}W^2$ in $R$, using $x_i^6=tW$. Its pairing is nonzero, since $t\ne0$ and $\ell(W^2)\ne0$. Thus the only zero rows are the $6!/3!=120$ permutations of $(3,2,1,0,0,0)$. The rank is 306. This controls an important distinction. The invariant class used to generate the rational primitive line and the four-translate class giving isolation have different first-order deformation behavior. The positive tangent dimension of the former does not by itself give a positive-dimensional locus.

## 5. Prior results and limits

This example is genuinely nonsplit under linear coordinate changes. The 21 second partials of $F$ are the distinct monomials $30x_i^4$ and $-6t\prod_{k\ne i,j}x_k$, with nonzero coefficients. Thus the second polar map is injective. Any nontrivial direct sum in disjoint variables has a nonzero mixed differential operator of order two in that kernel. This excludes projective equivalence to the Fermat sextic.

The full-rank criterion and isolation phenomenon for sextics have precedents. Braun and Valandro [2, §5.4] give an example of rank 426 at the Fermat member. Braun, Fortin, Lopez Garcia and Villaflor Loyola [3, (2.22)–(2.24)] describe the matrix, its identification with tangent codimension and the full-rank consequence. Our transfer above identifies the specific algebraic conormal map and the same scalar across all translates for a special nonsplit Dwork member. A targeted search found no verified earlier presentation of this exact certificate. It does not establish priority. No flux quantization shift, physical tadpole bound, globally isolated variety among all Hodge classes, nonreduced example or general Hodge conjecture follows.

1. J. Carlson, M. Green, P. Griffiths and J. Harris, [Infinitesimal variations of Hodge structure (I)](https://publications.ias.edu/sites/default/files/infinitesI.pdf), §2(a), especially (2.a.7), pp. 143–144.
2. A. P. Braun and R. Valandro, [G4 Flux, Algebraic Cycles and Complex Structure Moduli Stabilization](https://arxiv.org/pdf/2009.11873#page=25), §5.4, (5.16)–(5.18).
3. A. P. Braun, H. Fortin, D. Lopez Garcia and R. Villaflor Loyola, [More on G-flux and General Hodge Cycles on the Fermat Sextic](https://arxiv.org/pdf/2401.00470#page=10), §2, (2.22)–(2.24).
