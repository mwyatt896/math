# From a degree d construction to every multiple rd

> **Work in progress** · [Research overview](../../README.md) · [Verification scope](../../CHECKS.md)

This is a proposed written extension of E's tripling argument. It uses the complete-intersection class formula of [Villaflor Loyola](https://arxiv.org/abs/1812.03964). No general priority or Lean certification is claimed.

## 1. Hypotheses and construction

Let d ≥ 2 be even. Start with a decomposition of the Dwork polynomial F_{d,s}=Σ X_j^d−ds∏X_j in d variables as a sum of d/2 products of homogeneous factors with positive degrees, defining a middle-dimensional cycle by the first factors. Assume the decomposition varies over a finite étale cover of s^d≠1. For d=2 use a single point of the smooth quadratic divisor. For any integer r≥2 use d blocks of r variables x_{j,a}, write X_j=∏_a x_{j,a} and let E_{j,i} be the elementary symmetric functions of the r numbers x_{j,a}^d. In particular E_{j,r}=X_j^d. Set ε=(−1)^(r−1) and s=εt. A smooth parameter t for degree rd satisfies s^d≠1.

In one block the rth power sum in x_a^d equals

    εr E_r + Σ_{1≤i<r/2} E_i G_i + [r even] (r/2) E_{r/2}².

Indeed logarithmically expand −r log(1−E₁z+E₂z²−...) at degree r. Apart from the first and last terms, assign each monomial to its smallest index i. Each G_i has leading term (−1)^r r E_{r−i} plus a polynomial in strictly smaller indices. This follows because the quadratic term E_i E_{r−i} comes from two distinct indices. Newton.py verifies this decomposition for 2≤r≤24.

Summing over blocks and adding the product term gives εr F_{d,s}(X) plus these extra products. For even r, pair the d middle squares two at a time, factoring U²+V²=(U+iV)(U−iV). Thus the rd-variable equation has rd/2 product terms, each of total degree rd and with both factors positive. On a smooth fibre the full list of rd factors has no projective common zero, as such a zero would be singular. In the polynomial ring this makes it a homogeneous system of parameters, hence a regular sequence in any order. The first factors give a complete intersection, flat in the family by the Koszul resolution. This proves the geometric construction without needing flatness of a block-product map.

## 2. Nonvanishing and rank

At Fermat write J for the old determinant of the derivatives of the full list of paired factors. By the chain rule the new determinant is a nonzero constant times

    J(X) ∏_j ∏_{a<b} (x_{j,a}^d−x_{j,b}^d).

Indeed first differentiate through the coordinates X_j and E_{j,1},...,E_{j,r−1}. In these coordinates the extra rows are triangular up to permutation, scalars and the invertible two-by-two changes in the even case. For each block replacing E_r by X divides the ordinary symmetric-function Jacobian by d X^(d−1), cancelling the variable factors from differentiating the dth powers. This polynomial identity on the torus extends everywhere. For d=2 the starting Jacobian is a nonzero constant of two independent linear forms.

Modulo x_{j,a}^{rd−1}, each surviving old exponent b≤d−2 becomes a permutation of b,b+d,...,b+(r−1)d. No term exceeds the cap rd−2, different inputs have disjoint supports, and every old exponent ≥d−1 yields a zero term after reduction. Thus independence of primitive class polynomials is preserved. Equivalently on complementary residue indices e=d−2−b, the new profile contains all e+kd for k=0,...,r−1.

At the Fermat point we can further use all coordinate permutations and independent rd-th roots of unity. To transport an independent diagonal translate g to t, first take the family at parameter t times the product of the entries of g, then apply g. This gives a family on the desired pencil, even though g alone is generally not a fibre automorphism. All transformed families can be pulled back to a common finite étale cover. At Fermat the full diagonal characters distinguish the individual capped monomials, so character selection and permutations span the entire specified supports over C. The rational span has the same dimension by extension of scalars. Transport preserves this rank on every smooth finite fibre. C §8 then supplies a relative Chow projector onto this span, using a kernel correction if necessary. It makes no assertion about the complementary motive.

## 3. Sextic base and relationship to earlier work

[The 17 December rStation post and its follow-ups](https://rstation.ai/r/hodge_conjecture/posts/163) already describe generators covering all 1,170 forced dimensions. Its degree-six family becomes H65's by negating b and d in coordinates (a,b,c,d,e,f) and taking the untwisted quadratic. This changes both cubic differences to sums and flips the first two pair products. We withdraw any suggestion that this family or the aggregate rank has priority here. The comparison below uses an exact characteristic-zero calculation. Full.py uses H64's polynomial arithmetic and A's independently factored determinant.

* H65 B supplies sorted patterns 012234, 001344, 011334. A checks the factored determinant. Full.py drops nonzero constants and last-pair weights since their exponents distinguish them.
* H64 E supplies 002334, 011244 and 012234. At Fermat set k³=−1/4 and h=k. Full.py computes the full determinant modulo the fifth powers and this cubic. The polynomial for k is irreducible over Q. No cancellation between its basis coefficients is possible.
* Use the post's two-triple construction on (a,b,c) and (x,y,z). With q=a²+b²+c² and A=a⁴+b⁴+c⁴−a²b²−a²c²−b²c² and similarly q',A', write F=qA+q'A'+3(abc−u xyz)(abc−u⁻¹ xyz) with u+u⁻¹=2t. At Fermat an invertible change of the last two rows gives abc,xyz. The determinant contributes 002244 with a nonzero coefficient 144 in this basis. These covers are unramified on the smooth base by the parameter equations.

Full.py enumerates all capped sextic exponents and groups them by differences modulo six. The six sorted profiles account for all 750 characters purely of middle type, of total dimension 1,170. This excludes no additional rational classes in mixed characters at special parameters. Their degree 6r descendants supply the lower bound

    (6r)! (2^(−r) + 4·4^(−r) + 8^(−r)).

## 4. Additional quartic input

For the quartic in coordinates X,Y,Z,W take α²=2, λ⁴+2s²λ²+1=0 and c=2sλ/α. On X=λY the equation factors as

    (Z²+αZW+W²+cY²)(Z²−αZW+W²−cY²).

Use the first factor and the plane. The residual polynomial off the plane is divisible by X−λY. All parameter roots remain distinct for s⁴≠1. At Fermat the last pair determinant is 4α(W²−Z²) and the plane pair determinant supplies the XY coefficient 4λ². This gives sorted residue profile 0112. Pattern 0022 follows by doubling d=2. At degree twelve the latter overlaps the inflated 002244 profile. The former contributes 12! / 2³ = 59,875,200 additional directions. Total for the seven distinct profiles is 306,860,400. E's census gives 40 pure profiles, so 33 are outside these constructions. At degree 18 the sextic input gives six of 45 profiles, totalling 1,212,949,705,968,000. These are theoretical dimension bounds by orbit counting, not claims to have listed billions of equations.
