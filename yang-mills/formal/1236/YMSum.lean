import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Function.LocallyIntegrable

open MeasureTheory
namespace YMSum
variable {X P : Type*} [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X]
  [BorelSpace X] [Fintype P] (μ : Measure X) [IsFiniteMeasure μ]

theorem covariance (F : X → ℝ) (A : P → X → ℝ)
    (hF : Continuous F) (hA : ∀ p, Continuous (A p)) :
    (∫ x, F x * (∑ p, A p x) ∂μ) - (∫ x, F x ∂μ) * (∫ x, ∑ p, A p x ∂μ) =
      ∑ p, ((∫ x, F x * A p x ∂μ) - (∫ x, F x ∂μ) * (∫ x, A p x ∂μ)) := by
  have ha (p : P) : Integrable (A p) μ :=
    (hA p).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hf (p : P) : Integrable (fun x => F x * A p x) μ :=
    (hF.mul (hA p)).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  simp only [Finset.mul_sum]
  rw [integral_finsetSum _ (fun p _ => hf p), integral_finsetSum _ (fun p _ => ha p),
    Finset.mul_sum, Finset.sum_sub_distrib]

#print axioms covariance
end YMSum
