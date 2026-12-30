import WyattTransfer
import Mathlib.Analysis.SpecialFunctions.Artanh

open YangMills WyattYM MeasureTheory
open scoped InnerProductSpace
noncomputable section
namespace WyattTransfer

theorem logRate (η : ℝ) : -Real.log (rate η) = Real.artanh (η / 8) := by
  have eq : (1 + η/8) / (1 - η/8) = (ratio η)⁻¹ := by
    rw [ratio, inv_div, show 1 + η/8 = (8+η)/8 by ring, show 1 - η/8 = (8-η)/8 by ring]
    rw [div_div_div_cancel_right₀ (by norm_num : (8:ℝ) ≠ 0)]
  rw [Real.artanh,eq,Real.sqrt_inv,Real.log_inv,rate]

theorem direct {g : GaugeGroup} (A : Selection g) {h : ℝ} (hh : 0 < h)
    {S : A.T.H.Operator} (sp : S.IsPositive)
    (law : ∀ x, (∫ p, Real.exp (-h * time p) ∂A.T.theory.energyMomentum.diagonal x) =
      (⟪S x,x⟫_ℂ).re)
    {η : ℝ} (hη : 0 < η) (hu : η < 8)
    (loss : Fin 8 → A.T.H.carrier → ℝ)
    (detect : ∀ x, Center S x → η * ‖x‖^2 ≤ ∑ i, loss i x)
    (visible : ∀ (i : Fin 8) (x y : A.T.H.carrier), Center S x → Center S y →
      loss i x ≤ err S x y) :
    0 < Real.artanh (η/8) / h ∧
      A.T.theory.energyMomentum.projection {p | time p ∈ Set.Ioo 0 (Real.artanh (η/8) / h)} = 0 := by
  let D := resolution A.T.theory.energyMomentum
  have hp := YMSectorPVM.support D forwardCone coneMeasurable
    A.limit.reconstruction.axioms.w0.positiveEnergy time nonneg
  obtain ⟨lo,hi⟩ := valid hη hu
  rw [← logRate]
  refine ⟨div_pos (neg_pos.mpr (Real.log_neg lo hi)) hh, ?_⟩
  exact YMSectorPVM.exclusion D hh lo (step sp hη hu loss detect visible)
    time timeContinuous.measurable hp law

/-- The selected-sector transfer is constructed before choosing any losses. -/
theorem physical {g : GaugeGroup} (A : Selection g) {h : ℝ} (hh : 0 < h) :
    ∃ S : A.T.H.Operator, S.IsPositive ∧ (∀ x, ‖S x‖ ≤ ‖x‖) ∧
      (∀ x (n : ℕ), (∫ p, Real.exp (-h * time p)^n ∂A.T.theory.energyMomentum.diagonal x) =
        (⟪(S^n) x,x⟫_ℂ).re) ∧
      ∀ η : ℝ, 0 < η → η < 8 → ∀ loss : Fin 8 → A.T.H.carrier → ℝ,
      (∀ x, Center S x → η * ‖x‖^2 ≤ ∑ i, loss i x) →
      (∀ (i : Fin 8) (x y : A.T.H.carrier), Center S x → Center S y →
        loss i x ≤ err S x y) →
      0 < Real.artanh (η/8) / h ∧
      A.T.theory.energyMomentum.projection {p | time p ∈ Set.Ioo 0 (Real.artanh (η/8) / h)} = 0 := by
  let D := resolution A.T.theory.energyMomentum
  have hp := YMSectorPVM.support D forwardCone coneMeasurable
    A.limit.reconstruction.axioms.w0.positiveEnergy time nonneg
  obtain ⟨S,sp,b,law⟩ := YMSectorPower.times D hh time timeContinuous.measurable hp
  refine ⟨S,sp,b,law,?_⟩
  intro η hη hu loss detect visible
  apply direct A hh sp _ hη hu loss detect visible
  intro x
  simpa only [pow_one,D,resolution] using law x 1

#print axioms logRate
#print axioms direct
#print axioms physical
end WyattTransfer
