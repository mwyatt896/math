import WyattDensePassage
set_option autoImplicit false
noncomputable section
open YangMills MeasureTheory WyattYM.Scale WyattColor.Erasure WyattTransfer
open scoped InnerProductSpace
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g)


def SlowTests (S : A.T.H.Operator) (V : A.Tests) (η : ℝ) : Prop :=
  ∀ z ∈ A.wordCore, ratio (η/2) * ‖z‖^2 < ‖S z‖^2 →
  ∀ b : ℕ, ∃ j, b ≤ j ∧ ∀ k : ℕ, ∃ N, k ≤ N ∧ ∃ f y : Field A N j, V N j f ∧
    A.GramPair S z ((η/2 * ‖z+S (S z)‖^2)/(η+32)) N j f y

theorem slowBound {S : A.T.H.Operator} (sp : S.IsPositive)
    {V : A.Tests} {η : ℝ} (hη : 0 < η) (hu : η < 8)
    (test : A.SlowTests S V η) (lo : A.Floor V η) (z : A.T.H.carrier)
    (hz : A.vacuumPerp z) : ‖S z‖^2 ≤ ratio (η/2) * ‖z‖^2 := by
  have cl : IsClosed {x : A.T.H.carrier | ‖S x‖^2 ≤ ratio (η/2) * ‖x‖^2} :=
    isClosed_le (S.continuous.norm.pow 2) (continuous_const.mul (continuous_norm.pow 2))
  suffices h : (A.wordCore : Set A.T.H.carrier) ⊆
      {x : A.T.H.carrier | ‖S x‖^2 ≤ ratio (η/2) * ‖x‖^2} from
    closure_minimal h cl (A.wordCore_dense hz)
  intro x hx
  change ‖S x‖^2 ≤ ratio (η/2) * ‖x‖^2
  by_contra! h
  obtain ⟨b,below⟩ := lo
  obtain ⟨j,hj,next⟩ := test x hx h b
  obtain ⟨k,lower⟩ := below j hj
  obtain ⟨N,hN,f,y,v,t⟩ := next k
  have upper := (lower N hN f v).trans (endpoint A N j f y t.read)
  rw [norm_sub_sq_real] at upper
  apply (not_le.mpr h)
  apply bound sp (by linarith : 0 < η/2) (by linarith)
  have eq := mul_div_cancel₀ (η/2 * ‖x+S (S x)‖^2) (by linarith : η+32 ≠ 0)
  unfold err
  linarith only [upper,eq,(abs_le.mp t.mid).2,t.cross,t.edge,mul_le_mul_of_nonneg_left
    (abs_le.mp t.mid).1 hη.le]

theorem slowExclusion {S : A.T.H.Operator} (sp : S.IsPositive) (contract : ∀ x, ‖S x‖ ≤ ‖x‖)
    (lap : A.Laplace S) {V : A.Tests} {η : ℝ} (hη : 0 < η) (hu : η < 8)
    (test : A.SlowTests S V η) (lo : A.Floor V η) :
    A.excluded (Real.artanh ((η/2)/8)) := by
  let D := resolution A.T.theory.energyMomentum
  have hp := YMSectorPVM.support D forwardCone coneMeasurable
    A.limit.reconstruction.axioms.w0.positiveEnergy time nonneg
  obtain ⟨pos,hi⟩ := valid (by linarith : 0 < η/2) (by linarith)
  unfold excluded
  rw [← logRate,← div_one (-Real.log (rate (η/2)))]
  have one : (0:ℝ) < 1 := zero_lt_one
  refine ⟨div_pos (neg_pos.mpr (Real.log_neg pos hi)) one, ?_⟩
  refine YMSectorPVM.exclusion D one pos (T:=S) ?_ time timeContinuous.measurable hp lap
  intro z hz
  have hv := (centerIff A.limit.reconstruction.axioms one contract lap z).mp hz
  have norm := A.slowBound sp hη hu test lo z hv
  have r : 0 ≤ ratio (η/2) := div_nonneg (by linarith) (by linarith)
  have s : ‖S z‖ ≤ rate (η/2) * ‖z‖ := by
    apply le_of_sq_le_sq _ (mul_nonneg pos.le (norm_nonneg _))
    rw [mul_pow,rate,Real.sq_sqrt r]
    exact norm
  refine (re_inner_le_norm (𝕜 := ℂ) _ _).trans ?_
  rw [sq,← mul_assoc]
  exact mul_le_mul_of_nonneg_right s (norm_nonneg _)


#print axioms slowBound
#print axioms slowExclusion
end WyattYM.Selection
