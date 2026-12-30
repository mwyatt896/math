# Independent ordinary cohomology calculation at $c=10$

> **Work in progress** · [Research overview](../../README.md) · [Verification scope](../../CHECKS.md)

**Finding.** In all eight ordinary residue coordinates the two closed forms give a nonzero product and
$$
 R-\mathcal D_sY=\frac8{6561}(H_0+84H_1+532H_2).
$$
The three ambient restrictions are independent. A single solve over $\mathbb Q$ recovers the displayed coefficients and the rational primitive. A second test gives a nonzero minor and three explicit functionals over $\mathbb F_{31}$. The computation uses the equations and five-coordinate ansatz in §§4–6 of the earlier draft. It reads no earlier scripts, stored forms, matrices or ranks. The constants 2 and 11 fix the leading coefficients of the two last coordinates at infinity, for comparison with the draft.

The statement concerns ordinary cohomology of the open base with coefficients. Associating these forms to the two specific divisors, compatibility of the graph pushforward with the sign projection, and passage back to the compact primitive class are separate geometric obligations. In particular, the existence of horizontal forms alone cannot identify a cycle.

## 1. The elliptic connection from the equation

Put $x=27/U,\ B=4\ell^3+(\ell+x/27)^2,\ y^2=B,\ e=d\ell/y$. Derivatives at fixed $\ell$ compute derivatives of periods by lifting curves whose projections avoid the moving branch points. The resulting differentials are of the second kind. Direct differentiation gives
$$
 x(1-x)e_{xx}+(1-2x)e_x-\tfrac29 e=d_\ell(Q/y^3),
$$
$$
 Q=-x(2x-9)\ell/6561+(4x+9)\ell^2/243
       +16\ell^3/27+16\ell^4/9 .
$$
In the denominator $y^3$, the coefficient columns in degrees 0 through 3 of $e,e_x,d_\ell(1/y),d_\ell(\ell/y)$ have determinant $4x^2/6561$. If a linear combination of the first two were exact, an odd primitive could have only simple poles over the three finite roots of $B$. Multiplying it by $y$ gives a polynomial in $\ell$ of degree at most one by the bound at infinity. The determinant excludes this. Thus in the frame $e,h_1=(1-x)\nabla_xe$ the connection is
$$
 K(U)=(M-N)/U+N/(U-27),\qquad
 M=\begin{pmatrix}0&-2/9\\0&1\end{pmatrix},\quad
 N=\begin{pmatrix}0&0\\-1&0\end{pmatrix}.
$$

## 2. Recovering the representatives

Write $F_U=U^2-tU+d,\ w^2=HUF_U$. Use
$$
\begin{aligned}
 Z&=s^3(10-s)^3,\quad T=-2(s-2)^2(s^2+16s-44),
 \quad P=(s-10)^3(s-2)^5,\\
 (t,d,H)&=(T,P,1)\quad\text{or}\quad
 (ZT/P,Z^2/P,-s(s-2)).
\end{aligned}
$$
Take $p=(p_0+p_1U+p_2U^2,p_3+p_4U)^t$. Here the superscript denotes transpose. The five classes $p\,dU/w$ belong to the parabolic kernel. At 27 the local derivative recurrence with zero constant is invertible in positive degrees since $N$ is nilpotent. At the other four punctures the twist has no invariant vectors. The two finite eigenvalues at 0 after twisting are $\pm1/6$, the two at each moving root are $-1/2$, and at infinity the exponents are half-integral. The five classes are independent. A primitive $a/w$ would have polynomial $a$ by leading terms at finite points, vanish in its numerator at 0 and the two roots, and have first component vanishing at 27. At infinity $nI+M-3I/2$ is invertible for every integer $n$, giving degree at most three, with second component of degree at most two by the triangular matrix. Thus $a=0$. The dimension is five from Euler characteristic, since only the fiber at 27 contributes an invariant line to the five-puncture calculation. Algebraic primitives suffice here by regular singular comparison on the affine punctured line.

