import WyattResidual
import WyattRecoverSharp
import WyattTransferVacuum
import WyattSingle

/- Two finite observables per centered test suffice. The test lives in the
chosen sector. The Wilson averages themselves can mix phases, so matching
the moments is an additional hypothesis. -/
set_option autoImplicit false
noncomputable section
open YangMills MeasureTheory WyattYM.Scale WyattColor.Erasure WyattTransfer
open scoped InnerProductSpace
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g)

def Laplace (S : A.T.H.Operator) : Prop :=
  ∀ x, (∫ p, Real.exp (-(1:ℝ) * time p) ∂A.T.theory.energyMomentum.diagonal x) =
    (⟪S x,x⟫_ℂ).re

def vacuumPerp (x : A.T.H.carrier) : Prop := ⟪A.T.theory.fields.vacuum.1,x⟫_ℂ = 0

/-- These one-sided Gram approximations contain no numerical gap parameter.
They are required just for the test x=z+S²z and its predictor at ±1. -/
structure GramPair (S : A.T.H.Operator) (z : A.T.H.carrier) (ε : ℝ)
    (N j : ℕ) (f y : Field A N j) : Prop where
  read : AEStronglyMeasurable[record g (ends A N j)] y (law A N j)
  mid : |‖f‖^2 - ‖z + S (S z)‖^2| ≤ ε
  edge : ‖y‖^2 ≤ 2*(‖S z‖^2 + ‖S (S z)‖^2) + ε
  cross : 2*(⟪S (z + S (S z)), S z⟫_ℂ).re ≤ ⟪f,y⟫_ℝ + ε

abbrev Tests := ∀ N j, Field A N j → Prop

def Matches (S : A.T.H.Operator) (V : A.Tests) : Prop :=
  ∀ z, A.vacuumPerp z → ∀ ε : ℝ, 0 < ε → ∀ b : ℕ,
    ∃ j, b ≤ j ∧ ∀ k : ℕ, ∃ N, k ≤ N ∧ ∃ f y : Field A N j, V N j f ∧
      A.GramPair S z ε N j f y

def Floor (V : A.Tests) (η : ℝ) : Prop :=
  ∃ b : ℕ, ∀ j, b ≤ j → ∃ k : ℕ, ∀ N, k ≤ N → ∀ f, V N j f →
    η * ‖f‖^2 ≤ energy (loss A N j f)

theorem pass {S : A.T.H.Operator} {V : A.Tests} {η : ℝ} (hη : 0 < η)
    (hh : A.Matches S V) (lo : A.Floor V η) (z : A.T.H.carrier) (hz : A.vacuumPerp z) :
    η * ‖z+S (S z)‖^2 ≤ 8 * err S (z+S (S z)) (S z) := by
  obtain ⟨b,below⟩ := lo
  apply le_of_forall_pos_le_add
  intro δ hδ
  let ε := δ/(η+32)
  have eq : (η+32)*ε = δ := mul_div_cancel₀ δ (by linarith : η+32 ≠ 0)
  obtain ⟨j,hj,next⟩ := hh z hz ε (by unfold ε; positivity) b
  obtain ⟨k,lower⟩ := below j hj
  obtain ⟨N,hN,f,y,v,t⟩ := next k
  have upper := (lower N hN f v).trans (endpoint A N j f y t.read)
  rw [norm_sub_sq_real] at upper
  unfold err
  linarith only [upper,eq,(abs_le.mp t.mid).2,t.cross,t.edge,mul_le_mul_of_nonneg_left
    (abs_le.mp t.mid).1 hη.le]

theorem bridge {S : A.T.H.Operator} (sp : S.IsPositive) (contract : ∀ x, ‖S x‖ ≤ ‖x‖)
    (lap : A.Laplace S) {V : A.Tests} {η : ℝ} (hη : 0 < η) (hu : η < 8)
    (hh : A.Matches S V) (lo : A.Floor V η) :
    A.excluded (Real.artanh (η/8)) := by
  let D := resolution A.T.theory.energyMomentum
  have hp := YMSectorPVM.support D forwardCone coneMeasurable
    A.limit.reconstruction.axioms.w0.positiveEnergy time nonneg
  obtain ⟨pos,hi⟩ := valid hη hu
  unfold excluded
  rw [← logRate,← div_one (-Real.log (rate η))]
  have one : (0:ℝ) < 1 := zero_lt_one
  refine ⟨div_pos (neg_pos.mpr (Real.log_neg pos hi)) one, ?_⟩
  refine YMSectorPVM.exclusion D one pos (T:=S) ?_ time timeContinuous.measurable hp lap
  intro z hz
  have hv := (centerIff A.limit.reconstruction.axioms one contract lap z).mp hz
  have norm := bound sp hη hu z (A.pass hη hh lo z hv)
  have r : 0 ≤ ratio η := div_nonneg (by linarith) (by linarith)
  have s : ‖S z‖ ≤ rate η * ‖z‖ := by
    apply le_of_sq_le_sq _ (mul_nonneg pos.le (norm_nonneg _))
    rw [mul_pow,rate,Real.sq_sqrt r]
    exact norm
  refine (re_inner_le_norm (𝕜 := ℂ) _ _).trans ?_
  rw [sq,← mul_assoc]
  exact mul_le_mul_of_nonneg_right s (norm_nonneg _)

theorem oneStep :
    ∃ S : A.T.H.Operator, S.IsPositive ∧ (∀ x, ‖S x‖ ≤ ‖x‖) ∧ A.Laplace S ∧
      ∀ (V : A.Tests) (η : ℝ), 0 < η → η < 8 → A.Matches S V →
        A.Floor V η → A.excluded (Real.artanh (η/8)) := by
  obtain ⟨S,sp,contract,pow,_⟩ := WyattTransfer.physical A zero_lt_one
  have lap : A.Laplace S := fun x => by simpa only [pow_one] using pow x 1
  exact ⟨S,sp,contract,lap,fun _ _ => A.bridge sp contract lap⟩

#print axioms pass
#print axioms bridge
#print axioms oneStep
end WyattYM.Selection
