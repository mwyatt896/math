import Lag1254
set_option autoImplicit false
noncomputable section
open YangMills MeasureTheory WyattYM.Scale WyattColor.Erasure WyattTransfer
open scoped InnerProductSpace
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g)

theorem seam (N j : ℕ) (f y : Field A N j) {η : ℝ} (hu : η < 8)
    (lower : η*‖f‖^2 ≤ energy (loss A N j f))
    (sees : ∀ c, ⟪y, loss A N j f c⟫_ℝ = 0)
    (overlap : ⟪f,y⟫_ℝ = ‖f‖^2) :
    ‖f‖^2 ≤ (1-η/8)*‖y‖^2 := by
  let q := 1-η/8
  have hq : 0 < q := by unfold q; linarith
  have per (c : Color) : ‖loss A N j f c‖^2 ≤ ‖f-q • y‖^2 := by
    have z : ⟪cutoff A N j c f-q • y, loss A N j f c⟫_ℝ = 0 := by
      rw [inner_sub_left,orthoCut,real_inner_smul_left,sees]; ring
    have h : f-q • y = (cutoff A N j c f-q • y) + loss A N j f c := by
      unfold loss
      abel
    rw [h,norm_add_sq_real,z]
    linarith only [sq_nonneg ‖cutoff A N j c f-q • y‖]
  have h := lower.trans (Finset.sum_le_sum (s:=Finset.univ) fun c _ => per c)
  rw [Finset.sum_const,Finset.card_univ,WyattYM.Scale.eight,nsmul_eq_mul,
    norm_sub_sq_real,real_inner_smul_right,overlap,norm_smul,Real.norm_eq_abs,
    abs_of_pos hq] at h
  apply le_of_mul_le_mul_left _ hq
  unfold q at *
  push_cast at h
  linarith only [h]

def SeamData (S : A.T.H.Operator) (V : A.Tests) (δ : ℝ) : Prop :=
  ∀ z ∈ A.wordCore, ∀ ε : ℝ, 0 < ε → ∀ b : ℕ, ∃ j, b ≤ j ∧
  ∀ k : ℕ, ∃ N, k ≤ N ∧ ∃ f y : Field A N j, V N j f ∧
    (∀ c, ⟪y, loss A N j f c⟫_ℝ = 0) ∧ ⟪f,y⟫_ℝ = ‖f‖^2 ∧
    ‖y‖^2 ≤ ‖z‖^2 + ε ∧ ‖S z‖^2 ≤ ‖f‖^2 + δ * ‖z‖^2 + ε

theorem seamBound {S : A.T.H.Operator} {V : A.Tests}
    {η δ : ℝ} (hη : 0 < η) (hu : η < 8) (test : A.SeamData S V δ)
    (lo : A.Floor V η) (z : A.T.H.carrier) (hz : A.vacuumPerp z) :
    ‖S z‖^2 ≤ (1-η/8+δ) * ‖z‖^2 := by
  have cl : IsClosed {x : A.T.H.carrier | ‖S x‖^2 ≤ (1-η/8+δ) * ‖x‖^2} :=
    isClosed_le (S.continuous.norm.pow 2) (continuous_const.mul (continuous_norm.pow 2))
  suffices h : (A.wordCore : Set A.T.H.carrier) ⊆
      {x : A.T.H.carrier | ‖S x‖^2 ≤ (1-η/8+δ) * ‖x‖^2} from
    closure_minimal h cl (A.wordCore_dense hz)
  intro x hx
  change ‖S x‖^2 ≤ (1-η/8+δ) * ‖x‖^2
  apply le_of_forall_pos_le_add
  intro r hr
  obtain ⟨b,lower⟩ := lo
  obtain ⟨j,hj,next⟩ := test x hx (r/2) (by positivity) b
  obtain ⟨k,below⟩ := lower j hj
  obtain ⟨N,hN,f,y,v,vis,cross,mid,inc⟩ := next k
  have upper := A.seam N j f y hu (below N hN f v) vis cross
  linarith only [upper,inc,mul_le_mul_of_nonneg_left mid (by linarith : 0 ≤ 1-η/8), mul_pos hη hr]

theorem seamExclusion {S : A.T.H.Operator} (contract : ∀ x, ‖S x‖ ≤ ‖x‖)
    (lap : A.Laplace S) {V : A.Tests} {η : ℝ} (hη : 0 < η) (hu : η < 8)
    {δ : ℝ} (hd : 0 ≤ δ) (hle : δ < η/8) (test : A.SeamData S V δ) (lo : A.Floor V η) :
    A.excluded (-Real.log (Real.sqrt (1-η/8+δ))) := by
  let D := resolution A.T.theory.energyMomentum
  have hp := YMSectorPVM.support D forwardCone coneMeasurable
    A.limit.reconstruction.axioms.w0.positiveEnergy time nonneg
  have pos : 0 < Real.sqrt (1-η/8+δ) := Real.sqrt_pos.2 (by linarith)
  have hi : Real.sqrt (1-η/8+δ) < 1 := (Real.sqrt_lt' zero_lt_one).mpr (by linarith)
  unfold excluded
  rw [← div_one (-Real.log (Real.sqrt (1-η/8+δ)))]
  have one : (0:ℝ) < 1 := zero_lt_one
  refine ⟨div_pos (neg_pos.mpr (Real.log_neg pos hi)) one, ?_⟩
  refine YMSectorPVM.exclusion D one pos (T:=S) ?_ time timeContinuous.measurable hp lap
  intro z hz
  have hv := (centerIff A.limit.reconstruction.axioms one contract lap z).mp hz
  have norm := A.seamBound hη hu test lo z hv
  have r : 0 ≤ 1-η/8+δ := by linarith
  have s : ‖S z‖ ≤ Real.sqrt (1-η/8+δ) * ‖z‖ := by
    apply le_of_sq_le_sq _ (mul_nonneg pos.le (norm_nonneg _))
    rw [mul_pow,Real.sq_sqrt r]
    exact norm
  refine (re_inner_le_norm (𝕜 := ℂ) _ _).trans ?_
  rw [sq,← mul_assoc]
  exact mul_le_mul_of_nonneg_right s (norm_nonneg _)


#print axioms seam
#print axioms seamBound
#print axioms seamExclusion
end WyattYM.Selection

