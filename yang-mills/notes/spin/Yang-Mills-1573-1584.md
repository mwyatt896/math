# Yang–Mills §§1573–1584 | Weighted locality and the remaining spin window

## Combined result

Branch D proves the depth-independent d/4 criterion with weighted locality and verifies the locality inequality on the polynomial Wilson spin Gram. B gives an independent energy floor outside a bulk spin window, including networks with extensive occupation but too many small labels. C shows why the surviving space is large even when nearly every individual label is on the scale √β. These are paper arguments pending independent review.

The two conclusions do not automatically close the induction. For ε,L fixed, let P be the union in B with at least εn outliers, and λ the chosen matrix norm. Put b=exp(−LV). Then ‖PGP‖≤bλ, so every lifted pivot in any initial subdivision of P is ≥1−b. The §1560 induced-metric estimate gives

    (1−b)s/(1−b+s) ≤ g ≤ s

where s is the centered gap of the remaining Schur energy relative to the induced metric. Thus when b≤1/2 and s≤1, g≥s/3, independently of the number of removals. Alternatively interchanging the Gram factors as in §1526 bounds the difference in normalized gaps between G and its ordinary retained compression by b. These two reductions use different metrics. The former needs no relation between b and lattice spacing. Neither proves s is bounded below on the physical scale.

For a width feasibility check take the total label over all links, with n spatial plaquettes on the periodic cubic lattice. For the ordinary §1507 temporal Taylor cutoff m=ceil(2(e−1)βn+log(1/δ)), this grade ranges from zero to at most m. At δ=exp(−1) and βn≥1 the sufficient width in D is larger than m for every 0<d≤1. Increasing the cutoff alone may add only already suppressed sectors. Thus a valid weighted estimate can have no useful intermediate blocks for the proposed ordering. It is not an impossibility result for other orderings.

## Supplemental paper estimate | Localizing a magnetic coordinate

An alternative works with the finite Taylor Gram before imposing gauge invariance. This gives a sharper scale for one kind of coordinate, at the price of having to account for additional sectors. Let D₀ be the ungauged temporal Taylor convolution, W the shifted spatial Taylor weight, G=D₀^(1/2) W D₀^(1/2). Use the temporal feature span. The full top λ is a physical eigenvalue: the equivalent spatial sandwich has a strictly positive kernel commuting with the gauge group and the global center flips. Its unique positive leading state is invariant. All claims below are for the truncated operator.

Rotate a chosen link subset by left multiplication by a fixed unit-speed circle in SU(2) on each selected link, simultaneously. Write U_t for this action, N for its integer frequency and P for the number of touched spatial plaquettes. The temporal convolution commutes with the rotations. With H=Id−G/λ we have

    (U_t H U_t* + U_−t H U_−t*)/2 ≤ H + 8βP t² Id.

Indeed write W=∑_{j=0}^l z^j/j! where z=β∑(1+t_p)≥0. Under rotation each touched trace has second derivative bounded by 16 by differentiating at most four unit factors twice. The second derivative of W as a function of the angle is ≥−16βP W, since the squared first derivative term is nonnegative and the shorter Taylor sum is ≤W. After the temporal sandwich and normalization the lower bound becomes −16βP Id for the rotated normalized Gram. Symmetric Taylor integration proves the claim.

For integer M≥1 set u_j=√(2/(M+1))sin(πj/(M+1)) for 1≤j≤M and zero otherwise. Use windows F_k=u_(N−k) by spectral calculus for every integer k. Then ∑ F_k²=Id and

    ∑ F_k H F_k ≤ H + 2π⁴ βP/(M+1)² Id.

To see this, the left hand side is the rotation average with probability density |∑ u_j exp(ijt)|² against normalized circle measure. Compare matrix entries between frequencies. The density is even, and the integral of 2−2cos t is the sum of squared first differences of u, equal to 2−2cos(π/(M+1)). On [−π,π], t²≤π²(2−2cos t)/4. This proves the displayed error without a volume factor beyond P.

For example let Ω be the normalized vacuum. If every window satisfies ⟨y,Hy⟩≥d(‖y‖²−|⟨Ω,y⟩|²) on the image of centered physical states, and the sum of |⟨Ω,F_k f⟩|² is ≤ξ‖f‖² there, then the physical gap is ≥d(1−ξ)−2π⁴βP/(M+1)². The localization loss is at most d/2 at widths M+1≥2π²√(βP/d). These windows act on signed magnetic weights, not on gauge-invariant total spins. They can leave the physical sector. The local inequality and vacuum leakage control remain hypotheses.

## Exact larger-geometry diagnostics

