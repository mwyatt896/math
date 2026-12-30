# Yang–Mills 1321–1332 | What rectangles add

Six branches investigated the same question at fixed signal and fixed prediction record. The main synthesis is a finite-volume SU(2) argument separating rectangles from the entire space of spatial plaquette functions. The argument below is on paper. Lean verifies the final implication from witness hypotheses, and exact arithmetic checks the key nonzero minor. A physical continuum mass gap remains open in this development.

## The finite-volume claim

Take a periodic four-dimensional SU(2) lattice with spatial periods at least five, temporal period at least four and probability density proportional to $\exp(S)$ against product Haar, with $S=\beta\sum_p\operatorname{ReTr}(U_p)/2$. On one spatial slice let P contain every elementary spatial plaquette trace and R contain one normalized trace for each geometric planar 1 by 2 spatial rectangle. Centering the readings is optional. Let D be a record of links disjoint from the spatial links of that slice. Set $Q=I-E[\cdot\mid D]$ and define
$$
C_F(H)=2\langle QH,F\rangle-\|QH\|^2.
$$
For arbitrary square-integrable functions $h_0,h$ of P, set $F=h_0(P)+\sum_j b_j R_j$. There is a volume-independent constant $c>0$ such that
$$
C_F(F)-C_F(h(P))=\|Q(F-h(P))\|^2
\ \ge\ c(1+|\beta|)^{-112}\sum_j b_j^2.
$$
The identity follows from orthogonal projection. This is a score comparison. To interpret scores as certified loss one must also meet the current-record and prediction hypotheses of the earlier innovation theorem. The constant is unevaluated and the guarantee deteriorates at weak coupling. For linear $h_0,h$, Cov.md gives the much stronger explicit factor $(6|\beta|+2)^{-4}/26$.

## Proof of the nonlinear comparison

**1. Isolate a rectangle.** Translate and permute coordinates so the target has a corner at zero, extends two units in direction a and one in b. Vary the six spatial links incident at zero. Exactly twelve elementary spatial plaquettes use them. The far b edge e based at $2e_a$ belongs to none of those plaquettes. Among rectangles meeting the six links only the target uses e. Such a rectangle must pass through zero and reach displacement two in a, forcing its long direction and both extremal a coordinates. Its short edge then fixes the b interval. The period restriction prevents a second path of length at most two.

Take the first thirteen of the eighteen tangent columns in StarBase.py, with quaternion generators acting by left multiplication. Form the 12 by 13 derivative matrix of the plaquettes. Let V be the linear combination of these tangent fields with signed maximal minors as coefficients. By determinant expansion V annihilates every spatial plaquette, even where rank drops. Its coefficients are independent of e. Let Y act on e by left multiplication with the first imaginary quaternion generator. Then $L_j=YV$ kills every smooth function of P, every smooth D reading, and every other rectangle. Indeed, either V acts on no link of the other rectangle or Y kills its V derivative.

**2. Check nonvanishing.** $A_j=L_jR_j$ is, up to sign, the determinant obtained by adjoining the mixed derivative row to the twelve rows above. Each edge occurs once in the target, so replacing its far quaternion by the generator times that quaternion computes this row exactly by multilinearity. MixedCheck.py finds pivots 0 through 12 modulo 1000003 and 1000033 at two rational stereographic configurations. All denominators are invertible there. Either check proves nonvanishing over the reals. Each term uses at most 54 link factors, from twelve four-edge rows and one six-edge row. The multiplicities per link are bounded by their occurrences in that fixed list, including after differentiation.

**3. Build the dual readings.** Use the smooth adjoint under the Wilson law and put
$$
T_j=L_j^* A_j/E[A_j^2].
$$
The denominator is positive by full support. Integration by parts on the compact group gives $\langle T_j,R_k\rangle=\delta_{jk}$ and orthogonality to both P functions and D functions. Polynomials in the trace readings are dense for their compactly supported joint law, and smooth link functions are dense for the D marginal. Hence these statements hold in $L^2$, including $E[T_j\mid D]=0$. The adjoint is $V^*Y^*$ and depends only on the fixed patch enlarged by plaquettes touching its differentiated links. The normalizing denominator is a scalar.

**4. Bound the cost.** Write $B=1+|\beta|$, $t=B^{-1/2}$, and $A=A_j$. Shift each link in the patch of A by right multiplication with
$$
q(tu)=\frac{(1-t^2|u|^2,2tu)}{1+t^2|u|^2}
$$
using one three-vector per link in a product K of unit balls. At configuration U retain the half of K where the linear term of the change in S is nonnegative, or all of K for zero derivative. Call this region $K_U$. Uniformly bounded patch size gives a Hessian bound $C|\beta|$ in the unscaled chart variables. Taylor's formula gives $S(Uq(tu))\ge S(U)-C$ there. Changing density, enlarging to K, and applying Haar invariance for fixed u yields
$$
E\int_{K_U}|A(Uq(tu))|^2du\le C E|A|^2.
$$