To recompute the orthogonality row, take a local primitive $a/w$ of $(1,0)^t\,dU/w$ at infinity and expand $a=\sum_{j\le1}a_jU^j$. The first three connection coefficients in powers of $U^{-1}$ are
$$
 K_1=M-3I/2,\quad K_2=27N-tI/2,\quad
 K_3=27^2N-(t^2-2d)I/2 .
$$
The script solves
$$
 (I+K_1)a_1=(1,0)^t,\quad K_1a_0=-K_2a_1,\quad
 (K_1-I)a_{-1}=-K_2a_0-K_3a_1.
$$
The alternating frame pairing is proportional to $U$ by its trace equation. Subtracting cutoff local primitives gives the parabolic pairing by residues. Finite primitives with zero constant produce no residue. Taking the coefficient of $U^{-1}$ in $(a_h p_e-a_e p_h)/F_U$, up to common scalar, gives
$$
 L_0=(0,108,60t+1260,2,4t/3+16).
$$
Only the vanishing of the pairing is used.

For each basis column the script solves two two-by-two congruences
$$
 (\partial_U F_U)C\equiv(\partial_s F_U)p\pmod {F_U},
 \qquad C=\binom{U(U-27)(a_0+a_1U)}{U(b_0+b_1U)} .
$$
In a square-root chart this cancels the possible $ds/w$ pole. Imposing closedness of $(p\,dU+C\,ds)/w$ yields the coefficient evolution $p_s=\mathcal Lp$ via
$$
 \mathcal Lp=\frac{H_s}{2H}p+C_U-\frac{C}{2U}+K C+
     \frac{(\partial_s F_U)p-(\partial_U F_U)C}{2F_U}.
$$
The right side is polynomial in the five ansatz slots by exact division. Here $C_U$ denotes differentiation. Starting at $L_0$, apply $L\mapsto L_s+L\mathcal L$, normalizing and eliminating each pivot as it appears. The product rule ensures that these row operations preserve the successive spans of differentiated constraints. Both pencils give pivots $1,2,0,3$ and the next row vanishes after elimination. Back substitution gives a null vector $v$ with final coordinate 1. To recover its multiplier $m$, integrate $m'/m=(\mathcal Lv)_4$ by factoring the denominator, verifying integral residues, and checking the logarithmic derivative exactly. The answers are
$$
 \frac{2s^3-24s^2+89s-70}{(s-10)^2(s-5)(s-2)^3(s-1)},
 \qquad
 \frac{(s-2)^3(11s^3-56s^2+216s-168)}
 {s^3(s-10)^2(s-1)(s^2-3s+18)} .
$$
Finally the cross-multiplied two-variable closedness identity is checked on both full forms. This produces the same normalized representatives without importing their coefficients.

## 3. Wedge and a simultaneous relative calculation

