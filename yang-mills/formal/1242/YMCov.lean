import HaarBackfill
open MeasureTheory
namespace YMCov
noncomputable section
variable {X : Type} [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X]
  [BorelSpace X] (μ : Measure X) [IsProbabilityMeasure μ]

def center (f : X → ℝ) (x : X) : ℝ := f x - ∫ y, f y ∂μ

theorem centeredProduct (f g : X → ℝ) (hf : Continuous f) (hg : Continuous g) :
    (∫ x, center μ f x * center μ g x ∂μ) =
      (∫ x, f x*g x ∂μ) - (∫ x, f x ∂μ)*(∫ x, g x ∂μ) := by
  have ic (F : X → ℝ) (h : Continuous F) : Integrable F μ :=
    h.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have cf : Continuous (center μ f) := hf.sub continuous_const
  have z : (∫ x, center μ f x ∂μ) = 0 := by
    unfold center
    rw [integral_sub (ic f hf) (integrable_const _), integral_const]
    simp
  simp only [show ∀ x, center μ f x * center μ g x =
      center μ f x * g x - center μ f x * (∫ y, g y ∂μ) from
      fun x => mul_sub _ _ _]
  rw [integral_sub (ic (fun x => center μ f x * g x) (cf.mul hg))
        ((ic _ cf).mul_const _), integral_mul_const, z, zero_mul, sub_zero]
  simp only [center, sub_mul]
  rw [integral_sub (ic (fun x => f x * g x) (hf.mul hg))
      ((ic _ hg).const_mul _), integral_const_mul]

theorem covarianceCS (f g : X → ℝ) (hf : Continuous f) (hg : Continuous g) :
    ((∫ x, f x*g x ∂μ) - (∫ x, f x ∂μ)*(∫ x, g x ∂μ))^2 ≤
      ((∫ x, (f x)^2 ∂μ) - (∫ x, f x ∂μ)^2) *
      ((∫ x, (g x)^2 ∂μ) - (∫ x, g x ∂μ)^2) := by
  have h := continuousCS μ (center μ f) (center μ g)
    (hf.sub continuous_const) (hg.sub continuous_const)
  rw [centeredProduct μ f g hf hg] at h
  simp only [pow_two] at h ⊢
  rw [centeredProduct μ f f hf hf, centeredProduct μ g g hg hg] at h
  exact h

#print axioms centeredProduct
#print axioms covarianceCS
end
end YMCov
