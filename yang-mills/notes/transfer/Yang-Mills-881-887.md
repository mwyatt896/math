# Yang–Mills 881–887 | Reverse prediction and the limit of coarse capture

19 December 2026. Research derivations following §§839–880, without formal verification. Unit-coupling SU(2) on even cubic tori of side L≥4. V=L³, N=3V spatial links, m=4h+2 asymptotic to cN. Fix a seam and the reflected horizon. Write Z,X,Y for the full endpoint records at radii r−1,r,r+1, 2≤r<h. Write f_r=q_r−E q_r and I_r=E f_r². The §840 identity is f_r=E[f_{r−1}|X]. Use the active pair for the spatial probes. All assertions about positive ratios stop at extinction.

## 881. The previous sufficient condition is too strong across all seams

For a coarse record H=H(X) put γ_r=Var(E[f_r|H])/I_r. Let B_r bound the squared norm of centered prediction from H to Z. The proof of §878 applies with Z in place of Y because conditioning on the exterior of a segment can include either slice. By adjointness the same B_r bounds prediction from Z to H. Consequently
    γ_r I_r = ‖E[f_{r−1}|H]‖² ≤ B_r I_{r−1}.
This holds also for a different allowed record at each radius. Thus for any uniform B<η the number of radii with γ_r≥η is at most log(I_1/I_h)/log(η/B). With B tending to zero, a fixed positive density of such radii would force faster than exponential suppression in N.

Here is why at least one seam must escape that target. Write K for the positive physical transfer and s=λ_1/λ_0. Delete the spatial action terms on the plaquettes touching the four links of one elementary square. There are 13 such terms, the square and three others per link. After dropping constants K=A K_0 A where both A and its inverse have norm ≤exp(13/2). On physical functions temporal gauge gives independent convolution on these four links times the exterior transfer, since the modified spatial weights ignore the four links. Equivalently work on the full link space before gauge projection. The exterior positive kernel has a unique positive ground state invariant under gauge changes by uniqueness. Its product with the constant and with the fundamental character of the square gives two orthogonal physical eigenvectors of K_0. The first attains the full top eigenvalue, and the second has eigenvalue that top value times (b_1(1)/b_0(1))^4 by §873. The min-max principle on the inverse A image of their span and the top norm bound yield
    s ≥ s_* = exp(−26) (b_1(1)/b_0(1))^4 > 0.
This is a lower bound on the eigenvalue ratio, hence an upper bound on the gap.

With Z_m=tr K^m, the swap affinity satisfies A_swap=Z_{2m}/Z_m²≤λ_0^m/Z_m≤1/(1+s^m). Therefore by §841
    s_*^m/2 ≤ 1−A_swap ≤ 8 e² N² max_i I_{h,i}.
At every size some seam has I_h≥s_*^m/(16e²N²). Since I_1≤e², that seam has only O(N/log(η/B)) radii with γ_r≥η. For the §880 logarithmic segments B=O(L^{3+14 log(0.781)}/log L), so this is O(N/log L) for fixed η. This argument permits exceptional seams controlled separately at ordinary exponential rates. It does not disprove the gap.

## 882. Adaptive spatial observations

Reveal an exterior R, then select each new segment using R and previously revealed products only, with fresh links outside R and all earlier segments. For each chosen length use b_i=min(1,v_i/(1−u_i)) from §§877–878, setting b_i=1 when u_i≥1. Include decisions in the record. For a reading w of (R,Z) centered given R, let V_i be its conditional variance given the transcript so far. The one-segment estimate, conditionally on this transcript and dualized, gives E[V_{i+1}|transcript]≥(1−b_i)V_i. If the product of 1−b_i is at least δ>0 on every path, divide by the running product and iterate, padding stopped paths with b_i=0. Then E V_end≥δ E V_start. This proves the conditional squared prediction cap 1−δ. When R is nontrivial this controls the additional information beyond R. It cannot be applied to the entire record without bounding R separately.

## 883. Measuring the information discarded by merges

Start from whole-line products and split segments until all links are present. For centered f take the initial projection and consecutive conditional prediction increments d_i. Their squared norms e_i sum to I(f) by orthogonality. At a split, the remaining current products form an exterior. The parent is determined by its children, so the increment is centered given the exterior and is a function of that exterior and the two children. Its squared prediction norm onto Y is bounded by B_i e_i using §878 with just those children and the exterior. One may take B_i=min(1,b_left+b_right). Use the whole-line cap for the initial projection.

Group consecutive increments, writing e_G for summed energy and B_G=min(1,Σ B_i) in a group. Cauchy gives a prediction cap B_G e_G, also bounded by the §878 cap of the entire finer record times e_G. Hence
    D(f) ≥ I(f) − (Σ_G √(B_G e_G))².
