# Yang–Mills 979–985 | From eight block histories to six pinned link updates

19 December 2026. Derivations for the Wilson measure in Draft 22, Appendix I.2–I.7, especially printed pp. 303 and 305. Use a stationary finite spatial torus, time-zero spatial slice X, full time exterior, and the positive vacuum-normalized transfer. Assume the local Wilson conditional laws at coupling β≥0 with plaquette factor exp(β Re Tr U_p/d). Spatial periods are multiples of 2b and at least 4b, b≥2. The derivative estimate recalled from §977 uses unit-coupling SU(2) only.

For a set D of links let H_D condition on all spacetime links outside D, and write e_D(f)=‖f−H_D f‖² for a real slice reading f lifted to the path. The six C_i partition time-zero spatial links by direction and parity of the transverse coordinate sum. No plaquette contains two links of one C_i. Define

    E₆(f)=Σ_i e_{C_i}(f),     γ₆=inf E₆(f).

For each of the eight spatial center parities c let D_c be the union of the Appendix I blocks centered at (0,bk) with k of parity c. A block includes links starting within distance b−1 in each of four coordinates. Same-color blocks have no shared plaquette, and their conditional law given the exterior factors. Put

    W₈(f)=Σ_c e_{D_c}(f),    P₈(f)=Σ_c P(c,f)²,    p₈=inf P₈(f).

Both infima use centered unit gauge-invariant slice readings. By I.2 and I.4, W₈≤P₈≤4W₈. The observation record here matters. The six pinned updates include all temporal neighbors in the record. The spatial-only loss U_i=E Var(f|X outside C_i) satisfies U_i≥e_{C_i} and can be larger.

## 979. Localization and the forward comparison

For k supporting links, the oscillation of the action terms touching them is at most 12βk, since each link has six incident plaquettes. Compare the full law to a reference with those terms removed. The reference makes the selected coordinates independent Haar variables independent of the remaining path. The density with respect to this probability lies between common constants l,u with u/l≤exp(12βk). Conditional mean-square error is an infimum over predictors, so each error under the actual law is at least l times its reference error. By product variance decomposition the reference errors for the eight erased subsets sum to at least the variance of any reading supported on those k links, since every link is covered. Its actual variance is at most u times the reference variance. Hence P₈(f)≥exp(−12βk) Var(f) on this class. No uniform support approximation is assumed.

For arbitrary f condition on the full complement of C_i. Its links are independent under this conditional law. Assign each link to one covering D_c, making a partition S_ic of C_i. Product variance decomposition at this fixed exterior gives

    e_{C_i}(f) ≤ Σ_c e_{S_ic}(f) ≤ W₈(f).

The second inequality uses S_ic contained in D_c and monotonicity of conditional error. Thus E₆≤6W₈. No commutation across different block colors is needed.

## 980. A product-stable sufficient condition after removing pins

At fixed spatial remainder R let ν_R be the actual law of erased z and Y the next slice. Let G be the conditional covariance of the z-gradient of the log of the outgoing integrated factor given z,R. For h(z)=E[g(Y)|z,R], differentiation gives the covariance of g with this score as its gradient. By directional Cauchy, the gradient lies in the range of G and

    ∇hᵀ G† ∇h ≤ Var(g(Y)|z,R).

A sufficient estimate is Var_{ν_R} h ≤ C ∫∇hᵀ G†∇h dν_R for these conditional means. It gives squared maximal correlation between z and Y at most C/(1+C) by total variance, and the same upper bound between the neighboring slices by their conditional independence given the full slice. For independent copies the estimate for all such means tensorizes by product variance decomposition applied to one coordinate at a time with the other input coordinates fixed. Their score matrices are block diagonal. In §977 the gradient bound per link controls each diagonal score block. It gives no uniform operator bound for the whole covariance, and the product spatial reference of §972 is generally different from ν_R.

## 981. Effective energy diagnostic

More generally for a strip slice let C_± f=E[f(X_j)|X_{j±1}], K=2I−C_-*C_-−C_+*C_+, and Q=I−E[·|R] on centered slice functions. The best extended constant in ‖Qf‖²≤M⟨f,Kf⟩ is

    M=lim_{s↓0} ‖Q(K+sI)⁻¹Q‖.

Substitute (K+sI)^{1/2}f into the regularized quotient and take the squared operator norm, then take the monotone limit of the suprema. For the §978 posterior p_j, testing the two predictions with p_{j−1}, p_{j+1} bounds its energy by d_{j−1}+d_j. Summing gives Σ V_j≤2 sup_j M_j δ. Inverting QKQ in isolation can miss cancellation with retained readings. Also K in stationarity equals 2(I−T²) for reversible T. Bounding its entire inverse uniformly would already require a transfer gap.

## 982. Direct physical comparison and a check on the spatial-only route

For a centered unit physical eigenfunction with one-step eigenvalue s=exp(−E)>0 the two neighbors' sum has variance 2(1+s²) and covariance 2s with f. Both neighbors are visible to each pinned color. Thus each e_{C_i}≤(1−s²)/(1+s²)=tanh E. Taking the spectral infimum gives

    Δ ≥ artanh(γ₆/6).

For an optional stronger test write g_i=f−H_{C_i} f, G_ij=⟨g_i,g_j⟩, z_i=e_{C_i}. Each residual is orthogonal to every neighbor prediction and ⟨f,g_i⟩=z_i. Projection onto their span gives max_i e_{C_i}≤zᵀG†z≤tanh E for an eigenfunction. The infimum of the middle expression over all tests is another sufficient lower bound on tanh Δ.

