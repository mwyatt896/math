# Four translated sections and the infinitesimal Hodge test

> **Work in progress** · [Research overview](../../../README.md) · [Verification scope](../../../CHECKS.md)

This is a direct check of the parent branch's four-section calculation. It uses Hodge 43's Dwork node coordinates. Its algebraic-cycle interpretation depends on the written sheaf comparison and the standard infinitesimal variation of Hodge structures.

## Independent certificate by direct evaluation

Let $F=\sum_{i=0}^5 x_i^6-6tW$, $t^2=-80$, $W=\prod x_i$. For a primitive cube root $z$, take the projective automorphism $g_u=\operatorname{diag}(z^{2u_j})$ where $u=(0,v_1,v_2,v_3,v_4,-\sum v_i)$ modulo three. The indices below count from zero in lexicographic order on $\{0,1,2\}^4$. The image quadric is defined by $Q_u=\sum z^{-4u_j}x_j^2$. Pulling this defining equation back by $g_u$ gives the original quadric exactly. The multiplier $\lambda=df/dF$ is unchanged at corresponding nodes.

Set
$$
 B_u(G,H)=3402\, T_8\big(\lambda\,(g_u^*G)(g_u^*H)\big).
$$
The entries are computed in the normalized frames of Hodge 43. This symmetric pairing on sextics factors through the degree-six Jacobian quotient. At every node of the original quadric, $\lambda x_j\partial_iF=x_j\partial_i f$ is the value of a quadratic. Multiplication by the second sextic gives an ordinary octic, killed by $T_8$. Transport gives the same assertion for the translates.

The 36 generators $x_j\partial_iF/6=x_i^5x_j-tx_jW/x_i$ in degree six have distinct leading monomials of exponent at least five. None of their remaining terms has such an exponent. Thus the 426 degree-six monomials with every exponent at most four are a basis.

The exact modular control in translates.py uses
$$
 p=61,\qquad i=11,\quad W_0=19,\quad z=13,\quad t=15
$$
with $i^2=-1,\ W_0^2=-5,\ z^2+z+1=0,\ tW_0=-20$. For each translate the code verifies the equations and gradient relation at all 486 nodes and independently evaluates the 426 monomials there. It performs no character decomposition. Gaussian elimination gives
$$
 \det(B_0+B_{27}+B_{46}+4B_5)\equiv31\pmod {61}.
$$
The fractions used to define the entries have denominators prime to 61. This reduction exists in the indicated number field since the square classes of $-1,-5,-3$ are independent over the rationals. Thus the determinant is nonzero in characteristic zero. Conjugating the root choices preserves nonvanishing.

## Why three translates cannot do the job

For any three translated quadrics $Q_r=\sum_i c_{ri}x_i^2$ with every $c_{ri}\ne0$, the product $Q_1Q_2Q_3$ vanishes at every node of the three sections. It kills every corresponding evaluation pairing, even with arbitrary separating rows. Fewer than three can be padded with repetitions.

To see that its degree-six Jacobian class is nonzero, the coefficient of $x_i^4x_j^2$ for $i\ne j$ is
$$
 \left(\prod_{r=1}^3 c_{ri}\right)\sum_{r=1}^3 c_{rj}/c_{ri}.
$$
If every such coefficient vanished, the transpose of the entrywise reciprocal matrix multiplied by $(c_{ri})$ would equal $3I_6$, impossible for a product through dimension three. No term $x_i^4x_j^2$ appears in any of the 36 Jacobian generators above. The product therefore supplies a nonzero common radical vector. This proves the minimum four for this translated family and this rank objective. The proof does not address arbitrary nondiagonal quadrics or every possible cycle construction.

## Passage to rational algebraic cycles, conditional on the geometric comparison

Let $\chi(P)\in H^2(X,\Omega_X^2)$ denote the double connecting class of a degree-12 numerator using the adjunction volume, as in the parent plan. Put $V(P)=[\lambda P]\in C_8$. Assume the comparison $g^*\chi(P)=c\,\partial_2\partial_1 V(P)$ with one nonzero scalar independent of $P$, the claimed injectivity on $C_8$, and divisor spanning on the resolution $g:Z\to X$. Choose a rational divisor $A$ on $Z$ with nonzero pairing against $g^*\chi(W^2)$. Such a divisor exists by Serre duality, since $T_8(V(W^2))\ne0$. Put $S=g_*A$. Its functional $\langle S,\chi(P)\rangle$ factors through a linear functional $L_A$ on $C_8$.

