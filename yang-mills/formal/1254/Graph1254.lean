import Endpoint1248
noncomputable section
set_option autoImplicit false
open scoped RealInnerProductSpace
open YangMills MeasureTheory WyattYM.Scale WyattColor.Erasure
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g) (N j : ℕ)

abbrev Reads (e : Field A N j) := AEStronglyMeasurable[record g (ends A N j)] e (law A N j)

theorem endpointSilent (e x : Field A N j) (c : Color) (h : A.Reads N j e) :
    ⟪e, loss A N j x c⟫ = 0 := by
  unfold loss cutoff WyattColor.History.last chain conditional
  dsimp only
  apply ortho
  refine AEStronglyMeasurable.mono (includeRecord (D:=ends A N j) ?_) h
  rintro l ⟨a,ha,eq⟩ k _ _ inside
  exact protects A N j k l.1 inside a ha eq

theorem projAdd {Ω : Type*} {m m₀ : MeasurableSpace Ω} {μ : Measure Ω}
    (le : m ≤ m₀) (e r : Lp ℝ 2 μ) (h : AEStronglyMeasurable[m] e μ)
    (hr : ∀ y : Lp ℝ 2 μ, AEStronglyMeasurable[m] y μ → ⟪y,r⟫ = 0) :
    (condExpL2 ℝ ℝ le (e+r)).val = e := by
  let p := condExpL2 ℝ ℝ le (e+r)
  have hp : AEStronglyMeasurable[m] p.val μ := aestronglyMeasurable_condExpL2 le _
  have hpe : AEStronglyMeasurable[m] (p.val-e) μ := (hp.sub h).congr (Lp.coeFn_sub p.val e).symm
  have o : ⟪p.val-e,e+r-p.val⟫ = 0 := ortho le (e+r) (p.val-e) hpe
  rw [show e+r-p.val = r-(p.val-e) by abel,inner_sub_right,hr _ hpe,
    real_inner_self_eq_norm_sq] at o
  have eq : ‖p.val-e‖^2 = 0 := (sub_eq_zero.mp o).symm
  exact sub_eq_zero.mp (norm_eq_zero.mp (sq_eq_zero_iff.mp eq))

theorem graphProj (e x : Field A N j) (c : Color) (h : A.Reads N j e) :
    (condExpL2 ℝ ℝ (ambient (g:=g) (ends A N j)) (e + loss A N j x c)).val = e :=
  projAdd _ e _ h (fun y hy => A.endpointSilent N j y x c hy)

#print axioms projAdd

theorem graphNorm (e x : Field A N j) (c : Color) (h : A.Reads N j e) :
    ‖e+loss A N j x c‖^2 = ‖e‖^2 + ‖loss A N j x c‖^2 := by
  rw [norm_add_sq_real,A.endpointSilent N j e x c h]
  ring

theorem graphCharge (e x : Field A N j) (c : Color) (h : A.Reads N j e) :
    ‖loss A N j x c‖^2 ≤ energy (loss A N j (e+loss A N j x c)) := by
  let r := loss A N j x c
  let t := loss A N j (e+r) c
  have overlap : ⟪t,r⟫ = ‖r‖^2 := by
    change ⟪loss A N j (e+r) c,loss A N j x c⟫ = _
    rw [projection,inner_add_left,A.endpointSilent N j e x c h,zero_add]
    exact real_inner_self_eq_norm_sq r
  have leg : ‖r‖^2 ≤ ‖t‖^2 := by
    have d := sq_nonneg ‖t-r‖
    rw [norm_sub_sq_real,overlap] at d
    linarith
  exact leg.trans (Finset.single_le_sum (f:=fun i => ‖loss A N j (e+r) i‖^2)
    (fun i _ => sq_nonneg _) (Finset.mem_univ c))

/-- A two-sided bound on residual-to-endpoint norm fixes both tests. -/
theorem graphTests (e x : Field A N j) (c : Color) (h : A.Reads N j e)
    (nz : e ≠ 0) (S : A.T.H.Operator) (z : A.T.H.carrier)
    {ε a b : ℝ} (he : 0 < ε) (ha : 0 ≤ a)
    (lower : a * ‖e‖^2 ≤ ‖loss A N j x c‖^2)
    (upper : ‖loss A N j x c‖^2 ≤ b * ‖e‖^2)
    (ok : ((max (A.target S z - ε) 0)^2 / (A.target S z + ε)) * (1+b)
      ≤ ‖z + S (S z)‖^2 + ε) :
    a/(1+a) * ‖e+loss A N j x c‖^2 ≤ energy (loss A N j (e+loss A N j x c)) ∧
      ∃ t : ℝ, 0 < t ∧ A.Projected S z ε N j (t • (e+loss A N j x c)) := by
  have norm := A.graphNorm N j e x c h
  have ep := norm_pos_iff.mpr nz
  have ne : e+loss A N j x c ≠ 0 := by
    intro hz
    rw [hz,norm_zero] at norm
    linarith only [norm,pow_pos ep 2,sq_nonneg ‖loss A N j x c‖]
  constructor
  · refine le_trans ?_ (A.graphCharge N j e x c h)
    rw [norm,div_mul_eq_mul_div,div_le_iff₀ (by linarith : 0 < 1+a)]
    linarith
  · rw [A.ray S z ε he N j _ ne,A.graphProj N j e x c h,norm]
    let d := (max (A.target S z - ε) 0)^2 / (A.target S z + ε)
    have hd : 0 ≤ d := by unfold d target; positivity
    have u := mul_le_mul_of_nonneg_left upper hd
    change d * _ ≤ _
    change d * (1+b) ≤ _ at ok
    linarith only [u,mul_le_mul_of_nonneg_right ok (sq_nonneg ‖e‖)]

/-- A uniform graph slope and exact endpoint matching already imply
a physical contraction, even before applying the erasure estimate. -/
theorem graphCeiling (S : A.T.H.Operator) (sp : S.IsPositive) (z : A.T.H.carrier)
    {a : ℝ} (ha : 0 ≤ a)
    (h : A.target S z * (1+a) ≤ ‖z + S (S z)‖^2) :
    (1+2*a)*‖S z‖^2 ≤ ‖z‖^2 := by
  let t := 1+2*a
  have ht : 0 < t := by unfold t; linarith
  have hm := WyattTransfer.moment sp z (1/t) (by positivity)
  rw [one_div, inv_pow] at hm
  have q : 2*t*‖S z‖^2 ≤ t^2 * ‖S (S z)‖^2 + ‖z‖^2 := by
    field_simp at hm
    linarith only [hm]
  unfold target at h
  rw [WyattTransfer.expand sp] at h
  have hh : t*‖S (S z)‖^2+(t-1)*‖S z‖^2 ≤ ‖z‖^2 := by
    unfold t
    linarith
  change t * _ ≤ _
  apply le_of_mul_le_mul_left _ (show 0 < 1+t by linarith)
  linarith only [q,mul_le_mul_of_nonneg_left hh ht.le]

#print axioms graphCeiling
#print axioms endpointSilent
#print axioms graphProj
#print axioms graphNorm
#print axioms graphCharge
#print axioms graphTests
end WyattYM.Selection
