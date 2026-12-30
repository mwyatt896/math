# Two explicit surfaces on Dwork sextic fourfolds

> **Work in progress** · [Research overview](../README.md) · [Verification scope](../CHECKS.md)

**Working research note · H501–H510 · 18 December 2026**

**Status.** Candidate mathematical proofs with internal checks. The most direct argument uses a compact residue at twelve points for one fourfold and sixteen for the other. The longer calculation returns the full primitive classes and two periods. The attached programs check finite algebraic statements. The geometric arguments require mathematical review. No priority claim is made.

## 1. The result and the shortest argument

Write $P_x=\prod_{j=0}^5 x_j$, $F_c=\sum_j x_j^6-cP_x$, $X_c=V(F_c)\subset\mathbb P^5$, $\Theta=\iota_{\mathrm{Euler}}(dx_0\wedge\cdots\wedge dx_5)$. Use $e_j=\nabla_c^j\operatorname{Res}(\Theta/F_c)$ with the normal differential first. In particular $e_2=2\operatorname{Res}(P_x^2\Theta/F_c^3)$. Both fibers are smooth since $c^6\ne6^6$. For the full inverse image cycles defined below, put $\Pi\Sigma=[\Sigma]-(\deg\Sigma/6)h^2$, with $h$ the hyperplane class.

| Parameter | Absolute compact pairing with $e_2/(2\pi i)^2$ | Candidate $(2\pi i)^2\Pi\Sigma$ | Primitive square |
|---|---:|---|---:|
| $10$ | $27/14$ | $-576(e_0+84e_1+532e_2)$ | $590976$ |
| $8i$ | $27/10$ | $-288i(e_0+78i e_1-\tfrac{965}{2}e_2)$ | $375192$ |

Here is why **the second column alone suffices for the special-fiber Hodge conclusion**.