There is a rational construction of a class realizing the precise detector up to scale. Let $K$ be the product-one sign group extended by coordinate permutations. Its determinant character is the sign $\epsilon$ of the permutation. Every element preserves $F$ and $f$, and acts on the adjunction volume by $\epsilon$. Set
$$
 S_{\rm alt}=\frac1{|K|}\sum_{k\in K}\epsilon(k) k_*S.
$$
This is rational and algebraic. It has degree zero because the sign character sums to zero, hence it is primitive by weak Lefschetz. By the projection formula and naturality, $k^*\chi(P)=\epsilon(k)\chi(k^*P)$. Therefore
$$
 \langle S_{\rm alt},\chi(P)\rangle
 =\frac1{|K|}\sum_{k\in K} L_A\big(k^* V(P)\big).
$$
Here the factors of $\epsilon(k)$ cancel. On octic evaluation the action merely permutes normalized nodes. At boundary nodes rescaling a representative by a fourth root does not change degree-eight values. At the torus common negation also has no effect. The same compatibility applies to $\lambda P$, whose twist is eight.

The invariant annihilator of $E_8$ is one-dimensional. Before imposing the annihilator condition the three invariant rows are the means of the three support orbits. The octics $\sum x_i^8$ and $(\sum x_i^4)^2$ give independent triples $(2,4,630)$ and $(4,16,900)$. The row $T_8$ supplies the remaining direction. The averaged functional is nonzero by evaluation at $W^2$, fixed by the entire group. It follows that $\langle S_{\rm alt},\chi(P)\rangle=c' T_8(\lambda P)$ with $c'\ne0$. Every $g_u$ has determinant one. Thus the same $c'$ works for their pushforwards with the corresponding translated detector. In particular the rational cycle
$$
 A_*=(g_0)_*S_{\rm alt}+(g_{27})_*S_{\rm alt}+(g_{46})_*S_{\rm alt}+4(g_5)_*S_{\rm alt}
$$
has the asserted invertible polarized matrix up to one nonzero scalar. The rationality argument uses the character projection. Merely prescribing a row over the rationals in evaluation coordinates would not ensure it had a rational cycle preimage.

## What is isolated?

For a smooth sextic fourfold, the Kodaira–Spencer directions modulo projective equivalence are $R_6$, the degree-six Jacobian quotient. Via the adjunction volume, $H^1(T_X)\cong H^1(\Omega_X^3)$. The normal sequence and the projective Euler sequence identify both spaces with $R_6$. In local splittings $s_i$ of $dF$, the Kodaira–Spencer cocycle for $G$ is $G(s_j-s_i)$, up to a sign. Its action on the class for $H$ contracts the volume with
$$
 GH(s_j-s_i)\wedge(s_k-s_j).
$$
This is exactly the double exterior connecting cocycle for $\chi(GH)$, up to a common choice of sign. This identification uses the standard infinitesimal Hodge variation by Kodaira–Spencer contraction. See [Villaflor Loyola, Proposition 7.1](https://arxiv.org/pdf/1812.03964#page=17) for the hypersurface product criterion and [Braun et al., equations (2.21)–(2.24)](https://arxiv.org/pdf/2401.00470#page=10) for its sextic application at the Fermat point.

For a rational cycle clear denominators first. The first-order condition that its parallel translate remain Hodge is vanishing of the above pairing for every $H$. The computed determinant forces zero tangent on a local moduli slice. Equivalently, in the 462-dimensional space of sextic polynomials the Hodge tangent space consists of the 36 trivial directions from linear coordinate change and rescaling. On the slice the local Hodge germ of that class is an isolated reduced point by Nakayama's lemma. This addresses the Hodge locus of the specified class. It makes no assertion that the moduli space or all Hodge loci are isolated, or that 426 rational cycle classes have been constructed.

The modular determinant check is independent of the sheaf comparison. The rational cycle and Hodge locus conclusions require the comparison and geometric inputs stated above. They are written arguments and have not been checked in Lean.