Larger.py reuses §1548's degree-four total spatial and temporal Taylor matrices at β=1. The coordinates are the constant label and p face characters. The constant diagonal is a, the common face row sum is h and the squared constant-to-face entry is b². All off-diagonals are positive, so each graph has diameter one. Dropping all off-diagonals costs at most (√(p b²)+h−G_face,face)/a in relative operator norm by separating the star and the regular face block. The code rounds the radical upward with integer arithmetic. The entire face block has pivot lower bound 1−h/a. Both results concern this low cutoff alone.

| Spatial geometry | Rank | Relative norm loss upper bound |
|---|---:|---:|
| Three-face chain | 4 | 0.001474 |
| Planar 2 by 2 | 5 | 0.001073 |
| Cube | 7 | 0.001021 |
| Periodic 8 by 8 by 8 | 1537 | 0.000000006604 |

The strong apparent diagonal dominance at fixed tiny total cutoff on growing lattices has no physical scaling interpretation. The open-pair experiments in F use per-factor cutoffs instead. The untruncated gaps are not enclosed by these experiments.

## Verification boundary

Window1584 verifies scalar inequalities only. D1584 and E1584 check selected branch implications. See backfill.csv. No complete operator-level verification or uniform continuum bound is claimed.


# §§1573–1574 | An exact one-plaquette pencil and its conditioning obstruction

## §1573. Sparse symmetric linearization

Use §1525 with n links, N spatial plaquettes, temporal cutoff m and spatial cutoff l. Divide D by the exact unprojected temporal constant eigenvalue, and multiply W_l by exp(−2Nβ). This common normalization leaves eigenvalue ratios unchanged. Let b₀≥b₁ be the resulting leading eigenvalues. With Haar-orthonormal spin coordinates and the spatial multiplier

    T = (1/(2N)) ∑_p (1+t_p),     0≤T≤Id,

compress T to total label ≤m+4l. Let B embed original coordinates into this larger sector after multiplying by the normalized diagonal √D. It is a contraction by temporal Taylor positivity. Then

    G = B* ∑_{j=0}^l a_j T^j B,      a_j = exp(−2Nβ) (2Nβ)^j / j!.

Compression is exact in this expression since each multiplication changes total label by at most four. T acts by a sum of single-plaquette transitions, changing only labels and vertex couplings incident to the chosen plaquette in local intertwiner bases. Gauge and center constraints are preserved.

Put r=1+floor(l/2). Use r copies y_i of the enlarged space, 0≤i<r, and define

    (Ry)_0=y_0,   (Ry)_i=y_i−T y_(i−1),   Jx=(Bx,0,...,0).
    M_ii=a_(2i) Id,   M_(i,i+1)=M_(i+1,i)=a_(2i+1) Id / 2,

with absent entries zero. Then y=R⁻¹Jx has entries T^i Bx, and y*My=x*Gx by splitting even and odd powers. The symmetric pencil

    P(t) = [ t Id   0   −J* ]
           [  0    −M    R* ]
           [ −J     R     0 ]

has Schur complement t Id−G on x. Its auxiliary block Q has exactly r times the enlarged dimension of each sign by shifting the multipliers to absorb −M. Thus the number of eigenvalues of G above t is the negative inertia of P(t) minus this known offset, including when t is itself an eigenvalue. Each graph edge changes total spin label by at most four. The coupling count per row may grow with lattice size and the intertwiner spaces, and the lift introduces many new coordinates.

## §1574. Quantitative price of a positive lift

Let g=1−b₁/b₀, assuming simple top and at least two physical states. The auxiliary inverse has blocks [0, R⁻¹; R⁻*, R⁻* M R⁻¹] and norm ≤r+r² since ‖R⁻¹‖≤r by the triangular recursion and ‖M‖≤1 by row sums. Write Lx=(x,y,z) with y=R⁻¹Jx and z=R⁻*My. Then P(t)Lx=((t Id−G)x,0,0). Each y_i has norm ≤‖x‖. Each z_i also does since ∑_j ‖(My)_j‖≤‖x‖ by ∑ a_j≤1 and the backward recursion. Hence ‖L‖²≤1+2r.

At t=b₀ the positive contraction H=P(b₀)²/16 has one vacuum and graph radius at most two in pencil steps. Indeed ‖P‖≤4 by the separate diagonal and off-diagonal norm bounds. Its smallest positive eigenvalue h satisfies

    1 / [16 ((1+2r)/(b₀ g)+r+r²)²] ≤ h ≤ (b₀ g)²/16.

For the lower bound, L(b₀ Id−G)†L* plus the embedded Q⁻¹ is a generalized inverse by the Schur congruence. Compressing it off the kernel gives the Moore–Penrose inverse of P. For the upper bound test the two-dimensional space obtained by lifting the two leading eigenvectors, using ‖Lx‖≥‖x‖. In particular graph sparsity alone gives no useful physical gap conversion.

