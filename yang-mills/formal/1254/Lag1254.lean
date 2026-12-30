import Joined1248
set_option autoImplicit false
noncomputable section
open YangMills MeasureTheory WyattYM.Scale WyattColor.Erasure WyattTransfer
open scoped InnerProductSpace
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g)



def LagData (S : A.T.H.Operator) (V : A.Tests) : Prop :=
  ∀ z ∈ A.wordCore, ∀ ε : ℝ, 0 < ε → ∀ b : ℕ, ∃ j, b ≤ j ∧
  ∀ k : ℕ, ∃ N, k ≤ N ∧ ∃ f : Field A N j, V N j f ∧
    ‖f‖^2 ≤ ‖S z‖^2 + ε ∧
    ‖S (S z)‖^2 ≤ ‖(condExpL2 ℝ ℝ (ambient (g:=g) (ends A N j)) f).val‖^2 + ε

theorem lagBound {S : A.T.H.Operator} (sp : S.IsPositive)
    {V : A.Tests} {η : ℝ} (hη : 0 < η) (hu : η < 8)
    (test : A.LagData S V) (lo : A.Floor V η) (z : A.T.H.carrier)
    (hz : A.vacuumPerp z) : ‖S z‖^2 ≤ (1-η/8) * ‖z‖^2 := by
  have cl : IsClosed {x : A.T.H.carrier | ‖S x‖^2 ≤ (1-η/8) * ‖x‖^2} :=
    isClosed_le (S.continuous.norm.pow 2) (continuous_const.mul (continuous_norm.pow 2))
  suffices h : (A.wordCore : Set A.T.H.carrier) ⊆
      {x : A.T.H.carrier | ‖S x‖^2 ≤ (1-η/8) * ‖x‖^2} from
    closure_minimal h cl (A.wordCore_dense hz)
  intro x hx
  change ‖S x‖^2 ≤ (1-η/8) * ‖x‖^2
  have step : ‖S (S x)‖^2 ≤ (1-η/8) * ‖S x‖^2 := by
    apply le_of_forall_pos_le_add
    intro δ hd
    obtain ⟨b,lower⟩ := lo
    obtain ⟨j,hj,next⟩ := test x hx (δ/2) (by positivity) b
    obtain ⟨k,below⟩ := lower j hj
    obtain ⟨N,hN,f,v,mid,inc⟩ := next k
    have upper := A.budgetAngle N j f (below N hN f v)
    linarith only [upper,inc,mul_le_mul_of_nonneg_left mid (by linarith : 0 ≤ 8-η), mul_pos hη hd]
  have r : 0 < 1-η/8 := by linarith
  apply le_of_mul_le_mul_left _ r
  linarith only [step,moment sp x _ r.le]

theorem lagExclusion {S : A.T.H.Operator} (sp : S.IsPositive) (contract : ∀ x, ‖S x‖ ≤ ‖x‖)
    (lap : A.Laplace S) {V : A.Tests} {η : ℝ} (hη : 0 < η) (hu : η < 8)
    (test : A.LagData S V) (lo : A.Floor V η) :
    A.excluded (-Real.log (Real.sqrt (1-η/8))) := by
  let D := resolution A.T.theory.energyMomentum
  have hp := YMSectorPVM.support D forwardCone coneMeasurable
    A.limit.reconstruction.axioms.w0.positiveEnergy time nonneg
  have pos : 0 < Real.sqrt (1-η/8) := Real.sqrt_pos.2 (by linarith)
  have hi : Real.sqrt (1-η/8) < 1 := (Real.sqrt_lt' zero_lt_one).mpr (by linarith)
  unfold excluded
  rw [← div_one (-Real.log (Real.sqrt (1-η/8)))]
  have one : (0:ℝ) < 1 := zero_lt_one
  refine ⟨div_pos (neg_pos.mpr (Real.log_neg pos hi)) one, ?_⟩
  refine YMSectorPVM.exclusion D one pos (T:=S) ?_ time timeContinuous.measurable hp lap
  intro z hz
  have hv := (centerIff A.limit.reconstruction.axioms one contract lap z).mp hz
  have norm := A.lagBound sp hη hu test lo z hv
  have r : 0 ≤ 1-η/8 := by linarith
  have s : ‖S z‖ ≤ Real.sqrt (1-η/8) * ‖z‖ := by
    apply le_of_sq_le_sq _ (mul_nonneg pos.le (norm_nonneg _))
    rw [mul_pow,Real.sq_sqrt r]
    exact norm
  refine (re_inner_le_norm (𝕜 := ℂ) _ _).trans ?_
  rw [sq,← mul_assoc]
  exact mul_le_mul_of_nonneg_right s (norm_nonneg _)


#print axioms lagBound
#print axioms lagExclusion
end WyattYM.Selection

