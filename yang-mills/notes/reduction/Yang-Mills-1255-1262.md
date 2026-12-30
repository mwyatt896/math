# Yang–Mills §§1255–1262 · Joint estimates on a fixed family

20 December 2026 · Six parallel branches with integration and adversarial checks

## Research decision

Use a fixed linear family of Wilson readings, with the protected boundary and the admissible trial record chosen before inspecting the score. Successive color projections and a reverse-order correction improve the bound at every finite step. This is a constructive refinement rule. The remaining physical problem is to establish a strictly positive relative margin on the entire required span with a common constant, and to identify its moments with those of the selected theory.

The alternative box approach now has a mutual-information criterion. Neither route proves the four-dimensional mass gap. The expensive upstream import remains paused.

## §1255 · The shifted boundary

In the periodic nearest-plaquette model of length 2B take centered readings O strictly between physical times 1 and B. The spatial time-slice records are $X_t$. Put

$$F=E[O|X_0],\quad L=E[O|X_0,X_B],\quad
Y=E[O|X_1,X_{B+1}],\quad M=E[O|X_0,X_{B+1}].$$

In the symmetric law, conditioning at the cuts separates the two slabs. The resulting paper identities are $QL=QY=M$ for shifted-record projection Q and

$$\|L-F\|^2=\|L-M\|^2+\|M-F\|^2.$$

The shifted defect is smaller. The shift can also reduce erasure loss, so it does not automatically improve the joint bound. CutsCheck.py includes a counterexample. Cuts.md describes the telescoping refinement and the average-projection alternative. The equalities require the two actual separating cuts. Do not substitute a tilted law without checking both symmetries.

## §1256 · A finite Wilson construction

Physical1262 proves that the records starting at one time unit and half a period plus one time unit are in the common exterior. Any subset W, including spatial links only, is also protected. For one cutoff law and every reading O, $Y=E[O|W]$ is orthogonal to every color residual. For any fixed record D, $q=E[Y|D]$ is linear in O and satisfies $\langle q,Y\rangle=\|q\|^2$. This uses the actual finite conditional projections. It does not require identifying two independent slabs. D can initially be the central spatial slice, then the shifted record. The first interpretation as F or M uses the paper separation argument.

For a physical pair use the centered token and its independent boosted state from WyattBoost.pair, including the real and imaginary combinations. The finite map for a supplied O is constructed. The upstream theorem gives an existential pair. We have not identified the two cutoff readings and common phase selector whose mixed moments converge to that pair.

## §1257 · Joint loss and defect

For the exterior projections $P_c$ define the erasure cost $\mathcal E(q)=\sum_c\|q-P_cq\|^2$. For a trial q with $\langle q,Y\rangle=\langle q,L\rangle$, the planned joint estimate is exactly

$$\tfrac18\mathcal E(q)-\|L-q\|^2=
2\langle q,Y\rangle-\tfrac18\sum_c\|P_cq\|^2-\|L\|^2.$$

Use this for every real linear combination of the same fixed data. The identity includes the factor 1/8. The worst defect and worst loss need not occur in the same direction.

For a fixed finite order of colors let T be the composition of those exterior projections in execution order. Use instead

$$J_T(q)=2\langle q,Y\rangle-\|Tq\|^2-\|L\|^2
=\|Y\|^2-\|L\|^2-\|Y-Tq\|^2.$$

Every appended projection can only increase this lower bound. For each vector there exists a first color giving at least the average single-step gain. It may vary with the vector. A common order for a whole matrix must be tested on its entire span. Averaging over eight fixed orders with different first colors also dominates the earlier average, on paper. Sweep1262 and Joined1262 check the finite step, the pointwise best first color and the exact score identity on the Wilson space.

## §1258 · The next recursive correction

Fix one trial record D, and let Q project onto it. Run the color list backwards to apply $T^*$. Update

$$d=QT^*(Y-Tq),\qquad q_{\rm next}=q+d.$$

Since $\langle Td,Y-Tq\rangle=\|d\|^2$ and T is a contraction,

$$J_T(q+d)-J_T(q)=2\|d\|^2-\|Td\|^2\ge\|d\|^2.$$

Repair1262 proves the reverse-order adjoint identity and the gain bound. The update uses only conditional projections. Repeated updates preserve linearity with one fixed schedule. Squared correction norms sum to at most the starting squared prediction error. This does not give uniform convergence or guarantee a positive score. Allowing the trial record to include all of Y could make the construction tautological.

**Exact control.** MatrixCheck.py uses an eight-site binary periodic chain with equal-neighbor weight 2 and unequal weight 1. It fixes eight different projection records, uses O in the span of $X_2,X_3$, and tests a sweep followed by three corrected trials. The four score improvements and final slack were positive semidefinite in rational arithmetic. For the basis $X_2,X_2+X_3/10$ the final diagonals were approximately 0.044693 and 0.040968, but the determinant was about $-4.323\cdot10^{-5}$. Their difference fails even for the exact reflected comparison. This is a test of the inference, not a Wilson estimate.

## §1259 · Conditional physical exclusion

Joined1262 fixes the record, order and three real-linear maps for source, comparison and trial signals before the word is chosen. For every centered word sum z and every positive tolerance, at arbitrarily late selected volumes and then arbitrarily fine meshes there, require

$$\|Y\|^2\le\|z\|^2+\epsilon,\quad
\|Sz\|^2\le\|L\|^2+\epsilon,\quad J_T(q)\ge \kappa\|Y\|^2-\epsilon.$$