In fact b₀≤q^M₀ for an absolute q<1 at β≥1, with M₀ the number of link-disjoint spatial squares selected (order V). To see this, the normalized spatial weight is ≤W=exp(−β∑(1−t_p)), and the temporal multiplier is dominated in positive order by exact normalized temporal convolution. Swap factors and enlarge to the full ungauged Haar space to bound b₀ by the top eigenvalue of √W K √W, with K the product of single-link probability kernels proportional to exp(β x·y). This operator is similar to K W at fixed finite volume. Its spectral radius is at most the maximum row integral since nonzero eigenfunctions are continuous. Conditional on the initial slice, final links are independent under K. Freeze three edges of one square. The last link has density ≤C β^(3/2) by integrating on a cap of radius β^(−1/2), while the Haar mass where 1−t_p≤δ/β is ≤C'(δ/β)^(3/2). Fix δ>0 with CC'δ^(3/2)≤1/2. The expected single-square weight is ≤q=(1+exp(−δ))/2 uniformly. Multiply over disjoint squares and drop remaining weights. This is a penalty of the chosen linearization scale, not a bound on g.

Thus direct use of the squared pencil in §1572 can require exponential block width: the threshold d≤4h forces w≥1/√h. When m,l are polynomial in V and β fixed this exceeds the available total-label range. The exact indefinite inertia test survives and may be used without squaring. A metric or preconditioner retaining locality and relative spectral accuracy is still needed. Paper proof only.


# §§1575–1576 | A pivot floor outside a bulk spin window

Paper argument for finite three-dimensional periodic SU(2) Wilson slices, spatial periods ≥6, V vertices, n=3V links, β≥1. Use twice-spin labels j_e in the Haar-orthonormal network coordinates of §1525. Work in the physical sector containing the vacuum, optionally restricted to center-neutral inputs. Use either the exact spin Gram G or its §1514 truncation retaining at least half the leading eigenvalue by the two tolerance bounds. Write λ for the top eigenvalue of the chosen matrix.

For every 0<ε<1 and L>0 there are 0<c<1<C, depending only on ε,L, such that the projection P onto networks having at least εn links outside

    c √β ≤ j_e+1 ≤ C √β

satisfies

    ‖P G P‖ / λ ≤ exp(−LV).

This includes dense networks with small but nonzero labels on many links, a family invisible to a support-only test. At small β the lower exclusion can be empty. The constants from the proof are crude. This is a statement about a compression, not an eigenvalue separation inside the window.

## §1575. Too many small labels

Use unshifted conventions as in §1537. Normalize the spatial multiplier to W=exp(−β∑(1−t_p)), t_p the normalized trace, and the temporal Haar convolution D to have constant eigenvalue one before gauge projection. Then 0≤D≤Id, with diagonal multipliers in the spin coordinates. The Gram is D^(1/2) W D^(1/2). For truncations use the same common scalar normalization. The truncated temporal factors are diagonal contractions by Taylor positivity, and the truncated spatial weight is between zero and W.

First λ≥exp(−C₀V) for an absolute C₀, including the indicated truncations. On the ungauged transfer W^(1/2) D W^(1/2) before averaging connectors, use the normalized indicator of all links within round distance β^(−1/2) of the identity. Each one-link Haar ball has mass ≥c₀ β^(−3/2) with absolute c₀>0 by radial integration. Each plaquette holonomy is within 4β^(−1/2) of identity on this support, so W≥exp(−24V). For any two configurations there the temporal density per link is ≥exp(−2)/Z_β where

    Z_β=∫exp(−β(1−Re u)) du ≤ C₁ β^(−3/2).

The last estimate follows from sin²r≤r² and 1−cos r≥2r²/π² for r in [0,π]. The Rayleigh quotient is at least exp(−24V)(c₀ exp(−2)/C₁)^n. The indicator need not be invariant. Strict positivity gives a unique positive leading eigenfunction invariant under simultaneous gauge transformations and center flips, so the unrestricted norm equals the physical norm. The invariant transfer equals the connector average there. The exact physical Gram has the same norm by exchanging the factors. Lose at most two by §1514 and absorb it into C₀.

For a fixed set I of pairwise non-cofacial links impose j_e+1≤c√β on I. Every vector f there is of harmonic degree ≤d=floor(c√β)−1 in each selected link, also after applying the temporal square root. For d<0 the sector vanishes. Otherwise, holding all other variables fixed, a polynomial h of these coordinate degrees obeys

    sup_I |h|² ≤ (∑_{j=0}^d (j+1)²)^|I| ∫ |h|² dx_I

