# Which physical readings can escape the eight erasures?

Yang–Mills · 670–674 · Research checkpoint · 18 December 2026

This continues 654–669. The word cutoff below denotes a mathematical truncation of the link representations. It places no limit on the number of research steps. We work at fixed spatial volume in the full Wilson vacuum of 662 with N spatial links, eight colors covering the central slice and T=4β_s+2β_t. Write U for the slice embedding, Π_c for prediction off color c and A f=((I−Π_c)Uf)_c. Then r₈(f)=‖Af‖², ‖A‖≤√8. Write p for the positive marginal slice density relative to Haar. All sector comparisons below use physical gauge-invariant observations.

## 670 · Conjugate before cutting

Take one color and g=Π_c Uf. For each assigned slice link x in that color, g is independent of x as a function of the coordinates. It need not be probabilistically independent of x. Write s for the rest of the slice. Remove the six incident interactions at x by multiplying the probability law by exp(−V), where V is their log weight with constants removed. V is real linear in the quaternion x, with |V|≤T. The reference measure factors as dx p₀(s)ds times a probability kernel off the slice independent of x, by the one-link conditional law. Here dx,ds are normalized Haar products, p₀ need not integrate to one, and E₀ below uses that kernel.

For the full slice prediction of g the function in unweighted Haar space is
$$H(x,s)=\sqrt{p(x,s)} E[g|x,s]
=\sqrt{p_0(s)}\frac{E_0[g e^{V(x)}]}{(E_0[e^{V(x)}])^{1/2}}.$$
Conditioning on exterior data for a physical f preserves gauge invariance, since gauge transformations act separately on links and preserve the law. In particular the projection to the slice here can use the full conditional expectation.

## 671 · A tail estimate for a single link

Rotate x by left multiplication with cos θ+J sin θ, J any unit imaginary quaternion. Complexify θ to a+ib in the linear formula for V. Put τ=log(1+1/(1+T)). For |b|≤τ,
$$|\operatorname{Im}V|\le T\sinh\tau\le1,\qquad
|\operatorname{Re}V-V(x_a)|\le T(\cosh\tau-1)\le1/2.$$
The denominator uses the analytic square root in the right half-plane. Its squared modulus is at least cos(1) E₀ exp(Re V). By weighted Cauchy–Schwarz and the Haar change of variable x↦x_a, the squared Haar norm of H on either shifted circle is at most M²‖g‖² with M²=exp(1/2)/cos(1). One may start with bounded g and extend by density and contraction of real conditional expectation.

Fourier shifting to the two boundaries and Parseval bound the squared norm of the circle frequencies of absolute value above n by 2M² exp(−2(n+1)τ)‖g‖². Average over the axes J. In the degree l irreducible representation of SU(2) the circle weights are −l,−l+2,…,l, each once (use homogeneous polynomials of degree l in two variables). For l>n at least a fraction 2/(n+3) is outside [−n,n]: the smallest fraction occurs at l=n+2 or n+1, then increases along each parity. Conjugation averaging makes the frequency projector scalar on each left irreducible summand with that fraction by trace. Thus with P_x the Haar degree ≤n projection in x,
$$\|(I-P_x)H\|\le e_n\|g\|,\qquad e_n=M\sqrt{n+3}\exp(-(n+1)\tau).$$
The argument uses circle frequencies. Expansion along a scalar multiple of the field by Chebyshev polynomials would not give the required bound on quaternion degree.

## 672 · All nonlinear observations at once

Assign every spatial link to one covering color. In Haar space the P_x commute. Let P_c be their product for the links assigned to c and P their product over all links. Put h=√p f. The sum of squared individual tails dominates the squared tail of the product projection. For each c first replace h by the prediction H from 670 at norm cost at most ‖(I−Π_c)Uf‖. This cost is paid once per color. Apply 671 separately to the assigned links and take the Euclidean norm across colors. The result is
$$\boxed{\|(I-P)h\|\le \sqrt{r_8(f)}+\sqrt N e_n\|f\|.}$$
The degree projection retains complete representations and thus commutes with the independent left and right actions coming from gauge transformations. In particular a physical h stays physical. The factor √N remains. No fixed degree is asserted to work uniformly in volume.

## 673 · A finite test with an explicit return inequality

Let L_n consist of all physical readings P h /√p with the mean subtracted, where h ranges over physical Haar functions. This space is finite dimensional. Subtracting the mean is essential since √p need not be in the range of P. For a unit centered physical f use its indicated approximation l. Centering is a contraction and therefore ‖f−l‖≤√r₈(f)+δ with δ=√N e_n. Define a_n as the infimum of ‖Al‖ over unit l in L_n, taking n sufficiently large for nonzero dimension. Then
$$a_n\le\|Al\|+a_n\|f-l\|\le\sqrt{r_8(f)}+(\sqrt8+a_n)(\sqrt{r_8(f)}+\delta).$$
Consequently
$$\boxed{\left[\frac{(a_n-(\sqrt8+a_n)\delta)_+}{1+\sqrt8+a_n}\right]^2\le d_8\le a_n^2.}$$
For a proposed lower bound a_n≥a>0, choosing δ≤a/[2(√8+a)] suffices. For fixed couplings and fixed target this takes n=O(1+log N). The ambient Haar dimension before gauge reduction is (Σ_{l=0}^n(l+1)²)^N. This is a reduction of the modes that need certification, not an efficient diagonalization. It still involves the true vacuum density and exact prediction form.

## 674 · Checkpoint

An especially slow observation must have most of its conjugated norm inside the indicated finite representation space. The remaining challenge is a lower estimate there uniform in volume, with a physical stride b and lattice spacing appropriate to the desired scaling. Neither control of the smallest retained eigenvalue nor the construction of a continuum field follows from cutting the tail. The argument is a proposed analytical proof for review.

Internal references: Draft 18 pp. 303–306a and Yang-Mills-654-669.md §§662–665.
