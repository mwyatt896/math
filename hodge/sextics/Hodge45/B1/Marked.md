# H650 backfill with integer intervals

> **Work in progress** · [Research overview](../../../README.md) · [Verification scope](../../../CHECKS.md)

**Scope.** This is an independent implementation of the period test in Hodge-Wyatt-H641-H650.md, §H650, and Hodge-Wyatt-Ledger.md, H309–H310. It neither uses the original Arb script nor assumes its numerical output. The connection to geometry below is written mathematics. The scalar computations in marked45.py use Python integers and exact fractions. Decimal output does not control any decision.

## Input to the calculation

Mark the fiber at $t=4i\sqrt5$ from Fermat by the positive imaginary segment. Use the Pham generator as in [Sertöz, Theorem 4.19 and (4.4.16)](https://arxiv.org/pdf/1803.08068#page=21), taking $\exp(\pi i/6)$ for the sixth root associated to the last coordinate. A change of marking can permute or negate the coordinate answer. Write $\zeta=e^{\pi i/3}$ and $a_k=\sum_{j=0}^5\zeta^{jk}q_j$, with $q_5=-\sum_{j<5}q_j$. Let
$$
 c_l=\frac{6^{l-1}\Gamma(l/6)^6}{\Gamma(l)\Gamma(1/6)^6},
 \quad f_k(s)=\sum_{m\ge0}(-1)^m c_{k+6m}s^{k+6m-1},
 \quad \Phi=\sum_{k=1}^5a_k i^{k-1}f_k(s).
$$
The series start at zero and are continued along real $s>0$. Set $D=s\partial_s$. For a real invariant primitive Hodge class, $\Phi=D\Phi/4=0$ at $s=\sqrt{80}$.

To check the formula, expand the period at $t=0$ on a fixed surrounding tube, with numerator $6^{l-1}W^{l-1}$ at pole order $l$. The cited formula on the $j$-th translate of the Pham generator gives up to a common factor
$$
 6^{l-1}\zeta^{lj} e^{-\pi i l/6}(1-\zeta^{-l})^5
 \frac{\Gamma(l/6)^5}{\Gamma(5l/6)}
 \prod_{r=1}^{l-1}\left(1-\frac{l}{6r}\right).
$$
It vanishes at multiples of six. Otherwise use $\Gamma(5l/6)/(\Gamma(1-l/6)\Gamma(l))$ for the product and reflection. The result is proportional to $\zeta^{lj}c_l(1-\zeta^l)^6$, with a single constant independent of the translate and pole. The pairing-coordinate conversion divides by the same nonzero Fourier eigenvalue of the circulant in Lattice45.md §2. Substitution $t=is$ gives the sign alternation above. The derivative is a multiple of the period derivative of the holomorphic form, so Griffiths transversality gives both necessary tests. We need only necessity. Existence comes from the geometric argument in Core/Integral.md.

## Error calculation

1. Normalize $f_k$ by dividing by $c_k$. Initialize $Y_j=D^jf_k/(4^j c_k)$, $0\le j\le4$, at $s=1/2$. The coefficient ratio is $l^5/\prod_{r=1}^5(l+r)$. After 100 terms the absolute term ratio including the fourth derivative is at most $1/32$ and decreases to $1/64$. The code checks a common $2^{-550}$ tail allowance.
2. The differential equation is $(D(D-1)(D-2)(D-3)(D-4)+s^6(D+1)^5)f=0$ by that ratio. At $s=x(1+u)$ put $r=x^6(1+u)^6$. In $(1+u)(1+r)Y'=M Y$, the first four rows shift by $4(1+r)$. The last has entries $-(U_j+rV_j)/4^{4-j}$, with $U=(0,24,-50,35,-10)$, $V=(1,5,10,10,5)$. In $|u|\le1/4$ one has $|\arg(1+u)|\le\arcsin(1/4)<\pi/12$ so $|1+r|\ge (1+|r|)/2$. The weighted absolute row sums of $U,V$ are at most 22.25 and 8.21 respectively. The divided system has maximum row norm below 60. Along radii its solutions grow by at most $e^{15}$ times the starting maximum norm.
3. Cauchy's coefficient estimate at radius $1/4$ and evaluation at $|u|\le1/16$ bound the tail from term $N$ by $(4/3)e^{15}4^{-N}\sum|Y_j(0)|<2^{24-2N}\sum|Y_j(0)|$. Use $v=16u$ for the Taylor coefficients. The implementation clears the polynomial denominators by $256\cdot16^7$ and the denominator of $x^6$, then recursively solves coefficient by coefficient. The first 47 steps use $v=1$. Step 48 ends at $\sqrt{80}$ with an interval for $v$. Each uses 178 terms. All interval endpoints are rounded outwards at scale $2^{640}$.
4. Restore the gamma factors independently. Integrate the degree-1420 Taylor polynomial of $e^{-x}$ against $x^{k/6-1}$ from zero to $R=(5/2)^6$. The integrated remainder is at most $6(5/2)^k R^{1421}/1421!<2^{-330}$ by Taylor's theorem on the real interval. The tail beyond $R$ is at most $e^{-R}<2^{-330}$, using $R>240,\ e^5>128$. This avoids any library gamma function.
5. Form the real and imaginary test rows for the two periods, eliminate $q_5$, and enclose all maximal minors by signed permutation sums. The minor omitting column zero excludes zero. Signed minors normalized by the first give $X_0=1$. The code obtains
$$
 2.22130102<N(X)<2.22130103,\qquad
 \left\|X-(280,-546,546,-280,60,-60)/280\right\|_\infty<2^{-270}.
$$
The tested tolerance is $10^{-40}$, far tighter than the strict $1/82600$ required by Lattice45.md §3. A small interval by itself cannot prove period vanishing. With a nonzero integral Hodge vector of the calculated square, the integral rounding argument identifies it exactly and gives indivisibility. The identification therefore remains conditional on the written geometry and marking, independently of the historical H649 Frobenius argument.