by the tensor product harmonic addition identity. Keep one spatial plaquette incident on each selected edge and drop all remaining spatial factors, each ≤1. The kept plaquettes are distinct and each involves only its own selected link. Its conditional integral over that link is exactly Z_β by Haar invariance, even with the other links frozen. Apply the last display with h=D^(1/2)f, or the truncated analogue, and integrate the remaining variables. The result is

    ⟨f,Gf⟩ ≤ (C₁ c³)^|I| ‖f‖².

Every set of at least m=ceil(εn/2) small links has a non-cofacial subset of size ≥m/13 by the maximum degree twelve of the spatial plaquette adjacency graph. Group bad network basis vectors by one such witness using a deterministic tie break. The groups are orthogonal before G^(1/2). The triangle inequality after G^(1/2) and scalar Cauchy bound the total compression norm by the sum of group bounds. There are at most 2^n choices. For C₁ c³<1 this yields the relative cost

    exp(C₀ V) 2^n (C₁ c³)^(ε n/26).

Choose c sufficiently small to make this ≤exp(−LV)/2. This argument avoids fixing a global spanning tree.

## §1576. Upper tail, elimination and remaining family

For at least m links above the window, ∑ j_e ≥ ε n (C−1)√β /2. Use the §1536 imaginary-angle estimate with the same t=β^(−1/2) on all links. The normalized character multiplier bound a_j(t)≥exp(jt/2)/4 and β(cosh t−1)≤1 give a relative compression cost ≤

    2 exp{−n[ε(C−1)/4−log 4−1]}.

The factor two covers truncation. The exact estimate follows by the same exponential-kernel argument or fixed-volume convergence of the Taylor Gram forms on finite spin vectors and density. Increase C until this cost is ≤exp(−LV)/2. Assigning overlaps to one side and adding the two compression bounds proves the claim.

For H=Id−G/λ every vector on the discarded union has energy ≥(1−exp(−LV)) times its squared norm. Subdivide that union in any order and perform harmonic Schur elimination before removing other indices. Each resulting discarded lift still lies in the union, so its pivot in the induced metric has this same floor. This use of the union needs no graph separation. For a unit vector in the spectral window [τλ,λ] of G its squared P-component is ≤exp(−LV)/τ by positive order. The §1528 Schur comparison then controls deletion of the entire union. If a physical error o(a) is required one must choose L or the volume sequence accordingly and account separately for Taylor errors.

Neither the vacuum nor nearby excitations are distinguished by this argument. Both concentrate in a family carrying order-√β labels on most links, with potentially large multiplicities and many nearby states. A floor for the centered part of that family and geometric separation of further blocks remain open.


# §§1577–1578 | A two-sided spin window and a lower bound on terminal label complexity

Paper argument for the periodic spatial SU(2) Wilson system, periods ≥6, n=3V links. Work in the Haar spin Gram coordinates of §§1525 and 1537, exact or with the two Taylor truncations retaining at least half the exact top as in §1514. Take the gauge-invariant sector, optionally center neutral. Write j_e for twice the spin on link e, G for the Gram, b₀ for its norm and τ∈(0,1]. All mass statements refer to squared coordinate norms of any unit vector in the spectral window [τ b₀,b₀]. They do not distinguish the vacuum from a slow excitation.

## §1577. Trace bound with arbitrary chord lists

Normalize the spatial density as W=exp(−β∑(1−t_p)), and each ungauged temporal factor as exp(β(t−1))/z where z is its single-link Haar integral. Here t is normalized trace, and z denotes the integral of the unnormalized numerator. Then z is between absolute constant multiples of β^(−3/2) for β≥1 by the radial density proportional to sin²θ and 1−cos θ comparable to θ² on [0,π].

In this normalization b₀≥exp(−C V) for an absolute C. Indeed, before temporal gauge projection take a normalized indicator of the product of n balls of radius 1/√β about identity. On the balls, the spatial weight at either endpoint is ≥exp(−CV) by the triangle inequality on each plaquette. Each temporal factor is ≥exp(−2)/z, and each ball has Haar mass ≥c β^(−3/2). The resulting Rayleigh quotient is ≥exp(−CV). The strictly positive continuous ungauged transfer has a simple positive top state fixed by simultaneous vertex symmetries and by spatial center flips. Hence its top is the physical top even though the trial did not have those symmetries. The exact Gram has the same top by exchanging the two factors of the positive sandwich. For the truncated case absorb the factor two into C.

Also Z=∫W≤z^(2V−2) by dropping all but the triangular set of 2V−2 plaquettes in §1538. Their independent Haar holonomies follow by introducing each remaining link with its own plaquette after a tree and one free wrap link per direction.

Write r_j for the normalized one-link temporal eigenvalue. For β≥1,

    ∑ (j+1)² r_j = 1/z,       sup_j (j+1)² r_j ≤ C β.