1. The cycles are algebraic and invariant under the product-one diagonal sixth roots modulo scalars, a group $G$ of order $1296$. The class $e_2$ is primitive by differentiation, so a nonzero pairing detects a nonzero primitive component.
2. The $G$-invariant primitive complex $(2,2)$ space has dimension one. In the Fermat Jacobian ring the exponents are between zero and four. Invariance makes all six equal, and degree twelve forces exponent two. The dimensions persist on the connected smooth parameter locus by equivariant variation of Hodge structure. A nonzero invariant rational primitive cycle therefore spans the entire rational Hodge space in this summand.
3. [Chatzistamatiou, Theorem 2.3](https://arxiv.org/pdf/0804.2472#page=8) applies over $\mathbb C$ with $n=5,\lambda=-c$. The complementary motive to averaging is effective up to one Lefschetz twist. Rational degree-four Hodge classes on this complement are therefore images by algebraic correspondences of rational degree-two Hodge classes, algebraic by Lefschetz $(1,1)$. The ambient middle class and other even degrees are accounted for by hyperplane powers.

This proves the claimed implication for these two fibers, including their isomorphic sixth-root rotations. It uses no prediction about series, rationality of a period vector, or arithmetic factorization. The open argument in §4 is a separate check and is needed here for the displayed directions.

## 2. Both surfaces

On the torus let $w_j=x_j^6/P_x$. Its image satisfies $\prod w_j=1$ and $\sum w_j=c$. The torus isogeny has kernel $G$, so every point has $6^4$ lifts. Split into ordered triples of sums $s,b=c-s$. Divide each triple by its sum and write its entries as $p,q,1-p-q$ with product $1/U$. The normalized triple is birational to
$$
 y^2=4\ell^3+(\ell+1/U)^2,\quad
 p=-1/(U\ell),\quad q=(1-p+Upy)/2.
$$
The two values of $U$ are $u$ and $v=Z/u$ for $Z=(sb)^3$. In the following table $r$ is the common parameter of the first pencil.

| $c$ | $s$ | $b$ | $Z$ |
|---|---|---|---|
| $10$ | $r$ | $10-r$ | $[r(10-r)]^3$ |
| $8i$ | $i(r-2)$ | $i(10-r)$ | $[(2-r)(10-r)]^3$ |

Set
$$
 T=-2(r-2)^2(r^2+16r-44),\quad P=(r-10)^3(r-2)^5,\quad
 C=u^2-Tu+P,\quad \eta^2=uC.
$$
Use the same $\eta$ in both points. The first point and the parameter-10 partner are given explicitly in Appendix A. For the new partner define
$$
 C_v=v^2+2(r^2+16r-44)v+(r-10)^3(r-2),\qquad
 w=(r-10)^3(r-2)^2\eta/u^2.
$$
Then $w^2=v C_v$. Put $W(z)=(3-z)(1+z)^3$ and
$$
\begin{aligned}
 K&=z^3+2z^2-(r+1)z-12,\qquad H=\operatorname{Res}_z(W-v,K),\\
 a&=(r-1)((r-10)^2-3v),\qquad
 d=(-v^2+3v(r^2-5r+22)+(r-10)^3)/2 .
\end{aligned}
$$
Use $D,L_0,J$ from Appendix A's first block evaluated at $(U,a,b)=(v,a,d)$, and write $L=L_0$. The identity $(1-z^2)a(W)-2d(W)=(z^2-4z+5-r)K^2$ guides the construction. The three identities actually needed are
$$
 D=C_vH^2,\qquad -4L^3+v(D-L)^2D=-4J^2,\qquad L_r D-L D_r=24HJ.
$$
They give
$$
 \ell=-L/(vD),\qquad y=2iJw/(v^2 C_v^2H^3),\qquad
 (\partial_r\ell)/y=12iv/w.
$$
An independent formula uses the Hessian of $C_v$ in $r$ followed by a degree-three isogeny. SecondGraph.md gives that formula. Identify501.py proves equality of the abscissas in $\mathbb Q(r,v)$, each of degree twelve in $r$. The identical nonzero derivative fixes the ordinate too.

For each parameter take both normalized triples, multiply by their sums, take the full torus inverse image of the joint image, and then the projective closures of its components, each once. This defines $\Sigma$. Generically the sums and products recover $r,u$ and a completed ordinate recovers $\eta$. Thus the generic image multiplicity is one. Negating $\eta$ negates both elliptic points. The construction uses actual points on a common cover. Independent choices of signs could change the primitive class.

There is an elementary field-of-definition check. With generator $i\eta$ both normalized triples are rational over the model with square $-uC$. The ratios $s/c,b/c$ are rational functions over $\mathbb Q$ in both cases. Thus the image in coordinates $w_j/c$ has a rational model. At $8i$ further set $x_0=iX_0$, $x_j=X_j$ otherwise. The fourfold becomes $-X_0^6+\sum_{j>0} X_j^6=-8\prod X_j$. The map to $w_j/c$ is rational over $\mathbb Q$ on this twist. The full inverse cycle therefore descends on this rational model. This calculation makes no identification of a complementary Asai representation.


## 3. Direct calculation on the compact cycles

We give the argument separately from the ordinary cohomology reduction. The detailed boundary estimates and polynomials are in Compact501.md and SecondCompact.md.

Choose
$$
 A_1=s-c/2,\qquad A_2=w_3-c/6,\qquad A_3=w_4-w_5.
$$
For a vector $\alpha$ let $A(\alpha)=\sum_j\alpha_j(w_j-c/6)$ and take the lift $V(\alpha)=\sum_j\alpha_j x_j\partial_{x_j}/(6P_x A(\alpha))$ of $dF_c(V)=1$. For $A_1,A_2,A_3$ the respective last three entries of $\alpha$ are $(-1,-1,-1),(1,0,0),(0,1,-1)$, the rest zero. The degree-two Čech representative for $e_2$ on a surface is, up to a common comparison sign, $P_x^2\Theta(V_1,V_2,V_3,-,-)$. See [Villaflor Loyola, equation (5)](https://arxiv.org/pdf/1812.03964) and the descent in Period501.md §2. The factor two in $e_2$ removes the factorial. Replacing local lifts preserves the class by the mixed-cover cocycle identity, since their differences are tangent. The determinant on this triple is
$$
 -\frac{2}{6^5}\frac{d\log(w_0/w_2)\wedge d\log(w_1/w_2)}{A_1A_2A_3}.
$$

**Where the integral localizes.** Denote the first normalized coordinate of the last triple by $p_v$. The equations $A_1=A_2=0$ prescribe $r=5$ or $6$ respectively and $p_v=1/3$. At ten this gives the sextic numerator of $C_{\rm partner}+3td$ in $u$ from Appendix A. At $8i$ it gives the octic $(3D-L)/2$ in $v$ with $uv=-4096$. Both are squarefree, prime to the denominators and branch factors, with $A_3\ne0$ on both sheets. The numerator and denominator of $p_v$ in that coordinate have no common projective zero at the chosen parameter and their difference with ratio $1/3$ has full degree. All these checks are exact polynomial gcds in the two compact scripts. Thus no escaping sequence can have $A_1,A_2\to0$. Indeed pass to a limit in the projective parameter line for $u$ or $v$. It must be one of the stated roots. Both triples are regular there, and the inverse torus map is finite. The two equations are local coordinates there since their Jacobian in $r,u$ is $s' b\,\partial_u p_v\ne0$.

**Boundary.** Work on a resolution preserving these neighborhoods and making the boundary and the first two rational functions normal crossing in their divisors. Choose radial cutoffs $\chi_j$ equal to zero near $A_j=0$ and one outside a small disk. Use weights $\chi_1,(1-\chi_1)\chi_2,(1-\chi_1)(1-\chi_2)$, then cut all three off near $\mu=|P_x|/\|x\|^6=0$ and fill the remainder with a fixed projective partition on the six opens $x_j\partial_j F_c\ne0$. These cover by smoothness on the torus and by a surviving coordinate on its boundary. The third affine weight stays away from the boundary. Every mixed triple involving an auxiliary lift has a factor $O(\mu)$ multiplying holomorphic logarithmic wedges, because $1/A(e_j)=6P_x/(x_j\partial_j F_c)$ on normalized supports. Derivatives of the cutoffs have bounded coefficients in the antiholomorphic logarithmic frame, uniformly in the cutoff scale. The density near a boundary coordinate of multiplicity $m$ is bounded by a constant times $|z|^{m-2}$, and at horizontal divisors by $|z|^{-1}$, with products at crossings. These are integrable, so dominated convergence kills all auxiliary terms. This is the step that permits the affine computation on the compact surface.

**Trace.** The radial integral on each bidisk selects its double residue with common sign. The ordered sum has weight $2(1-\chi_1)\bar\partial\chi_1\wedge\bar\partial\chi_2$, giving unit radial mass. For the first point use $X_u=u^2\ell_u$, $B_u=u^3y_u$. On the graph,
$$
 d\log(w_0/w_2)\wedge d\log(w_1/w_2)
 =\frac{\partial_r X_u}{B_u}\,dr\wedge du
 =\frac{-48i(r-2)}{\eta}\,dr\wedge du .
$$
The rational value $Q=(-48i(r-2)/\eta)/(A_3s'b\,\partial_u p_v)$ is unchanged on switching sheets. In the finite algebra cut out by the corresponding polynomial $f$, the trace of $Q$ is the top coefficient of $(Qf')\bmod f$ divided by the leading coefficient of $f$, in degree $\deg f-1$ for the numerator. Multiplication matrices give the same traces.

| $c$ | Simple roots | Points before torus lift | Trace of $Q$ | Magnitude including both sheets and lifts |
|---|---:|---:|---|---|
| $10$ | 6 | 12 | $-81/28$ | $(2/3)(81/28)=27/14$ |
| $8i$ | 8 | 16 | $-81i/20$ | $(2/3)(81/20)=27/10$ |

The multiplier is $6^4\cdot 2\cdot 2/6^5$. The method checks nonvanishing and the absolute scale. We use the signed conventions of the next argument for the full classes.

## 4. A second route to the direction and scale

This section identifies the proof obligations in the accompanying files. It is independent of the compact trace values. Over a suitable nonempty open of $r$, remove only $0,27,Z/27,\infty$ in the $u$-line. Retain the two simple moving branch points. Both elliptic families are smooth there. Their sections extend over the smooth finite double cover by resolving the graph and contracting exceptional rational trees, which map constantly into the smooth elliptic fibers. The sign projector on permutations of each triple retains precisely its first fiber cohomology. The three missing points supply a permutation representation with no sign. Thus on the product the double-sign degree-four group is the degree-two base group with coefficients in $V_u\otimes V_v$, the two first elliptic cohomology systems.

Write $e=d\ell/y$, $h_1=(1-x)\nabla_x e$, $x=27/U$. The two columns $\beta_U=(p\,dU+C_1\,dr)/w_U$ are specified in the companion calculations. Use $w_u=\eta$, $w_v=\gamma\eta/u^2$, where $\gamma=r^5(r-10)^3/(r-2)^2$ at ten and $(r-10)^3(r-2)^2$ at $8i$. The signed section class $\kappa_U$ denotes the mixed part of the ordinary Betti class of the divisor of the point minus the origin.

**Transverse comparison.** Hold $U$ fixed. In this frame $Q(e,h_1)=\int e\wedge h_1=2\pi i U/9$ by reducing $h_1$ and pairing its second-kind term at infinity. The following entries multiply $dr/w_U$. The middle column is the second component modulo exact forms. The point pullback is for the actual completed ordinate shown in the formulas.

| Side | Second component of $\beta$ | Point pullback of $e$ | $\kappa/\beta$ |
|---|---|---|---|
| First, both fibers | $32(r-2)$ | $-48iU(r-2)$ | $27/(4\pi)$ |
| Second, $10$ | $8r^2(r-5)/(r-2)^2$ | $-12iU r^2(r-5)/(r-2)^2$ | $27/(4\pi)$ |
| Second, $8i$ | $8$ | $12iU$ | $-27/(4\pi)$ |

For example the last primitive correction is $d(2w_v/[v(r-10)^2])$. All three are checked in Transverse501 and SecondTrans. To see why one measurement suffices, the restrictions of the difference of the two closed classes are horizontal over a smooth punctured $U$-line. Pairing with $e$ vanishes there by the graph identity. Differentiation gives vanishing for $\nabla_U e$ as well. The two are a frame, so the difference vanishes on the transverse fibers. Their connectedness makes the degree-one Leray kernel deck-even, while the difference is odd. Restriction across the finite further deletions used for this argument is injective in degree one by perturbing loops. This proves actual equality before multiplication. Parabolic501 gives a separate check up to constants.

**Product and return.** Base forms come first. Swapping the first elliptic factor past the second base form gives a minus. With the two multipliers $\lambda_u,\lambda_v$ above, the projected graph over the base is $-2\lambda_u\lambda_v [W]$, where the pullback of $W$ is $\beta_u\wedge\beta_v$ in coefficient notation. The factor two comes from proper trace of the double cover, valid also at the simple branch. The graph is generically one-to-one on its image. With normal-first residue, the restriction of $e_j$ under inverse pullback by the torus isogeny and sign projection is $-H_j/1296$. Here $H_0$ has coefficient $e\otimes e\,du\wedge ds/[us(c-s)]$. Take derivatives **at fixed $s,u$ before specialization**. At $8i$ the factor $ds=i\,dr$ matters, as does the changing power of $c-s$.

Ordinary501.md and SecondOrd.md derive the full eight-residue calculation and bound all rational primitives, including potential extra poles. With $R$ the reduction of $W$, they give the following results. Each displayed equality for a class is checked by solving for a rational primitive and differentiating it in characteristic zero. Independence uses nonzero minors modulo 31 with denominators invertible there.

| $c$ | Primitive columns | Columns after adjoining $H_0,H_1,H_2$ | Minor mod 31, rational basis | $[R]$ |
|---|---:|---:|---:|---|
| $10$ | 136 | 139 | 22 | $\frac8{6561}[H_0+84H_1+532H_2]$ |
| $8i$ | 104 | 107 | 15 | $-\frac{4i}{6561}[H_0+78iH_1-\tfrac{965}{2}H_2]$ |

The three restrictions are independent, so the map is injective on invariant primitive $F^2$, of dimension three by the Fermat count. The primitive class of each surface belongs to that space, and the ambient class restricts to zero on the coordinate torus. Multiplying the factors returns exactly the classes in §1. The compact pairing is a further check since $(2\pi i)^{-4}\int e_2^2=6/(c^6-6^6)$ and the terms of total derivative order below four pair to zero. The signs predict $-27/14$ and $-27i/10$ respectively. The separately localized residues test their magnitudes.


## 5. Returning to the original period

The exterior cycle is the small-root graph above $|x_1|=\cdots=|x_4|=1$ in $x_5=1$, oriented by the four increasing arguments. For $|c|>6$ Rouché gives the graph uniquely. Geometric expansion in the $x_0$ circle gives
$$
 \int_\Gamma e_0=(2\pi i)^4\sum_{n\ge0}\frac{(6n)!}{(n!)^6 c^{6n+1}} .
$$
The open $x_1\cdots x_5\ne0$ contains this cycle even when $x_0=0$. Here $G$ acts freely and preserves its orientation. The full inverse image cycle descends with integer coefficients. Also $h$ is trivial on this open. Thus the signed intersection $n_*=\Gamma\cdot\Sigma$ is divisible by $1296$, by transfer. No transversality of these particular representatives is required.

Put $S_c=\sum_{n\ge0}(6n)! W_c(n)/((n!)^6 c^{6n})$. Termwise differentiation using the directions above gives the following.

| $c$ | $W_c(n)$ | $R_c$ | $n_*$ | Allowed lattice for $R_c$ |
|---|---|---|---|---|
| $10$ | $532n^2+126n+9$ | $18\pi^2 S_{10}/125$ | $576R_{10}$ | $(9/4)\mathbb Z$ |
| $8i$ | $1930n^2+549n+45$ | $9\pi^2 S_{8i}/128$ | $288R_{8i}$ | $(9/2)\mathbb Z$ |

For ten the first term is nine, the next below $1/2$, and subsequent ratios below $1/5$. For $8i$ the series alternates, with first term $45$, next magnitude between six and seven and third below one. The magnitudes decrease since $W_c(n+1)<4W_c(n)$ for $n\ge1$ and the factorial ratio is below $6^6$. These bounds and $3<\pi<10/3$ give
$$
 45/4<R_{10}<63/4,\qquad 45/2<R_{8i}<63/2 .
$$
The only allowed values are $27/2$ and $27$, respectively. Both give $n_*=7776$ and quotient intersection six. Hence
$$
 S_{10}=\frac{375}{4\pi^2},\qquad S_{8i}=\frac{384}{\pi^2}.
$$
The two arguments are $(6/c)^6=(3/5)^6,-(3/4)^6$, entries 12 and 11 of [Dembélé, Panchishkin, Voight and Zudilin, Table 2.10](https://arxiv.org/pdf/1906.07384#page=5). The scalar targets predate this construction. See also [Almkvist and Guillera, equation (1)](https://arxiv.org/pdf/1009.5202#page=2). The equality of the two quotient integers is a consequence in these examples. No universal law for that number follows.

## 6. The limit of this transfer

The result at $8i$ came from changing the search variable. Keep the first branch values $f=(X-1)^2(1+X)^3(3-X)^3,\ g=f(-X)$ with $r=1+X^2$. Ask which nonconstant rational substitutions $r=r(s)$ can permit a nontorsion anti-section for the partner with branch values $Z/f,Z/g$.

The argument in Transfer501.md uses a necessary five-column period determinant. At every pole of $r$ the values $f,g$ both approach $-r^4$ in leading order. The normalized pair $27f/Z,27g/Z$ cannot have coalescing poles. This excludes all finite poles of $r$ and degrees at least two at infinity. Thus $r$ is affine. At $X=0,3$ two local expansions leave three one-parameter families for $Z$. Evaluating the determinant over the rational function field of the remaining parameter, retaining exceptional denominators, removes two families and reduces
$$
 Z=[(10-r)(1+d(r-1))]^3
 \quad\text{to}\quad d^2-1=0.
$$
The positive sign gives ten and the negative sign gives $8i$. Explicit points prove existence on both. This classification is logically separate from both positive constructions.

## 7. What survives when the first pencil changes

The compact pairing also explains why continuous transport cannot supply the missing transfer. Pair the flat transport of the primitive class with $e_1$. The result vanishes at the chosen parameter and its derivative there is the nonzero pairing with $e_2$. Hence this class has an isolated reduced Hodge locus on the pencil.

One can ask the stricter question of whether the *auxiliary maps* can move, even at fixed $c$. Deformation501.md gives the following two calculations.

* The fixed-$U$ maps on the common first curve and the parameter-ten partner have degrees 48 and 21. On the genus-three first curve the rank-one projector $\phi^*\phi_*/48$ sends the numerator $A+Br+Dr^2$ of a holomorphic differential to $(B+6D)(r-2)$. This calculation recovers the same elliptic direction as the transverse comparison.
* Allow $T=(r-a)^2(kr^2+lr+m)$ and $P=p(r-C)^3(r-a)^5$. At ten let all six parameters move with $c=C$. At $8i$ fix $a=2$ and put $c=i(C-2)$. For simultaneous first-order deformations of the two maps of smooth completed transverse curves to the respective fixed elliptic targets, the necessary linear systems have ranks six and five respectively. Thus all the listed coefficient velocities vanish. This controls these specified morphisms and these multiplicities only.

**Next application.** The first rational substitution test rules out entry 13, $z=-1/80^3$, for this first pencil. For a genuinely different search, allow the branch multiplicities to split. Test the transverse Jacobians for an elliptic factor by requiring the pullback of the elliptic differential and its derivative to satisfy its second-order Picard–Fuchs equation modulo exact forms. On $w^2=F$ the elementary reduction $d(h/w)=(2Fh'-F'h)dr/(2Fw)$ used in the infinitesimal test supplies the first elimination. Require an actual algebraic map and a common radical before testing a new compact pairing. A complex differential subspace alone does not give that map.

## Appendix A. Previously constructed points

The following formula blocks are retained from the parameter-10 draft. Use the symbol $s$ **inside the first block** for $r$ in both constructions. The second block is only for $c=10$. The completed ordinate is $2Y+UX+U^2=U^3y$. In the accompanying archive the original verification files are also in the H491–H500 packet.

All formulas in the first block use $U=u$, $t=6-2s$, $W(z)=(3-z)(1+z)^3$, $C=U^2-TU+P$, and $\eta^2=UC$. The second block resets the variable $t$ to $1/v$. Each block uses its own auxiliary letters.


### First section

The auxiliary polynomials are

    p=z²−tz+t²/4+2t−8,
    K=z⁶+(t/2)z⁵+(−t²/2+2t−8)z⁴−(t³/4+12)z³
        +(t⁴/16+3t²−18t+12)z²+(t⁵/32+t⁴/4+t³/2−18t+24)z+3t(t−2)²,
    H=Res_z(W(z)−U,K).

Define the two cubics A₀,B₀ in U by

    A₀=U³−3U²(t−2)²(5t²−4t+12)/16
        +3U(t−2)⁵(5t³+66t²+268t−72)/256−(t−2)⁸(t+14)²(t²+12t+44)/4096,
    B₀=−U³(3t²−12t+10)/4+U²(t−2)³(5t³+18t²+45t−250)/32
        −3U(t−2)⁶(t⁴+24t³+206t²+712t+1640)/1024−(t−2)⁹(t+14)³/8192.

The exact contact identity is (1−z²)A₀(W)−2B₀(W)=pK². For discovery, setting the right side equal to a linear combination of the eight basis polynomials W^j,(1−z²)W^j for 0≤j≤3 allows elimination by the even powers of z. The seven odd coefficients are quadratic equations for the six unknowns below the leading monomial of K. Their solution over Q(t) gives the displayed K. Direct substitution suffices for the result.

Write a=A₀, b=B₀. Set

    D=(Ua²+4b²)²+16Ua³(b−a)+64ab³,    L₀=(Ua²+4b²)²+32Ua³b,
    J=a⁶U³−32a⁶U²−16a⁵bU²−20a⁴b²U²−320a³b³U−80a²b⁴U+64b⁶.

Taking the resultant against W−U gives D=CH² **with scalar one**. The script verifies this polynomial identity directly as well. Since H is monic of degree six and J has leading U-term U²¹, neither vanishes identically. The point on Y²+UX_e Y+U²Y=X_e³ is

    X_e=−U L₀/D,       2Y+UX_e+U²=2i U J η/(C²H³).

Indeed −4L₀³+U(D−L₀)²D=−4J², so the square of the displayed completed ordinate is −4U³J²/D³.

### Second section

Use t = 1/v = u/Z. Define

    F=(s−2)⁵−2ts³(s²+16s−44)(s−2)²+t²s⁶(s−10)³.

Then η²=−s³(s−10)⁶t F, and (v²η)²=ZP v(v²−T_v v+P_v). These record the actual twist, including the sign over the rationals. In particular all formulas below use the same η as the first point.

**Partner polynomial**

Put

    W = 3(s−2)³ + 2s³(5s²−24s+60)t + 3s⁶(s−10)t²,
    d = 16ts⁵ W²,     C = Σ c_j t^j,

with the coefficients

    c₀ = (s−2)⁹,
    c₁ = −6s³(s−2)⁷(s+10),
    c₂ = 3s⁶(s−2)⁵(5s²+68s+420),
    c₃ = −4s⁹(s−2)³(5s³+54s²+876s+2600),
    c₄ = s¹²(15s⁵−6s⁴−424s³+27600s²−44880s−50400),
    c₅ = −6s¹⁵(s⁴−12s³+304s²−2640s+16432),
    c₆ = s¹⁸(s−10)³.

Differentiate at fixed t, and set

    J = (C_s d−C d_s)/(96ts⁴(s−5)W).

The division is exact in Z[s,t]. Its quotient has bidegree (27,8). The polynomial identity checked by Partner491.py is

    4C³ + d(C+td)² = 4F J².

Thus with ℓ=C/d one may take

    X_v = v² ℓ,
    B_v = 2Y_v+vX_v+v² = i v³ η J / [32t²s⁹(s−10)³ W³].

Indeed B_v²/v⁶=4FJ²/d³=4ℓ³+(ℓ+t)² after using the equation for η. This is precisely the completed square of the required elliptic equation. The point is a rational expression on a nonempty Zariski open since every denominator displayed for the point is a nonzero function. In particular the definition of J introduces no extra pole at s=5. Switching η to −η negates the point. Both points are defined over Q(i) with coefficient conjugation acting simultaneously by negation. Replacing η by iη as generator of the quadratic field makes the completed ordinates rational over that model. Their joint graph consequently has a model over Q.