One may replace the sum by the maximum of Σ_G √e_G z_G subject to 0≤z_G≤√B_G and Σ z_G²≤1, by taking inner products of normalized group increments against the unit prediction of f and applying Bessel. Fine-scale energy with trivial caps remains uncontrolled.

## 884. Local patch plus long segments

Take R to be k fixed links, and H the segment record at minimum length l>k. Each product retains at least l−k unseen tilted links, possibly with fixed rotations between them. Conditional on R the §878 cap is
    B=min(1,(6L³/l) F(κ^{2(l−k)})/(1−F(κ^{l−k})))
with F(x)=(1+x)/(1−x)^3−1, κ=0.781 and trivial cap for nonpositive denominator.

Varying the patch changes at most 6k plaquette terms by at most two each. The joint density of R,Y has log cross-ratio ≤24k after integrating all remaining links, since a pointwise likelihood ratio in [exp(−12k),exp(12k)] stays in that interval under integration. The two conditional kernels have TV diameter ≤tanh(6k). Their composition contracts oscillation by tanh²(6k), bounding the centered L² spectrum by compactness and continuity as in §863. Thus any centered unit w(Y) has a=‖E[w|R]‖²≤1−exp(−12k). The conditional cap bounds its additional explained energy by B(1−a). Duality yields for every g(R,H)
    D(g) ≥ exp(−12k)(1−B) Var(g).
This handles nonlinear interactions with a fixed patch. The constant deteriorates with patch size.

## 885. A limitation of Hamiltonian seam ordering

During insertion on one route consider the sum over unordered vertex pairs of graph distances capped at V, with disconnected distance V. The initial sum is less than V³/2. When adding a shortcut whose previous shortest path has finite length d≥16, take the first and last floor(d/8) vertices of that path. Each cross pair formerly had distance ≥3d/4 by shortest-path optimality, and afterwards ≤d/4+1. The sum drops by at least d³/1024. Thus at most 512/c₀³ insertions have c₀V≤d<∞ when c₀V≥16. Every spatial square has a last edge inserted with a three-edge alternative, which is shortest by bipartiteness and simplicity. Each edge belongs to four squares, so at least 3V/4 insertions have d=3. This rules out a uniform long-detour explanation. It does not lower-bound those angles.

## 886. A physical local reading invisible in the coarse record

Take a centered unit normalized spatial plaquette reading on X. Each segment meets at most one of its four links. In the §878 argument condition on all four links when bounding the segment density, leaving at least l−1 unexposed factors. Thus the variance of its prediction from the coarse record is at most the cap of §884 with l−1 substituted for l−k. It tends to zero for l=ceil(7 log L). This is a Wilson observable, not an identification with q_r. Even unrestricted physical predictions from the preceding slice are dense at fixed finite volume: their conditional mean operator is the physical transfer conjugated on the two sides by positive bounded invertible density multipliers, by §840. The transfer is injective self-adjoint by §867 and has dense range. Approximation by bounded inputs follows by truncation. The input norms before normalization may be large. No conclusion about a prescribed seam factor follows from density alone.

## 887. Reapply the operator to the reverse prediction

Use a centered nonzero reading g(X). Define
    γ(g)=⟨f_r,g⟩²/(I_r ‖g‖²),    b(g)=‖E[g|Z]‖²/‖g‖².
A zero b gives zero correlation. Otherwise put w=E[g|Z]. Then exactly
    γ(g)/b(g) = ⟨f_{r−1},w⟩²/(I_r ‖w‖²) ≤ I_{r−1}/I_r.
This substitutes the actual predictability of the probe for a worst-case cap. For a list of probes maximize the ratio by projecting f_{r−1} onto the span of their reverse predictions. With z_j=⟨f_r,g_j⟩ and G_ij=⟨E[g_i|Z],E[g_j|Z]⟩ the maximum is zᵀG⁺z/I_r. The denominator matrix can be represented by two independent next-slice draws sharing Z. This needs exact conditional sampling or analytic control. A known upper cap B(g) in place of b(g) gives a weaker valid test.

Summing positive logarithms of achieved ratios lower-bounds log(I_1/I_h). A ratio ≥1+δ on βN radii per uncontrolled seam would give exponent β log(1+δ) in §851. This permits γ and b to vanish together. Neither a uniform excess nor a bounded-cost choice of probes has been established. Using a dense unlimited dictionary would simply recover the unknown loss.

Control: a fair sign Z emits independent signs A,B given Z with means aZ,bZ. For f_r=E[Z|A,B] and g=A, γ=a²/I_r while reverse predictability is a². Thus the ratio is exactly 1/I_r even as a tends to zero. The control checks algebra only.

Wilson-881-887.py checks the geometric count and plaquette neighborhood on three finite sizes and three orders each, rational coarse caps, and four two-sign examples. No simulation of Wilson decay, formal verification, or continuum claim is made.