One $0<\kappa<1$ must work throughout. Selection.jointExclusion1262 gives exclusion of energies in

$$0<E<-\log\sqrt{1-\kappa}$$

for the selected contractive transfer with the stated Laplace law. This proof uses density and covers continuous spectrum. It assumes the displayed data. The Lean protocol does not impose a physical origin for the linear maps or the desired trial locality. Deriving them from the same Wilson construction independently of any decay claim remains mandatory for a physical proof. An arbitrary choice of L fitting the desired inequality would hide the conclusion.

## §1260 · Four connected plaquettes

QuadGeom.py generates 11,132 connected sets rooted at a given face and reduces them to 95 shapes. Indexing by the link union alone fails. Three distinct belts of four faces around a cube have the same union. Indexing by the face family restores the distinction. There are five direct rival coverings. Incidence filtering over 541,357,452 candidate exterior comparisons leaves 197 coverings. In every direct or exterior case, a target link with mismatched multiplicity parity supplies the central SU(2) sign change. No unresolved case remains in the enumerated family.

Haar1262 verifies the general Haar trimming, missing-link and compensated parity lemmas, including the single-link Wilson conditional residual. This backfills a major step for pairs and triples. It still requires incidence premises. The finite enumeration is Python, not a Lean proof. Quad.md supplies a paper lower bound of 1/58 for the retained fraction of squared Haar norm using the extreme Fourier coefficients. Its periodic lifting assumption is side length at least 18 in each direction.

For one-link generator L, let $D$ sum the squared single-link residuals and $R(f)=\|Lf\|^2$. For the extracted four-face component v the paper argument gives

$$D(v)\le344324721405\,e^{132|\beta|}R(f).$$

Quad1262 verifies the scalar assembly and the recursive combination with earlier layers. This estimate concerns finite SU(2) heat-bath observables. It does not directly control the physical eight-erasure margin.

## §1261 · Polynomial dependence at fixed depth

Cost.md derives an alternative paper witness. Replace a long Haar displacement by a signed combination of short SU(2) rotations using polynomial interpolation in a Cayley parameter. For individual link degree at most d and support size s, take $h=1/[4d(1+6|\beta|)]$. Each short displacement changes the log density by at most one per link. Interpolation incurs powers of $1/h$ rather than exponentiating the coupling. The witness squared-norm budget scales at most as

$$\big[e(2d+1)^2(2/h)^{4d}\big]^s.$$

The degree in absolute coupling is at most 120 for the triple component and 208 for the quadruple component. These are large upper bounds. They need not beat the exponential certificate at practical couplings. The alternative is for fixed-degree trace components with the stated geometry. An arbitrary continuous single-face base still has the old exponential estimate. Neither uniform control in depth nor a cutoff-independent bound has been proved. The exact node checks passed 864 rational cases. The interpolation-to-integral passage and spinor nonvanishing argument remain on paper. Cost1262 checks two scalar assembly statements.

## §1262 · Independent information criterion for the box route

On an even time circle of length n and spatial side 2n, split the action into two identical slabs with half weights for spatial boundary terms. The paper gluing calculation identifies the joint law of opposite slices with the square of the slab kernel, after normalization. For its density $f^2$ relative to the product of its own marginals, the mutual information I is the integral of $f^2\log f^2$ in nats. With $A=\int f$ and replica purity P, the inequalities $A^4\le P$ and $-2\log A\le I$ imply

$$d(n)=-\log P\le2 I.$$

Consequently **1/144 nat** suffices for the 1/72 directional criterion, under the kernel and trace-law identifications. Likewise 1/670 nat suffices for the 1/335 criterion with the earlier size condition. Replica1262 checks the normalized kernel and entropy implications and the 16R box construction. The finite Wilson slab identification is a paper argument. No such uniform information bound has been obtained. The insertion witnesses and continuity in LooseID also remain open. Here I measures a full pair of spatial slices. It is a different quantity from the conditional variance defect of one observable.

## Assignment and audit register

| Assignments | Evidence | Remaining obligation |
|---|---|---|
| 01–12 | Cuts.md, CutsCheck, Sweep1262, Repair1262 | Uniform gain and physical cut identification |
| 13–18, 51–52, 54 | Physical.md, Physical1262 | Actual token maps, selector, both symmetries, convergence |
| 19–24, 53, 58 | Joined1262, MatrixCheck, joint analysis above | Positive lower margin over the centered word core |
| 25–33 | Quad.md, QuadGeom, Quad1262 | Integrated geometry proof and higher-order collisions |
| 34–42, 57 | Cost.md, CostCheck, Cost1262 | Formal rotation estimates, interaction bounds independent of depth |
| 43–50 | Replica.md, Replica1262 | Physical information bound, trace law and nonzero insertions |
| 55–56 | Haar.md, Haar1262 | Diagonal integrals, incidence links and complete generator assembly |
| 59–60 | Exact counterexamples, replay and declaration audit | Final upstream import and earlier analytical backfill |

The eight modules produced 44 public theorem reports and one definition report under standard Lean axioms. The cumulative ledger adds 44 to the prior 1,567, for 1,611. This is a count of checked statements in the program, not a count of independent physical results. The previous compressed source checkpoint is bundled separately. No change was made to the paused upstream build.

**Next decision.** Use the two-cut construction on the boosted pair with a shared spatial record and fixed schedules. Compute the least relative score on the full norm quotient at increasing volumes and decreasing mesh. Preserve the first failing direction. Independently bound the sum of conditional information contributions across the second spatial slice. Single-link marginal correlations alone cannot bound that sum.