Clear the chart denominators using the link multiplicities above. The numerator in unscaled variables is a polynomial of degree at most 108. Its coefficient norm has a positive minimum over U by compactness, since the chart has dense image and A is not identically zero. Substitution of $tu$ reduces that norm by at most a factor $t^{108}$ in the sense that the new norm is at least $t^{108}$ times the old one. The denominator on K is at most $2^{54}$. The integral of the squared polynomial on every such half of K controls its squared coefficient norm uniformly. Indeed, the Gram matrix is positive definite on each half with interior and varies continuously over the compact sphere of half-space normals. Thus $E A^2\ge c t^{216}=c B^{-108}$.

Conversely the same integral controls the squared scaled derivatives at zero up to order two, by coefficient control and bounded derivatives of the reciprocal denominator. Returning to invariant derivatives uses bounded chart coefficients and costs at most $C t^{-p}$ for order p. Integrating gives $E|\partial^p A|^2\le C t^{-2p} E A^2$ for $p\le2$. In the adjoint the second-, first- and zeroth-order coefficients are bounded respectively by $C,CB,CB^2$, since only local derivatives of S enter and the minors are smooth on a fixed compact patch. Consequently
$$
E|L_j^* A|^2\le C B^4 E A^2,\qquad E|T_j|^2\le C B^{112}.
$$

**5. Sum without an independence assumption.** Color rectangles so enlarged patches within a color are disjoint. Bounded overlap allows a fixed number M of colors independent of volume. For distinct i,j in one color, $L_iT_j=0$, so integration by parts gives $\langle T_i,T_j\rangle=0$ even under the interacting law. Pair $Q(F-h(P))$ with each witness and apply Bessel's inequality per color. Summing gives the claim with the factor M absorbed into the constant. The Lean theorem rectangleGain1332 checks this final score inequality given the pairing, orthogonality, conditional expectation and cost hypotheses.

## Transfer to a specified physical signal

Let O be the closed span of all $Qh(P)$ and N the closed span after adjoining the $QR_j$. Put $W=N\cap O^\perp$. Completing the square shows the improvement in optimal score for any fixed signal G equals $\|\Pi_W QG\|^2$. For F above, $QF\in N$, so the proof gives
$$
\|\Pi_W QG\|^2 \ge
\left(\sqrt c B^{-56}\|b\|_2-\|Q(G-F)\|\right)_+^2.
$$
This provides a concrete test for an externally chosen propagated word. It does not supply the approximant or a positive fraction of its loss. A more direct test is to bound its pairing with an explicitly residualized rectangle. The next iteration should target that pairing and the scaling of the denominator for the same word and cutoff sequence.

## Branch checks and remaining work

| Branch | Result | Scope |
|---|---|---|
| 1321–22 | On open boxes, adding rectangles lifts the measured rank from 108 to 240 on 4³ and 216 to 405 on 3⁴. On 3³ the lift is 36 to 72 of 81. | Exact modular minors. Generic local coordinates allow discrete ambiguity. Bent hexagons distinguish explicit fields agreeing on planar rectangles. See Loops.md. |
| 1323–24 | Finite optimization allows a singular Gram matrix. The fitted innovation is unique. | Gain.md and seven Lean theorems. |
| 1325–28 | Greedy updates with correlation error ε give a comparator deficit bounded by $2R\sqrt{B'(L-s_0)/n}+4R\varepsilon$ under the stated coefficient and norm budgets. Real-translation word correlations and squared norms are continuous across phases under the selection hypotheses. | Refine.md and Physical.md, five Lean theorems each. The Poisson integral argument is on paper. Imaginary-time calibration and a quantitative signed bound remain open. |
| 1329–30 | Explicit linear lower bound and the separate nonlinear argument above. | Cov.md, four Lean results in Cov1332 and one in Rect1332. The Wilson witness construction remains on paper. |
| 1331–32 | Twelve plaquettes and three rectangles give rank 15 after gauge fixing, yet 32 regular configurations share the readings. Another rectangle separates them 16 to 16. | Backfill.md, four Lean results and exact checks. Local sheet and measure arguments remain on paper. |

The six research briefs grouped the proposed assignments. The joint import audited 26 theorems using only propext, Classical.choice and Quot.sound or subsets. The three exact-check scripts passed. The audit covers this increment with existing dependencies. It does not certify all earlier backfill, construct the continuum theory from scratch, or establish a positive continuum mass gap. The upstream rebuild remains paused.