Use $F=u^2-Tu+P,\ v=Z/u,\ \eta^2=uF,\ \gamma=s^5(s-10)^3/(s-2)^2$. Write the two numerator pairs as $(p,C)$ and $(q,g)$. The identities $F_v=Z^2F/(Pu^2)$ and $\gamma^2=-s(s-2) Z^3/P$ give $w_v=\gamma\eta/u^2$ with the indicated sign convention. In order $du\wedge ds$ the wedge descends to
$$
 W=\frac{Z'p\otimes q+u\,p\otimes g+(Z/u)\,C\otimes q}{\gamma F}.
$$
The calculation uses the reversed polynomials $u^j q(Z/u)$ and $u^j g(Z/u)$ after multiplying by $u^2$. All four entries divide by $F$ exactly, leaving degree at most two. Thus the original powers are $-2,-1,0$. Regularity of the two lifted forms extends the equality over the retained branch marks.

Set $z=Z/27$. Pull back the two cubic connections under $v=27z/u$, in tensor order $u,v$. Their combined coefficient matrices are
$$
 K_u=A/u+B_0/(u-27)+C_0/(u-z),\qquad
 K_z=E/z-C_0/(u-z),
$$
where
$$
 A=(M-N)\otimes I-I\otimes M,\quad B_0=N\otimes I,\quad
 C_0=I\otimes N,\quad E=I\otimes(M-N).
$$
The spectra of $A,A+B_0+C_0$ both comprise $\pm1/3,\pm2/3$. The two other finite residues square to zero. At any finite pole of order $m+1>1$ one can uniquely remove the leading term by a primitive of order $m$ since the corresponding residue minus $mI$ is invertible. The same applies to polynomial terms using $nI+A+B_0+C_0$ for positive $n$. A constant removes the residue at zero since $A$ is invertible. The same leading terms exclude exact linear combinations of the eight remaining simple-residue columns
$$
 \rho=(I_4/(u-27),I_4/(u-z)).
$$

The script performs one coefficient solve over $\mathbb Q(z)$ with 24 unknowns per right side. The first 16 multiply the four-vector primitive basis $u,1,1/u,1/(u-z)$, the other eight give the coefficients of $\rho$. Clear $zu^2(u-27)(u-z)^2$ in
$$
 (\partial_u+K_u)Y+\rho b=\text{input}.
$$
Each component has degree at most five. The 23 inputs are the twelve Laurent columns needed for $W$, the eight columns $(\partial_z+K_z)\rho$, and the three unreduced ambient columns below. The script verifies the entire polynomial system by multiplication. It obtains the residues $R$ of $W$ supported in slots $2,3,5,7$ and the induced connection
$$
 J(z)=J_0/z+J_1/(z-27),\qquad
 J_0=\begin{pmatrix}E&B_0\\0&E+A+C_0\end{pmatrix},\qquad
 J_1=\begin{pmatrix}C_0&-B_0\\-C_0&B_0\end{pmatrix}.
$$

## 4. Ambient columns before reduction

On $x_5=1$, the change to the first five logarithmic $w$-coordinates has determinant $\det(6I-\mathbf1\mathbf1^t)=1296$. The original ambient numerator after division by the product is logarithmic volume up to sign. A triple $S(p,q,1-p-q)$ contributes, up to sign,
$$
 d\log S\wedge d\log U\wedge \frac{dp}{p(2q+p-1)},
 \qquad U=\frac1{pq(1-p-q)}.
$$
The script checks both the volume identity and the elliptic equation and differential under $\ell=-1/(Up),\ y=(2q+p-1)/(Up)$. The Jacobian of $(3\log(sb)-\log u-\log v,s+b,s,\log u)$ in $(s,b,\log u,\log v)$ has absolute determinant 1. Imposing product one and taking the sum residue therefore leaves $du\wedge ds/[us(c-s)]$ with fiber coefficient $e\otimes e$, up to the same parameter-independent factor throughout.

In the varying family before graph deletions, hold $s,u$ fixed and use $\partial_c z=3z/(c-s)$. The raw coefficient columns with $s(c-s)^{j+1}$ stripped off satisfy
$$
 A_0=(1,0,0,0)^t/u,\qquad
 A_j=3z(\partial_z+K_z)A_{j-1}-jA_{j-1}\quad(j=1,2).
$$
Reduction gives $\mathcal B_j$, hence $H_j=\mathcal B_j/[s(10-s)^{j+1}]$. The entries of $\mathcal B_0$ are $(0,0,9/2,0,0,9/2,0,-9/2)^t$. The code checks that $J_1$ kills this vector and the two reductions agree with $(3zJ(z)-jI)\mathcal B_{j-1}$. Differentiating before reducing accounts for movement of the pole $u=z$. This is the relative Gauss–Manin calculation. The geometric identification presupposes the restriction and projection in the smooth open family, independent of any extension of the graph along $c$.

## 5. Exhausting rational primitives

On an affine punctured $s$-line the two-variable base is affine, with moving punctures $0,27,z,\infty$ distinct. The coefficient system comes from the two smooth elliptic families and is regular singular. If the absolute class vanishes, algebraic de Rham comparison and affineness give an algebraic one-form primitive. Its relative $du$ component, with overall sign absorbed, supplies a rational solution of
$$
 \mathcal D_sY=R,\qquad
 \mathcal D_s=\partial_s+J_0Z'/Z+J_1Z'/(Z-729).
$$
Indeed the relative derivative of its $ds$ component vanishes after reduction. Conversely, from a solution with allowed poles, lift $Y$ by the simple-residue representatives. The remaining coefficient is a relative derivative, which supplies the $ds$ component. One may delete finitely many additional $s$-values when making this argument.

The script forms the monic least common multiple of target denominators and the reduced support of the connection. Its radical is $L$ and division by the radical gives the starting denominator bound $D_0$. At a pole of order $m$ exceeding this bound, the leading coefficient of a primitive must be killed by the residue minus $mI$. This excludes extra ordinary points as well. The residue spectra are $1,2$ at $0,10$ and only $0$ over $Z=729$. The script incorporates any missing positive orders into $D_0$. At infinity the target growth is at most linear and the eigenvalues of $-6(J_0+J_1)$ are $0,-6$, so growth is at most quadratic. The resulting polynomials are
$$
\begin{aligned}
 D_0&=s^2(s-10)^4(s-5)(s-2)^3(s-1)^2(s^2-3s+18),\\
 L&=s(s-10)(s-5)(s-2)(s^2-3s+18)(729-Z).
\end{aligned}
$$
The sign of $L$ is chosen to make it monic. Write $Y=N/D_0$ with $\deg N\le16$ in each slot. After multiplying by $LD_0$, all columns are polynomial of degree at most 27.

## 6. Small-prime and exact certificates

There are eight blocks of 28 rows in increasing coefficient degree. Put the 136 primitive columns in slot order and then increasing numerator degree within each slot, followed by $H_0,H_1,H_2$. The following row selections give a determinant of **22 modulo 31**. All indices start at zero and ranges include both ends.

| Slot | Coefficient degrees |
|---:|---|
| 0 | 0–21 |
| 1 | 2–13 |
| 2 | 0–26 |
| 3 | 0–25 |
| 4 | 0–18, 20 |
| 5 | 0–18, 20 |
| 6 | 2–7, 9 |
| 7 | 2–6 |

Three functionals over this field give the identity on the three $H_j$, annihilate the primitive columns and evaluate to $19,15,2$ respectively on $R$. The program prints each functional in row order, encoding 0 to 30 by digits 0–9 and letters a–u. It checks their products directly against all original columns. A separate $137\times137$ minor on the primitive columns and $R$ has determinant 72 modulo 101. Every denominator is inverted individually. The minors give characteristic-zero lower bounds by reduction of rational coefficients. The functionals alone without control of the primitive rank would not suffice for this inference.

The full $224\times139$ solve over $\mathbb Q$, taking $R$ as the right side, gives ambient coefficients
$$
 (8/6561,\ 224/2187,\ 4256/6561).
$$
The program reconstructs every entry of $Y$, prints its four nonzero entries, and checks the differential identity in $\mathbb Q(s)^8$ independently of the cleared matrix. This proves the upper bound on the combined rank.

Two additional attempts to break the result were informative.

* Allowing $D_0(Z-729)(s-11)$ and growth up to degree four leaves all 211 columns including the three ambient vectors independent modulo 101. The maximal minor is 75.
* Substituting the discarded radical $\gamma P/Z$ multiplies $R$ by $Z/P$. Recomputing the pole bounds gives $D_0(s-2)^5$ and bounded growth for a primitive. All 164 columns, including this altered product and the three ambient restrictions, become independent modulo 101, with maximal minor 13. Thus this normalization error would destroy the relation.

Run **python3 -B Ordinary501.py** with assertions enabled. The calculation was tested using Python 3.12 and SymPy 1.14. The second parameter uses the same functions with different input polynomials in **SecondOrd.py**.
