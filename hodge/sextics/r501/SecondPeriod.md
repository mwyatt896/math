# The second exterior period at $c=8i$

> **Work in progress** · [Research overview](../../README.md) · [Verification scope](../../CHECKS.md)

**Companion check.** Write $F=\sum_{j=0}^5 x_j^6-c\prod_j x_j$, $\Theta=\iota_E(dx_0\wedge\cdots\wedge dx_5)$ and $e_j=\nabla_c^j\operatorname{Res}(\Theta/F)$ with normal-first residue. At $c=8i$ set $\xi=e_0+78i e_1-(965/2)e_2$. Assume the independently computed identity for a product-one diagonal invariant cycle with integer multiplicities,

$$
\Pi\Sigma=[\Sigma]-\frac{\deg\Sigma}{6}h^2
=-288i\,\frac{\xi}{(2\pi i)^2}.
$$

The signed compact pairing from Period501.md §§1–2 gives
$\langle e_2,e_2\rangle=6/(c^6-6^6)$ for $\langle a,b\rangle=(2\pi i)^{-4}\int a\smile b$. All pairings of total derivative order below four vanish. Since $(8i)^6=-8^6$, the **bilinear** values are

$$
\langle e_2,e_2\rangle=-\frac{3}{154400},\qquad
\langle\xi,\xi\rangle=-\left(\frac{965}{2}\right)^2\frac{3}{154400}=-\frac{579}{128}.
$$

Hence $(\Pi\Sigma)^2=(-288i)^2(-579/128)=375192$ and $6\Sigma^2-(\deg\Sigma)^2=2251152$.

## The oriented graph

Set $x_5=1$ and take $|x_1|=\cdots=|x_4|=1$ with increasing arguments in that order. For $|x_0|=1$ and $c$ near $8i$ the product term dominates since $|c|>6$. Thus a unique simple root in the disk gives a compact oriented graph $\Gamma$ locally flat in homology. On this chart $\Theta=-dx_0\wedge\cdots\wedge dx_4$. The sign cancels the minus in the geometric series in $\sum x_j^6/(c\prod x_j)$. The positively oriented $x_0$ circle yields the residue integral, and the constant terms require all six multinomial exponents to agree. Thus

$$
\int_\Gamma e_0=(2\pi i)^4\sum_{n\ge0}\frac{(6n)!}{(n!)^6 c^{6n+1}}.
$$

Differentiation of this locally normally convergent series multiplies the $n$th term for $\xi$ by

$$
1-\frac{78}{8}(6n+1)+\frac{965}{128}(6n+1)(6n+2)
=\frac9{64}W(n),\qquad W(n)=1930n^2+549n+45.
$$

Using $(8i)^{-1}=-i/8$ and $(8i)^{-6}=-8^{-6}$ gives

$$
\int_\Gamma\frac{\xi}{(2\pi i)^2}=iR,\qquad
R=\frac{9\pi^2}{128}S,\qquad
S=\sum_{n\ge0}(-1)^n a_n,\quad a_n=\frac{(6n)!W(n)}{(n!)^6 8^{6n}}.
$$

On $U=X\cap\{x_1\cdots x_5\ne0\}$ the group $G$ acts freely. After $\lambda_5=1$ the four independent sixth roots $\lambda_1,\ldots,\lambda_4$ determine $\lambda_0$. This remains free at $x_0=0$. The graph is preserved by uniqueness of the root, with orientation preserved by phase translations. The invariant cycle on $U$ descends with integer multiplicities to $\bar\Sigma$ on $U/G$, since copies on all sheets coincide under local identifications. Its locally finite cycle class pulls back in ordinary integral cohomology. As $h|_U=0$ and $\Gamma\to\Gamma/G$ has degree $6^4$,

$$
n_* =\Gamma\cdot\Sigma=(-288i)(iR)=288R
=1296\,((\Gamma/G)\cdot\bar\Sigma)\in1296\mathbb Z.
$$

Thus $R\in(9/2)\mathbb Z$. For $n\ge1$ we have $4W(n)-W(n+1)=5790(n-1)^2+9367(n-1)+1233>0$, so $a_{n+1}/a_n<4(6/8)^6<1$. Directly,

$$
a_0=45,\quad 6<a_1=\frac{28395}{4096}<7,\quad
0<a_2=\frac{4145889825}{4294967296}<1 .
$$

Alternation gives $38<45-a_1<S<45-a_1+a_2<40$. The elementary bounds $3<\pi<10/3$ now give

$$
\frac{45}{2}<\frac{81\cdot38}{128}<R<\frac{100\cdot40}{128}<\frac{63}{2}.
$$

The unique multiple of $9/2$ is $27$. Therefore $n_*=7776$, the signed quotient intersection is $6$, and

$$
\boxed{\displaystyle\sum_{n\ge0}\frac{(6n)!}{(n!)^6}\left(-\frac{1}{8^6}\right)^n
(1930n^2+549n+45)=\frac{384}{\pi^2}.}
$$
