# Direct compact period at $c=8i$

> **Work in progress** · [Research overview](../../README.md) · [Verification scope](../../CHECKS.md)

This calculation uses §§2–3 of Compact501.md, with $5/3$ replaced in every Jacobian lift by $c/6=4i/3$. It only requires the compact residue formula and the indicated rational parametrization. For the full inverse image cycle with both sheets the result is

$$
 \boxed{\left|(2\pi i)^{-2}\int_\Sigma
 2\operatorname{Res}\frac{R^2\Omega_{\rm std}}{(\sum x_j^6-8iR)^3}\right|
 =\frac{27}{10}.}
$$

## Parametrization

Write $w_j=x_j^6/R$. Their first and second triple sums are respectively $s=i(r-2)$ and $b=i(10-r)$. Let

$$
 \begin{aligned}
 C&=u^2+2(r-2)^2(r^2+16r-44)u+(r-10)^3(r-2)^5,\quad \eta^2=uC,\\
 Z&=(r-10)^3(r-2)^3,\quad v=Z/u,\quad w=(r-10)^3(r-2)^2\eta/u^2,\\
 F&=v^2+2(r^2+16r-44)v+(r-10)^3(r-2).
 \end{aligned}
$$

Then $w^2=vF$. The first point is the original first section evaluated at parameter $r$. For the partner use

$$
\begin{aligned}
 K &=z^3+2z^2-(r+1)z-12,\qquad H=\operatorname{Res}_z((3-z)(1+z)^3-v,K),\\
 a &=(r-1)((r-10)^2-3v),\qquad d=(-v^2+3v(r^2-5r+22)+(r-10)^3)/2 .
\end{aligned}
$$

Use $D,L,J$ from the first-section formulas with inputs $(U,a,b)=(v,a,d)$, where $L$ denotes $L_0$. Then

$$
 D=FH^2,\quad X_v=-vL/D,\quad B_v=\frac{2ivJw}{F^2 H^3},
 \qquad p_v=D/L,\qquad q_v-r_v=p_v B_v/v^2.
$$

SecondCompact.py verifies the partner identities $w^2=vF$, $D=FH^2$ and $-4L^3+v(D-L)^2D=-4J^2$ before specialization. These give the completed-square equation $B_v^2=4X_v^3+(vX_v+v^2)^2$.

## Finite fiber and boundary control

Take
$$
 A_1=s-4i=i(r-6),\quad A_2=w_3-4i/3=b p_v-4i/3,\quad
 A_3=w_4-w_5=\frac{2i b p_v J w}{vF^2 H^3}.
$$

On $r=6$, $b=4i$, $v=-4096/u$ and $w=-1024\eta/u^2$. The equations $A_1=A_2=0$ give $p_v=1/3$ and the octic

$$
\begin{aligned}
 f(v)=(3D-L)/2={}&v^8+294v^7-20003v^6+2058392v^5-64519680v^4\\
 &+484855808v^3-456982528v^2-111673344v-234881024 .
\end{aligned}
$$

The script checks at $r=6$ that $D,L$ are coprime of degree eight and $f$ is squarefree. Its roots avoid $v=0,27$, $u=0,27$, all zeros of $F,D,L,H,J$ and all zeros of $C,D_u,L_u,H_u,J_u$ after $u=-4096/v$. Here subscripts $u$ distinguish the first-section polynomials. Hence there are sixteen points on the graph, with two sheets separated by $A_3$ at each root. The inverse coordinate functions $r,u,\eta$ are regular there, recovering $\eta$ from $A_3$. The Jacobian in $(r,u)$ coordinates is $i b\,\partial_u p_v\ne0$.

No boundary point escapes this enumeration. Along any sequence from the parametrized open with $(A_1,A_2)\to(0,0)$ one has $r\to6$. Take a subsequence with $v$ convergent in $\mathbb P^1$. Before specialization, $D,L$ have degree at most eight in $v$ with polynomial coefficients in $r$. Their degree-eight homogenizations have no common zero at $r=6$. Thus the limit is a root of $f$ and is finite and nonzero. All parameters and points then have regular limits after selecting the sheet. The torus covering is finite and thus proper, and density gives the same compactness conclusion for the whole surface as in Compact501.md §1.

The logarithmic Jacobian lifts have the same three coefficient vectors, since $A_1=-\sum_{j=3}^5(w_j-c/6)$. The auxiliary opens $x_j\partial_{x_j}(\sum x_k^6-cR)\ne0$ still cover, since $(c/6)^6\ne 1$. The cutoff proof in Compact501.md §3 applies verbatim. In particular all terms with auxiliary indices vanish in the limit by the same integrable bound. For the ordered Euler determinant the torus cocycle is

$$
 -\frac{2}{6^5}\frac{d\log(w_0/w_2)\wedge d\log(w_1/w_2)}{A_1 A_2 A_3}.
$$

## Trace

At fixed $u$, the first section now differentiates in $r$. The script verifies at $r=6$ that $(\partial_r L_u)D_u-L_u(\partial_r D_u)=-384J_u H_u$. As in Compact501.md §4 this yields

$$
 d\log(w_0/w_2)\wedge d\log(w_1/w_2)
 =\frac{-192i}{\eta}\,dr\wedge du
$$

at the sixteen points. Dividing by the third function and the Jacobian gives

$$
 Q(v)=\frac{-192i/\eta}{A_3\, i b\,\partial_u p_v}
     =\left.\frac{-24i F^2 H^3}{C\,p_v J\,\partial_u p_v}\right|_{r=6,\,u=-4096/v}.
$$

Here $\eta w=-1024C/u$ and $\partial_u p_v=(v^2/4096)\partial_v(D/L)$ on this fiber. The two sheets give exactly the same value. Euclidean reduction in $\mathbb Q[v]/(f)$ gives

$$
 \sum_{f(\alpha)=0}\frac{Q(\alpha)}{i}
 =[v^7]\big(((Q/i)\bmod f)\,f'\bmod f\big)=-\frac{81}{20}.
$$

The companion script checks both the unsimplified ratio and its reduction and confirms the trace by the multiplication matrix. Taking account of $6^4$ torus lifts, two sheets and the ordered cocycle factor gives $6^4\cdot 2\cdot(2/6^5)\cdot(81/20)=27/10$. The absolute value removes the overall sign of the Čech comparison. No open-side period prediction is needed.
