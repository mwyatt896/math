# Ordinary cohomology at the second parameter $c=8i$

> **Work in progress** · [Research overview](../../README.md) · [Verification scope](../../CHECKS.md)

The two horizontal forms have **nonzero product** in the full ordinary eight-coordinate calculation. With the residue convention and frame order of the first calculation, the resulting direction in derivatives with respect to $c$ is
$$
 \boxed{\displaystyle e_0+78i\,e_1-\frac{965}{2}e_2.}
$$
This is a calculation of the restricted class. Its interpretation as a compact cycle requires the separate graph, section comparison and compact restriction arguments.

## Inputs and the signed forms

Use the variable $r$, with $s=i(r-2)$, $b=c-s=i(10-r)$ at this parameter. Define
$$
\begin{aligned}
 Z&=(r-10)^3(r-2)^3,\qquad v=Z/u,\qquad z=Z/27,\\
 T&=-2(r-2)^2(r^2+16r-44),\qquad P=(r-10)^3(r-2)^5,\\
 F&=u^2-Tu+P,\qquad \eta^2=uF,\\
 F_v&=v^2+2(r^2+16r-44)v+(r-10)^3(r-2),\\
 G&=(r-10)^3(r-2)^2,\qquad w_v=G\eta/u^2 .
\end{aligned}
$$
In particular $F_v=Z^2 F/(Pu^2)$ and $w_v^2=vF_v$, since $G^2=Z^3/P$.

Write the two forms in the frame $e,h_1$ of Ordinary501.md as
$$
 \beta_u=(p\,du+C\,dr)/\eta,\qquad
 \beta_v=(q\,dv+g\,dr)/w_v .
$$
The first pencil is the one at 10 with $r$ substituted for its parameter. Its last coordinate in the five-dimensional ansatz is
$$
 (2r^3-24r^2+89r-70)/((r-1)(r-2)^3(r-5)(r-10)^2).
$$
For the second pencil take the twist $H_v=1$. Put $E=(r-10)^2(r-1)$ and $L_1=(r-10)^3(r-1)^2$. The signed second form is given by
$$
\begin{aligned}
54E q_e={}&(r-2)(r^4-35r^3+387r^2-3022r+4856)\\
           &+(4r^3+47r^2-463r+736)v+3(r-4)v^2,\\
E q_h={}&(r-2)(2r^2+41r+38)+(2r+1)v,\\
27L_1 g_e={}&-v(v-27)\big((r^2-4r+12)(2r^2+59r-142)
                     +(2r^2-13r+38)v\big),\\
(r-10)^3 g_h={}&-4v(v+r^2+34r-8).
\end{aligned}
$$

Both computations start with the elliptic equation and the pencil data. The successive orthogonality constraints select pivots $1,2,0,3$ on each side. Integrating the logarithmic derivative of the remaining coordinate gives the normalization above, with leading coefficient 2 on each side. The script checks closedness by clearing denominators and compares the second form with the four expressions displayed here. In particular on a transverse curve at fixed $v$ it checks
$$
 g_h\,\frac{dr}{w_v}=8\frac{dr}{w_v}
       +d\!\left(\frac{2w_v}{v(r-10)^2}\right).
$$
For the point with $a_v^*e=+12iv\,dr/w_v$ this sign corresponds to $-27/(4\pi)$ in the base-first Betti comparison using $Q(e,h_1)=2\pi i v/9$. The geometric comparison is a separate step.

## Wedge and ambient normalization

The descending $du\wedge dr$ coefficient is
$$
 W=\frac{Z' p\otimes q+u\,p\otimes g+(Z/u)C\otimes q}{GF}.
$$
Direct multiplication by $u^2$ clears all negative powers in the numerator and leaves a polynomial divisible by $F$ with quotient of degree at most two. The resulting relative ordinary class $R$ has support $2,3,5,7$ in the eight-coordinate residue basis, indexed from zero. The complete coefficient connection is
$$
 \mathcal D_r=\partial_r+J_0Z'/Z+J_1Z'/(Z-729)
$$
with $J_0,J_1$ as derived in Ordinary501.md.

Let $\mathcal B_j(z)$ be the reduced ambient vector with $s(c-s)^{j+1}$ removed before changing the base variable. The Gauss–Manin derivative is taken **at fixed $s,u$** using $\partial_c Z=3Z/(c-s)$, prior to specializing $c$. Write $H_j$ for the restriction in the normalization common to all three derivatives, with the constant isogeny and orientation factor omitted. After passing to $du\wedge dr$, define rational vectors $H_j^*$ by
$$
 H_j=\frac{i\mathcal B_j(z)}{i(r-2)[i(10-r)]^{j+1}}
     =i^{-j-1}H_j^*,\qquad
 H_j^*=\frac{\mathcal B_j(z)}{(r-2)(10-r)^{j+1}} .
$$
Thus the factor from $ds$ is common, while that from each derivative changes the direction.

## Ordinary exactness and witnesses

Using the pole argument of Ordinary501.md gives
$$
 D_0=(r-10)^4(r-5)(r-2)^2(r-1)^2,\qquad
 L=(r-10)(r-5)(r-2)(Z-729).
$$
The polynomial $L$ is squarefree. The only positive integral finite residue eigenvalues are $1,2$ at $2,10$, both covered. The targets grow at most as $r^2$, and the eigenvalues of $-6(J_0+J_1)$ are $0,-6$. A primitive therefore grows at most cubically. This allows $Y=N/D_0$ with $\deg N\le12$ in every coordinate. The script computes these bounds directly. Clearing by $LD_0$ gives eight blocks of coefficients in degrees 0 through 20.

| Columns | Matrix dimensions | Prime | Rank | Nonzero maximal minor |
|---|---:|---:|---:|---:|
| Primitive and $R$ | $168\times105$ | 101 | 105 | 74 |
| Primitive and $H_0^*,H_1^*,H_2^*$ | $168\times107$ | 101 | 107 | 78 |
| Same columns | $168\times107$ | 31 | 107 | 15 |
| Enlarged primitive and the same three restrictions | $248\times179$ | 101 | 179 | 14 |

The enlarged test permits denominator $D_0(Z-729)(r-3)$ and growth through degree five. The prime-31 minor takes the first $16,10,21,20,15,15,5,5$ rows in the successive blocks, putting all primitive columns first in coordinate order and increasing numerator degree within each coordinate. Three computed functionals annihilate the 104 primitive columns, give the identity on $H_0^*,H_1^*,H_2^*$ and take values $6,3,12$ on $R$ modulo 31. Each is checked by multiplication against the original coefficient matrix. The rank lower bounds are over characteristic zero because every modular denominator is a unit and the minors are nonzero.

Solving over $\mathbb Q$ in all eight coordinates and differentiating the resulting primitive gives
$$
\begin{aligned}
 R-\mathcal D_rY
  &=-\frac{4}{6561}\big(H_0^*+78H_1^*+\tfrac{965}{2}H_2^*\big)\\
  &=-\frac{4i}{6561}\big(H_0+78iH_1-\tfrac{965}{2}H_2\big).
\end{aligned}
$$
The output includes every nonzero primitive entry as a rational function. This equality supplies the upper rank bound for the matrix with all four targets. No numerical period input or point-count assumption is used.

## Reproduction

Run **python3 -B SecondOrd.py** in the directory containing **Ordinary501.py** with assertions enabled. Both use only SymPy and the Python standard library. In printed polynomials the shared code uses the symbol $s$ for **$r$**. The rational vectors in the output are $H_j^*$ until the explicit conversion to actual $c$-derivatives.
