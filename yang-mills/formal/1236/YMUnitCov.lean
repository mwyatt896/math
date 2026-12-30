import YMCov
open MeasureTheory
namespace YMUnitCov
variable {X : Type} [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X]
  [BorelSpace X] (μ : Measure X) [IsProbabilityMeasure μ]

theorem variance_bounds (F : X → ℝ) (M : ℝ) (hF : Continuous F)
    (fbound : ∀ x, |F x| ≤ M) :
    0 ≤ (∫ x, (F x)^2 ∂μ) - (∫ x, F x ∂μ)^2 ∧
    (∫ x, (F x)^2 ∂μ) - (∫ x, F x ∂μ)^2 ≤ M^2 := by
  have hi : Integrable (fun x => (F x)^2) μ :=
    (hF.pow 2).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have upper := integral_mono hi (integrable_const (M^2)) (fun x => by
    simpa using pow_le_pow_left₀ (abs_nonneg (F x)) (fbound x) 2)
  rw [integral_const] at upper
  simp at upper
  exact ⟨sub_nonneg.mpr (continuousSecond μ F hF),
    (sub_le_self _ (sq_nonneg _)).trans upper⟩

theorem abs_covariance (F A : X → ℝ) (M B : ℝ)
    (hF : Continuous F) (hA : Continuous A) (hM : 0 ≤ M) (hB : 0 ≤ B)
    (fbound : ∀ x, |F x| ≤ M) (abound : ∀ x, |A x| ≤ B) :
    |(∫ x, F x*A x ∂μ) - (∫ x, F x ∂μ)*(∫ x, A x ∂μ)| ≤ M*B := by
  have f := variance_bounds μ F M hF fbound
  have a := variance_bounds μ A B hA abound
  have c := (YMCov.covarianceCS μ F A hF hA).trans
    (mul_le_mul f.2 a.2 a.1 (sq_nonneg M))
  rw [← mul_pow] at c
  exact (sq_le_sq.mp c).trans (abs_le.mpr ⟨neg_le_self (mul_nonneg hM hB), le_rfl⟩)

#print axioms variance_bounds
#print axioms abs_covariance
end YMUnitCov
