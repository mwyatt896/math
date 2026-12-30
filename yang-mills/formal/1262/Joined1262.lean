import Sweep1262
import Physical1262
set_option autoImplicit false
noncomputable section
open YangMills MeasureTheory WyattYM.Scale WyattColor.Erasure WyattTransfer
open scoped RealInnerProductSpace
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g) (N j : ℕ)

/-- The candidate q may be a trial predictor. No inversion and no
approximation hypothesis on q itself is required. -/
def credit1262 (q y : Field A N j) (cs : List Color) : ℝ :=
  2 * ⟪q,y⟫ - ‖A.sweep1262 N j q cs‖^2

theorem creditGain (q y : Field A N j) (cs ds : List Color) :
    A.credit1262 N j q y cs ≤ A.credit1262 N j q y (cs ++ ds) := by
  unfold credit1262
  rw [A.continue1262]
  exact sub_le_sub_left (A.decreases1262 N j _ ds) _

theorem creditMean (q y : Field A N j) :
    ∃ c : Color, ∀ cs : List Color, 2*⟪q,y⟫ - ‖q‖^2 +
        energy (loss A N j q)/8 ≤ A.credit1262 N j q y (c :: cs) := by
  obtain ⟨c,h⟩ := A.first1262 N j q
  exact ⟨c,fun cs => by unfold credit1262; linarith only [h cs]⟩

theorem creditIdentity (q y : Field A N j) (vis : A.visible1262 N j y)
    (cs : List Color) :
    A.credit1262 N j q y cs = ‖y‖^2 - ‖A.sweep1262 N j q cs - y‖^2 := by
  unfold credit1262
  rw [norm_sub_sq_real,A.keeps1262 N j q y vis]
  ring

theorem wallCredit {W : A.Links1262 N j} (hw : W ⊆ A.walls1262 N j)
    (q O : Field A N j) (cs : List Color) :
    A.credit1262 N j q (A.predict1262 N j W O) cs ≤ ‖A.predict1262 N j W O‖^2 := by
  have vis : A.visible1262 N j (A.predict1262 N j W O) := by
    intro c x
    apply A.commonOrthogonal
    exact AEStronglyMeasurable.mono (includeRecord (hw.trans (A.protected1262 N j)))
      (aestronglyMeasurable_condExpL2 (𝕜:=ℝ) (ambient (g:=g) W) O)
  rw [A.creditIdentity N j _ _ vis]
  exact sub_le_self _ (sq_nonneg _)


structure Protocol1262 where
  W : ∀ N j, A.Links1262 N j
  hw : ∀ N j, W N j ⊆ A.walls1262 N j
  O : ∀ N j, A.T.H.carrier →ₗ[ℝ] Field A N j
  L : ∀ N j, A.T.H.carrier →ₗ[ℝ] Field A N j
  trial : ∀ N j, A.T.H.carrier →ₗ[ℝ] Field A N j
  order : ℕ → ℕ → List Color

def JointData (S : A.T.H.Operator) (P : A.Protocol1262) (κ : ℝ) : Prop :=
  ∀ z ∈ A.wordCore, ∀ ε : ℝ, 0 < ε → ∀ b : ℕ, ∃ j, b ≤ j ∧
  ∀ k : ℕ, ∃ N, k ≤ N ∧
      let y := A.predict1262 N j (P.W N j) (P.O N j z)
      ‖y‖^2 ≤ ‖z‖^2 + ε ∧ ‖S z‖^2 ≤ ‖P.L N j z‖^2 + ε ∧
      ‖P.L N j z‖^2 + κ*‖y‖^2 ≤ A.credit1262 N j (P.trial N j z) y (P.order N j) + ε

theorem jointBound1262 {S : A.T.H.Operator} {P : A.Protocol1262}
    {κ : ℝ} (hk : 0 < κ) (hu : κ < 1) (test : A.JointData S P κ)
    (z : A.T.H.carrier) (hz : A.vacuumPerp z) :
    ‖S z‖^2 ≤ (1-κ) * ‖z‖^2 := by
  have cl : IsClosed {x : A.T.H.carrier | ‖S x‖^2 ≤ (1-κ) * ‖x‖^2} :=
    isClosed_le (S.continuous.norm.pow 2) (continuous_const.mul (continuous_norm.pow 2))
  suffices h : (A.wordCore : Set A.T.H.carrier) ⊆
      {x : A.T.H.carrier | ‖S x‖^2 ≤ (1-κ) * ‖x‖^2} from
    closure_minimal h cl (A.wordCore_dense hz)
  intro x hx
  change ‖S x‖^2 ≤ (1-κ) * ‖x‖^2
  apply le_of_forall_pos_le_add
  intro r hr
  obtain ⟨j,_,next⟩ := test x hx (r/3) (by positivity) 0
  obtain ⟨N,_,mid,inc,margin⟩ := next 0
  have top := A.wallCredit N j (P.hw N j) (P.trial N j x) (P.O N j x) (P.order N j)
  linarith only [top,inc,margin,mul_le_mul_of_nonneg_left mid (by linarith : 0 ≤ 1-κ),mul_pos hk hr]

theorem jointExclusion1262 {S : A.T.H.Operator} (contract : ∀ x, ‖S x‖ ≤ ‖x‖)
    (lap : A.Laplace S) {P : A.Protocol1262} {κ : ℝ} (hk : 0 < κ) (hu : κ < 1)
    (test : A.JointData S P κ) :
    A.excluded (-Real.log (Real.sqrt (1-κ))) := by
  let D := resolution A.T.theory.energyMomentum
  have hp := YMSectorPVM.support D forwardCone coneMeasurable
    A.limit.reconstruction.axioms.w0.positiveEnergy time nonneg
  have pos : 0 < Real.sqrt (1-κ) := Real.sqrt_pos.2 (by linarith)
  have hi : Real.sqrt (1-κ) < 1 := (Real.sqrt_lt' zero_lt_one).mpr (by linarith)
  unfold excluded
  rw [← div_one (-Real.log (Real.sqrt (1-κ)))]
  have one : (0:ℝ) < 1 := zero_lt_one
  refine ⟨div_pos (neg_pos.mpr (Real.log_neg pos hi)) one, ?_⟩
  refine YMSectorPVM.exclusion D one pos (T:=S) ?_ time timeContinuous.measurable hp lap
  intro z hz
  have hv := (centerIff A.limit.reconstruction.axioms one contract lap z).mp hz
  have norm := A.jointBound1262 hk hu test z hv
  have r : 0 ≤ 1-κ := by linarith
  have s : ‖S z‖ ≤ Real.sqrt (1-κ) * ‖z‖ := by
    apply le_of_sq_le_sq _ (mul_nonneg pos.le (norm_nonneg _))
    rw [mul_pow,Real.sq_sqrt r]
    exact norm
  refine (re_inner_le_norm (𝕜 := ℂ) _ _).trans ?_
  rw [sq,← mul_assoc]
  exact mul_le_mul_of_nonneg_right s (norm_nonneg _)



#print axioms creditGain
#print axioms creditMean
#print axioms creditIdentity
#print axioms wallCredit
#print axioms jointBound1262
#print axioms jointExclusion1262
end WyattYM.Selection