The sum is the diagonal kernel. For the supremum, the character formula gives (j+1)²r_j as (j+1) times the sine Fourier integral of h(θ)=sin θ exp[β(cos θ−1)] at frequency j+1, multiplied by 2/(πz). Integration by parts removes the frequency. The variation of h is at most twice its maximum, O(β^(−1/2)), since h vanishes at both endpoints and is unimodal by the derivative cos θ−β sin²θ. This proves the bound. The normalized multipliers lie in [0,1].

For any spanning tree there are 2V+1 chords. For a product of prescribed allowed label sets L_e on these chords, let P denote the corresponding coordinate projection, allowing arbitrary tree labels. Then

    ‖PGP‖/b₀ ≤ tr(PGP)/b₀
      ≤ exp(C V) β^(9/2) ∏_{chords e} min(1, C |L_e| /√β).             (1)

To see this, gauge fix the tree to identity. Haar on chords remains product Haar. For fixed chord labels the spin networks, including all choices of tree labels and intertwiners, restrict to an orthonormal family inside the indicated product harmonic space on chords. Their pointwise sum of squares is at most its constant diagonal kernel ∏(j_e+1)². Drop the temporal factors on tree links, integrate against W and sum the chord labels. The truncated diagonal is bounded by the exact diagonal by temporal Taylor positivity in each harmonic sector and pointwise spatial domination. Now use the estimates for Z, b₀ and the multipliers, leaving z⁻³≤Cβ^(9/2). For a projected sector with norm ratio ξ the squared mass is ≤ξ/τ by G≥τ b₀ times the high spectral projector.

In particular even one exact array of chord labels, with all intertwiners and all tree labels allowed, captures squared mass at most

    exp(CV) β^(4−V)/τ.

Thus a coordinate list capturing half the mass requires at least (τ/2) exp(−CV) β^(V−4) distinct chord arrays. This is a limitation on pruning in this basis only. It does not preclude short tensor descriptions or linear combinations.

## §1578. Most labels have order √β, but no narrow prediction suffices

Fix 0<ε<1 and R>0. There exist c>0, B<∞ and β₀, depending only on ε,R, such that for β≥β₀ and V≥log β, the squared mass outside the following sector is at most exp(−RV)/τ:

    all but at most εV links have c√β ≤ j_e ≤ B√β.

More strongly, for any lists of at most c√β labels fixed separately at each link, at most εV links can match their lists except on a sector of the same small mass. The lists may be centered on an arbitrarily chosen spin array. They must be fixed before examining each candidate array.

For the lower-side assertion take any m=ceil(εV/2) marked links. Choose the tree to contain a spanning forest of the unmarked graph. If that graph has k>1 components then 6k≤2m since each proper nonempty vertex subset has at least six boundary edges. Indeed each direction with a mixed coordinate line contributes at least two edges, and any direction without a mixed line replicates those contributions along its period. Thus the tree consumes k−1 marked links, leaving at least 2m/3 marked chords. The same conclusion holds for k=1. Apply (1) on those chords and sum over at most 2^(3V) marked sets. Since β^(9/2)≤exp(9V/2), a sufficiently small list coefficient makes this ≤exp(−(R+2)V) before dividing by τ. Taking all labels below c√β is included after halving c and increasing β₀.

For the upper side use the adaptive spin cost estimate in §1536. On m links above B√β, the sum of I_β(j_e) is at least m B²/32 when β≥B², by monotonicity. The norm bound relative to the exact top for this whole sector is ≤exp(3V log 32−m B²/32). The exact version follows by taking Taylor cutoffs to infinity on the spatial sandwich, where each positive sum of the selected temporal harmonics converges monotonically, then using the bounded spatial weights. The truncated norm relative to its own top costs at most an extra factor two. Take B large. Union bounds on squared coordinate mass give the conclusion. Alternatively the same proof uses the single rotation estimate of §1536 on each marked set with t=B/(4√β), for which t j_e/2−β(cosh t−1)≥B²/16, and pays the marked-set count explicitly.

### Implication for elimination

The union of the two bad sectors has small compressed norm by summing their positive contributions on the spatial sandwich. It can be discarded in §1528 with that single cost. For H=Id−G/b₀, each prefix in these bad coordinates has energy floor at least 1−exp(−RV). The surviving middle region is broad in both occupation and label. This conclusion does not imply any gap inside it. A useful next restriction would need correlations among labels or a different basis, rather than a small predetermined list per link.


# §§1579–1580 | Weighted locality without a hard interaction radius

## §1579. A depth-independent criterion with exponentially weighted blocks

Keep the energy matrix H, prefix Q_j, lift spaces V_j,Z_j and common pivot floor d of the §1572 combined result, including the centered terminal floor. Thus 0≤H≤Id and the lifts minimize energy at fixed later coordinates. Write Re B=(B+B*)/2. In place of graph separation impose the following test for each j from 2 to N+1, including the terminal lift.

