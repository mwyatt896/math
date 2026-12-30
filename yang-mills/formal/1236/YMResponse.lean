import YMIntegral
import YMLaw
import YMDerivative
open MeasureTheory
namespace YMResponse
variable {X : Type} [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X]
  [BorelSpace X] (μ : Measure X) [IsProbabilityMeasure μ]
theorem response (F S A : X → ℝ) (hF : Continuous F) (hS : Continuous S)
    (hA : Continuous A) (t : ℝ) :
    HasDerivAt (fun u : ℝ => ∫ x, F x ∂(YMMeasure.law μ (fun y => S y + u * A y)))
      ((∫ x, F x * A x ∂(YMMeasure.law μ (fun y => S y + t * A y))) -
       (∫ x, F x ∂(YMMeasure.law μ (fun y => S y + t * A y))) *
       (∫ x, A x ∂(YMMeasure.law μ (fun y => S y + t * A y)))) t := by
  have hc (u : ℝ) : Continuous (fun y => S y + u * A y) :=
    hS.add (continuous_const.mul hA)
  have hd := YMIntegral.moment μ F S A hF hS hA t
  have hz := YMIntegral.moment μ (fun _ => 1) S A continuous_const hS hA t
  simp only [one_mul] at hz
  have hr := YMDerivative.normalized _ _ t _ _ hd hz
    (YMWeight.partition_pos μ _ (hc t)).ne'
  have eq : (fun u : ℝ => ∫ x, F x ∂(YMMeasure.law μ (fun y => S y + u * A y))) =
      (fun u : ℝ => (∫ x, F x * Real.exp (S x + u * A x) ∂μ) /
        (∫ x, Real.exp (S x + u * A x) ∂μ)) :=
    funext (fun u => YMLaw.integral_law μ _ (hc u) F)
  rw [eq, YMLaw.integral_law μ _ (hc t) (fun x => F x * A x),
      YMLaw.integral_law μ _ (hc t) F, YMLaw.integral_law μ _ (hc t) A]
  simp only [mul_assoc, mul_comm, mul_left_comm] at hr ⊢
  exact hr
#print axioms response
end YMResponse