Separately, if the neighboring slices have conditional maximal correlation ≤ρ given the spatial remainder of each C_i, let U_i be as above. Predict f on the next slice from the previous slice and R. By Markov and the eigenrelation this is prediction of s f(X) from the same data. Its explained conditional variance is ≥s²[U_i−(1−s²)] by using s times the preceding reading to predict f(X). It is ≤ρ²[s² U_i+1−s²] by total variance. Hence s²(1−ρ²)U_i≤(1−s²)(s²+ρ²). This also implies the weaker planned bound with 1+s²ρ² on the right. These estimates require different inputs from γ₆.

## 983. Merging dependent pairs

For paired records (X₁,Y₁),(X₂,Y₂) let H=(X₁,Y₁). Suppose the first pair has maximal correlation ≤r₁ and the second given H has maximal correlation ≤r₂ uniformly. Bound the correlations of X₂ with Y₁ given X₁ by a and Y₂ with X₁ given Y₁ by d. Split a centered reading of (X₁,X₂) into its X₁ prediction and residual, and similarly on the other side. The residual projections onto H have norms at most a,d times the respective residual norms by the conditional correlation inequalities. The remaining residuals cost r₂ by conditional Cauchy. This bounds the parent correlation by the operator norm of

    [ r₁      d      ]
    [ a       r₂+ad  ]

and hence by max(r₁,r₂)+max(a,d)+ad. For independent pairs the extra costs vanish. For a hierarchy one sums the extra costs along a worst branch. Using this after partial revelation requires new bounds on a,d at each merge. The eight overlapping block covers are not automatically eight independent input pairs.

## 984. Common-mode stress test

For a hidden fair sign S let X_i=Sξ_i and Y_i=Sη_i with all noises independent signs of mean a in (0,1), independent of S. Each binary pair has maximal correlation a², while the two sums have correlation ka²/[1+(k−1)a²] tending to one. Conditional independence given hidden data therefore does not justify multiplication or tensorization after those data are integrated. This is a positive toy law, not a Wilson counterexample. The full exterior in the following argument stays fixed until the conditional bound has been proved.

## 985. Reverse comparison via simultaneous updates

Let n=2b−1, N_b=9n³+6n², and K_b=exp(2β N_b). We claim

    γ₆/6 ≤ p₈ ≤ 32 K_b γ₆.

Only the reverse direction remains. Fix c and condition on the entire exterior of D_c. Index its independent blocks by j. In block j let Z_j be the spatial links starting at time zero and Y_j all other internal links. Delete only the plaquette terms touching Z_j. For each spatial plane the starting sites of the affected plaquettes form the union of the cube and its two single-axis backward shifts, giving n³+2n². Each of three temporal planes gives 2n³. This gives N_b, also valid as an upper bound near periodic boundaries. The local density relative to Haar on Z_j times the remaining normalized Y_j law lies in [l_j,u_j] with u_j/l_j≤K_b.

Let A_ji be the positive contraction on the actual Z_j marginal obtained by lifting a reading to the block, conditioning on all internal variables except Z_j∩C_i, then projecting back to Z_j. It fixes constants. Its energy is exactly the corresponding conditional error averaged within this block. As in §979, reference product variance decomposition over the six link sets and the single-block density comparison give

    Σ_i (I−A_ji) ≥ K_b⁻¹ I   on centered block readings.

The important step is to use this estimate before taking products. On all active time-zero links, conditioning on the full complement of D_c∩C_i and projecting back has operator ⊗_j A_ji by conditional block independence. Decompose the product space orthogonally according to the subset of blocks using centered factors, with constants elsewhere. All six tensor operators preserve every such summand. On a nonconstant summand choose any one active block j. For every i, positivity and contractivity give

    I−⊗_h A_hi ≥ (I−A_ji)⊗I_rest.

Sum over i and apply the single-block bound on that active factor. No factor depending on the number of blocks appears. Restoring the exterior by expectation yields

    e_{D_c}(f) ≤ K_b Σ_i e_{D_c∩C_i}(f) ≤ K_b E₆(f).

Sum over eight colors and use P₈≤4W₈, then take infima. This proves the claimed comparison. The direct gap estimate in §982 avoids paying K_b if γ₆ itself can be bounded below.

### What remains

For fixed b and β the two positivity questions are equivalent uniformly over compatible spatial volumes. K_b deteriorates rapidly with b and β, so this comparison cannot transport an arbitrary continuum-scale uniform lower bound in both directions. Neither positivity statement is proved. In particular, conditioning on individual color exteriors makes each update simple while the six different exteriors may preserve a common approximate signal.

A next concrete test is the centered norm of the six-step sweep of compressed pinned updates on physical slice readings. With A_i=J*H_{C_i}J for slice lift J and S=A₆⋯A₁, §953 gives 1−‖S‖²≤4γ₆ on the centered physical space (gauge equivariance preserves that space). A uniform strict sweep contraction would suffice. Merely restating this norm goal supplies no lower bound. The unresolved input is a quantitative estimate of information retained across different exteriors.

Wilson-979-985.py checks the incidence count at b=2,3,4, tests 240 synchronized comparisons with two finite hidden-variable blocks using rational arithmetic, and checks 50 regression and common-sign cases. The checks do not formally verify the Wilson theorem or the continuum problem.