Take a diagonal nonnegative distance r_j vanishing off Q_(j−1), a parameter t>0 and E=exp(t r_j). Require

    ‖Re(E H E⁻¹)−H‖ ≤ d/16,
    t r_j ≥ (j−i−1) log 4 on Q_i,  i<j.

Then the centered gap of H is at least d/4 independently of depth. Parameters can vary by j. The norm controls all interactions at once, including a dense matrix of small entries.

Proof. As in §1572 induct on the prefix p, assuming H≥d/4 on every shorter prefix. Given y in Z_j with j≤p, put z=(E−Id)y in Q_(j−1). Because Hy vanishes there,

    ⟨z,H z⟩ = ⟨Ey,H Ey⟩−⟨y,H y⟩
              = ⟨Ey,[H−Re(E H E⁻¹)]Ey⟩.

The first equality follows by expanding Ey=y+z. Thus (d/4)‖z‖²≤(d/16)(‖y‖+‖z‖)², giving ‖z‖≤‖y‖. At lag j−i≥2 put m=j−i−1. Then ‖Proj_(Q_i)y‖≤‖y‖/(4^m−1). Unit lifts have overlap at most one for nearest neighbors, and the full Gram majorant has row sums at most

    3 + 2 ∑_{m≥1} 1/(4^m−1) ≤ 3 + (8/3) ∑_{m≥1} 4^(−m) < 4.

Apply the finite row argument of Depth1572 to the lift norms. Exact energy orthogonality and the common pivot floor give H≥d/4 on Q_p. The base case is the first pivot. The same argument adding the last centered lift proves the gap, since removing a vacuum component from the sum only decreases the norm.

## §1580. A Wilson weighted estimate independent of the global Taylor cutoff

