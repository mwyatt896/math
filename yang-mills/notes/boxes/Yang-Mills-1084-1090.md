# Yang–Mills §§1084–1090 | Center symmetry and the joint replica test

Finite spatial torus, SU(2), Wilson plaquette weight exp(β Re Tr U_p/2), β≥0. The arguments below distinguish conditional finite-dimensional algebra from the measure-theoretic claims. No priority or continuum claim.

## 1084. Verification ledger

Run sh CheckWilson1090.sh in the extracted directory using the installed leanprover/lean4:v4.33.0-rc1. Run python3 WilsonSheets.py separately. The log records 45 theorem declarations across 13 independent Std files. Six use no axioms, one uses only propext and 38 use propext, Classical.choice and Quot.sound. No sorryAx. See the included previous note for the first 19 declarations.

| New file | Count | Verified scope |
|---|---:|---|
| WilsonReplica | 2 | Conditional finite product-weight sum identity over commutative rings |
| WilsonTelescope | 3 | Fixed and changing readings, rational telescoping |
| WilsonLayers | 2 | Abstract nested cancellation and finite layer expansion |
| WilsonLoops | 8 | Quaternion algebra, path transport and closed trace invariance over commutative rings |
| WilsonSchur | 5 | Finite weighted Young and row/column estimates |
| WilsonPhysical | 1 | Iteration from a scalar one-step bound |
| WilsonCenter | 5 | Equivariance, invariant projection, iteration, pair ratio and product estimate |

The files do not formalize the Wilson integral, the Hilbert-space realization, the full sheet estimate, the §1079 hypotheses, or the continuum limit. The Python test covers the sign expansion only. This ledger counts declarations, including helpers.

## 1085. An actual Wilson filtration

For direction d of spatial period L, let A be the number of links crossing a transverse section (the product of the other two periods). Let S_k multiply by −I every d-link from coordinate k to k+1. The spatial action is unchanged, since a spatial plaquette crosses a section zero or twice. The transformation preserves product Haar measure. Two parallel flips compose to a gauge transformation equal to −I in the slab between them and I elsewhere. Hence all L flips induce the same involution on physical functions. A trace winding once in d changes sign. A contractible loop is unchanged.

In temporal gauge the symmetric kernel has form K(U,V)=D(U) exp(β Σ_e U_e·V_e) D(V) with the spatial half-weight D. Simultaneous flips of U and V preserve K. Its strictly positive normalized Perron eigenfunction h is invariant by uniqueness. The same equivariance holds for the stationary transfer T with kernel K(U,V)h(V)/(λ h(U)) and invariant measure proportional to h² times Haar. Work on centered physical functions.

Project successively onto functions invariant under the first one, two, then three direction flips. These are nested conditional expectations onto orbit records, obtained by averaging the finite symmetry group. Append the zero projection on centered functions. Each projection commutes with T and all powers of T. Thus for Q_i=P_i−P_{i+1},

    Q_i T^n P_{i+1}=0.

All joint replica differences in §1081 vanish for these records. This is a symmetry decomposition, not a hierarchy of spatial resolutions. It leaves the diagonal gap problem intact.

## 1086. Reapply the estimate to the odd sector

Let f be odd under one direction flip. In the integral for Tf change V independently by any subset of the L parallel flips, averaging the resulting integrands. Put s_k=Σ_{e in section k} U_e·V_e. The sections are disjoint. The factors h(V), D(V) and all other temporal bonds are invariant. The odd signed average replaces the section exponentials by Π sinh(β s_k). The unsigned average for T|f| gives Π cosh(β s_k). Since |s_k|≤A,

    |Tf| ≤ tanh(βA)^L T|f|.

Stationary L² contraction gives the same factor on the odd-sector norm. For β>0 the corresponding rate is at least −L log tanh(βA). Every nontrivial center character has some odd direction. On growing cubes at fixed positive β this lower bound goes to zero, since L exp(−2βL²) tends to zero. This gives no uniform gap and no bound on the centered sector invariant under all flips. The kernel argument is analytical. WilsonCenter formalizes algebraic implications only.

## 1087. The changing-reading obstruction

For nested records write R_i(z)=‖P_i T^n z‖². Its finite conditional replica algebra is in WilsonReplica. With z_i=P_{i+1} f and last index m the exact sum is

    Σ [R_i(z_i)−R_{i+1}(z_i)]
    = R_0(z_0)−R_{m+1}(z_m) + Σ_{i=1}^m [R_i(z_i)−R_i(z_{i−1})].

Dropping the internal corrections is unjustified. Center projections give a control example where the left side is zero, even if the first term is large.

## 1088. A sufficient test inside the invariant sector

Within that sector choose genuinely spatial nested records, e.g. traces of a decreasing set of blocked contractible loops and their products, beginning with the full record and ending with constants. Put H=I−T^n and D_i=Q_i H Q_i on each layer. Assume D_i≥gI uniformly. For i<j bound the norm of D_i^{-1/2} Q_i H Q_j D_j^{-1/2} by w_ij, zero elsewhere. If every row and column sum is at most 1/4, the finite Schur bound gives normalized upper norm at most 1/4 by testing two unit vectors of layer norms. Section 1079 then gives H≥gI/2. For example w_ij≤2^{−(j−i)}/4 suffices at every depth. Establishing such bounds for actual spatial records remains open.

## 1089. Physical test and falsification

On any finite family of centered invariant loops, compare the Gram matrix of T^n f with the initial Gram matrix. A ratio above a proposed squared contraction falsifies it for that family. Passing on a finite span leaves the complement uncontrolled. A bound q<1 uniform on dense spans at n a→τ>0 would give rate at least −log(q)/(2τ) under the earlier reconstruction and convergence hypotheses. WilsonPhysical checks scalar iteration only.

## 1090. Next obligation

For two nested sets of spatial loops, estimate the changing-reading correction or the normalized cross-layer matrix, while bounding the two diagonal gaps independently. Test first on local center-even plaquettes and larger rectangles. A filtration chosen solely for zero leakage can leave the original unknown gap as one diagonal block. The odd-sector estimate does not remove that obstruction.