For the §1525 finite spin Gram G with the total spatial Taylor cutoff l, take H=Id−G/‖G‖. Select a link subset I and an integer grade h on labels satisfying

    |h(j)−h(j')| ≤ ∑_{e in I}|j_e−j'_e|.

For example use total twice-spin on I. Let P be the number of spatial plaquettes touching I, b=max(2,ceil(2(e−1)βP)), with e here the exponential constant. Order blocks by increasing h, retaining the last interval. Use consecutive intervals of integer width at least

    w = ceil(64 b log(4)/√d).

For a boundary at the first grade a_j of block j put r_j=max(0,a_j−h). Then the weighted test above holds for t=√d/(64 b) regardless of l. For holes in the grade range keep the prescribed boundary values. Only full-width intervening intervals are necessary.

Proof. Write G=D^(1/2) W_l D^(1/2) on the spin space, with the compression of multiplication by the shifted spatial polynomial understood. Expand W_l in nonnegative monomials of β(1+t_p), t_p the normalized trace. Group by the sum q of powers on the P touching plaquettes. Group k covers kb≤q<(k+1)b, k≥0. Every group yields a positive operator G_k. At any fixed spatial configuration, the fraction of W_l with q≥kb is a Poisson upper tail for the touching variables conditioned on the total count ≤l. Conditioning can only decrease the tail because the probability that the remaining independent counts fit is decreasing in q. The unconditional mean is ≤2βP. The exponential moment at 1 gives

    ‖G_0‖≤‖G‖,       ‖G_k‖≤exp(−(k−1)b)‖G‖   (k≥1).

For a slightly stronger bound and the constants below use instead the moment at 1 with group width 2b, i.e. regroup as 2kb≤q<2(k+1)b. This gives ‖G_k‖≤exp(−kb)‖G‖ for all k. The bandwidth of the regrouped term in r_j is at most B_k=8(k+1)b since each plaquette insertion changes at most four labels by at most one apiece. This uses the link harmonic product selection rule. All compressions respect the label grading.

For a Hermitian matrix M of integer r-bandwidth B,

    ‖Re(exp(tr)M exp(−tr))−M‖ ≤ (cosh(Bt)−1) ‖M‖.

Here tr means t times the diagonal r. To verify, test the even part of the unitary conjugation exp(iθr) M exp(−iθr) on unit vectors. This gives a real polynomial p(cos θ) of degree ≤B bounded by ‖M‖ on [−1,1]. At x≥1, |p(x)−p(1)|≤‖M‖(T_B(x)−1) with Chebyshev polynomial T_B. Indeed the cardinal polynomials at nodes cos(kπ/B) have alternating signs outside the interval and the first is ≥1. Subtracting evaluation at 1 preserves these signs. Their absolute sum after subtraction equals T_B(x)−1 by interpolation. Degree zero is immediate. Continue to θ=it and take the supremum.

Now B_k t=(k+1)√d/8. Since cosh u−1≤u² exp(u)/2 for u≥0, the weighted norm difference for H is at most

    (d/128) ∑_{k≥0} (k+1)² exp(−kb+(k+1)/8) ≤ 6d/128 < d/16.

Indeed exp(1/8)≤2 and exp(−b+1/8)≤1/4, giving a sum ≤2(1+1/4)/(1−1/4)³<6. This argument controls the relative cost directly without estimating a vacuum eigenvalue or introducing auxiliary sites.

This certificate can be vacuous. For fixed I the width still scales as (1+βP)/√d, potentially exceeding the available grade range after efficient spin truncation. Choosing I large also increases the required width. The result controls grade locality only. It supplies neither a Wilson pivot floor nor a terminal gap. Charge truncation errors separately as in §1514. The operator proofs remain on paper. D1584.lean checks the scalar weighted absorption, geometric leakage conversion, row arithmetic and final shell inequality (equivalently with twice the sum divided by 256).


# §§1581–1582 | A four-slice contrast at physical stride

## §1581. Two nonzero Fourier tests without a long time sum

Work in the stationary finite spatial SU(2) Wilson law of §1507 with positive normalized transfer A. For integer k≥1, read a real observable f on four slices at times 0,k,2k,3k. Put

    S_ω(f) = ¼ E |∑_{j=0}³ exp(iωj) f(X_{jk})|²,    ω=π/2 or π.

Both tests annihilate the mean and are orthogonal to every function invariant under time translation by k, since its four pairings with f are identical. They are finite-window tests, not pure momentum eigenvectors on the whole spacetime process. No identification between time 0 and time 4k is imposed.

Set L=A^k. Summing the stationary correlations at each separation gives

    S_{π/2}(f) = ⟨f,(Id−L²)f⟩,
    S_π(f) = ⟨f,(Id−L) w(L) f⟩,   w(y)=1−y/2+y²/2 ∈ [7/8,1],
    2S_π(f)−S_{π/2}(f) = ⟨f,(Id−L)³ f⟩.

Equivalently, with Δ_j=f(X_{jk})−f(X_{(j+1)k}), the last expression equals E[Δ₀(Δ₂−Δ₁)]. Thus the test measures a signed difference of two increment covariances. In the finite §1507 dictionary it is a comparison of two positive semidefinite Gram matrices. Both are formed from equal-time and three lagged stationary moments. Write η for any verified margin in (0,1] such that

    S_{π/2}(f) ≤ (2−η) S_π(f)

on every linear combination of dictionary readings. Constants require no inversion. Positivity alone gives η=0. If 1−λ≥c a for the largest centered eigenvalue λ, and k=ceil(T/a) at fixed T>0, a margin (1−exp(−cT))² works on the whole centered space by spectral calculus.

## §1582. A fixed margin is also sufficient with the relative dictionary error

Use the §1569 setup with spectral window [exp(−aE),1] for fixed E>0, Taylor tolerance δ∈(0,1), and κ=δ²exp(2aE)/(4(1−δ)). Suppose κ(1−exp(−2aE))≤1/2. If λ is in the window and λ^k≥1/2, then the criterion implies

    k²(1−λ)² ≥ 7η/8 − 8κ/k.

Indeed project a unit λ-mode v onto the centered rational dictionary and call the result f. Put m=‖f‖², e=1−m. Then e≤κ(1−λ²) by §1507, m≥1/2, f=mv+h, h perpendicular to v and ‖h‖²=me. Let z=1−λ^k>0. The signed difference of the two tests dominates η S_π. On the left the h contribution is at most me, and on the right discard the nonnegative h contribution. Dividing by m yields

    η w(λ^k) m z ≤ m z³+e.

Since z≥k(1−λ)λ^k≥k(1−λ)/2, one has e≤4κ z/k. Dividing by m z gives the claimed bound using z≤k(1−λ). If λ is outside the window or λ^k<1/2, the respective alternatives are 1−λ>1−exp(−aE) or 1−λ>1/(2k).

For k=ceil(T/a), fixed δ and a uniform positive η, the leakage cost vanishes linearly in a. Hence an order-a transfer gap and the existence of a fixed contrast margin on this family of dictionaries are equivalent asymptotically. A finite-window contrast has removed the unknown frequency-dependent auxiliary variance constant only by replacing it with a separate physical correlation comparison. This is a reduction, with no independent Wilson margin yet. Near-unit modes force the margin to vanish if k(1−λ) tends to zero. Any experiment restricted to a proper subspace may miss these modes.

E1584.lean verifies the scalar contrast identity, weight bounds, projected-edge arithmetic and stride inequality. The spectral decomposition, dictionary projection and Wilson estimates are paper arguments. No upstream rebuild was run.


# §§1583–1584 | Exact graph diameters and effective bandwidth

## §1583. An obstruction at every spin cutoff of an open pair

Use the Wilson open spatial square and shared-edge pair from §§1535 and 1547. Each temporal or spatial factor is approximated using the degree-l Taylor polynomial in β(1+t), β>0. Keep twice-spin labels through d≤l. The interaction graph joins distinct coordinates of the symmetric spin Gram with nonzero entries. Its zero-label coordinate means the constant Haar function, not the dressed vacuum.

The single-square graph is complete when l≥d. The product of two characters U_i and U_j contains U_|i−j|, and every coefficient through l of the spatial weight in this character basis is positive.

For the adjacent pair the zero-label coordinate connects to every other coordinate, so the diameter is at most two. Here is an argument including all intertwiner choices for this graph. Let X,Y,Z be the three independent Haar path products (lengths 3,3,1). The spatial product weight has positive coefficients on

    U_p(X Z⁻¹) U_q(Y Z⁻¹),     0≤p,q≤l,

with character notation for group arguments. Projection to path labels (p,q,r) picks out only this term by orthogonality in X,Y. Rewrite the character product as the trace of (D_p(X)⊗D_q(Y)) (D_p⊗D_q)(Z⁻¹). The r summand inserts the invariant projection onto the r subrepresentation of the diagonal action on the tensor product. Integrating its squared modulus over X,Y gives (r+1)/((p+1)(q+1)) by Schur orthogonality since the second factor restricted to that summand is unitary of dimension r+1. This is positive for every admissible r. The invariant triple space has dimension one, and all retained temporal multipliers are positive. Hence every such coupling to the constant is nonzero, also for untruncated exponential weights.

Since w≥2 in §1572, three or more nonempty discarded stages would require distance strictly greater than two from the first block to the complement of the first two. No ordering of these unmodified spin coordinates can achieve it. This does not address a changed basis, auxiliary coordinates, or small tails.

## §1584. Quantitative tests

Check.py reuses the exact moment and triple construction of §1547. In the normalized spin Gram G the entries are g_ij/√(D_i D_j) in the code's notation. Retain pairs whose largest label difference on any path is at most k. Sum absolute discarded entries in each row, rounding every radical upward by at most 10⁻¹⁸ by integer square root. The maximal sum bounds the discarded operator norm, also after division by the original leading eigenvalue since G₀₀=1. This is achieved at the cost of perturbing the matrix. A banded version need not stay positive or preserve the vacuum, so applying an energy theorem requires charging that perturbation.

For d=3, exact inertia bisection on g−tD encloses the two largest eigenvalues and the top b of the principal block excluding coordinate zero. Every lifted pivot from deleting only nonconstant coordinates at fixed original coordinate restrictions has energy ≥1−b/λ₀ in its induced metric, since its entire lift lies in the nonconstant coordinate span. The terminal space after all such deletions is one-dimensional, the vacuum. Diagnostic pivot minima use numerical elimination with the leading eigenvalue set to the midpoint of the enclosure. The two orderings sort the monomial triples by increasing total degree with lexicographic ties, and the reverse. Only the inertia floor is certified.

| Geometry | β | l | Truncated gap interval | Pivot floor | Minimum increasing / decreasing (diagnostic) | k at 0.001 |
|---|---:|---:|---|---:|---|---:|
| Single | 1 | 17 | [0.997049,0.997054] | 0.996279 | 0.99628 / 0.99628 | 1 |
| Adjacent | 1 | 17 | [0.997032,0.997037] | 0.995494 | 0.99628 / 0.99628 | 1 |
| Single | 2 | 22 | [0.978086,0.978091] | 0.951764 | 0.95199 / 0.95196 | 2 |
| Adjacent | 2 | 22 | [0.976856,0.976860] | 0.924832 | 0.95180 / 0.95188 | 3 |
| Single | 4 | 42 | [0.960883,0.960887] | 0.701443 | 0.71995 / 0.71094 | 3 |
| Adjacent | 4 | 42 | [0.954156,0.954159] | 0.503086 | 0.69952 / 0.67799 | 3 |

All twelve graphs checked were complete, including the 106-dimensional adjacent matrix at d=6, l=22, β=2. For this matrix the norm bounds on deleted jumps above 2, 3 and 4 are respectively 0.001813, 0.00004906 and 0.000000850 after rounding upward. Its effective bandwidth at tolerance 0.001 remains 3 across d=3,4,5,6. At d=3, β=4 the estimate for jumps above 2 grows to 0.138020. These are per-factor Taylor and spin truncation tests. The gap intervals here do not include truncation errors. Neither uniform bandwidth nor useful width for many elimination stages has been established. The graph argument remains a paper proof.


