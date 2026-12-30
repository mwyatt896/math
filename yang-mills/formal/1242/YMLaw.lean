import YMMeasure
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
open MeasureTheory
namespace YMLaw
variable {X : Type} [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X]
  [BorelSpace X] (μ : Measure X) [IsProbabilityMeasure μ]

theorem integral_law (S : X → ℝ) (hS : Continuous S) (f : X → ℝ) :
    (∫ x, f x ∂YMMeasure.law μ S) =
      (∫ x, f x * Real.exp (S x) ∂μ) / (∫ x, Real.exp (S x) ∂μ) := by
  let Z := ∫ x, Real.exp (S x) ∂μ
  have hz : 0 < Z := YMWeight.partition_pos μ S hS
  have hm : Measurable (fun x => ENNReal.ofReal (Real.exp (S x) / Z)) :=
    (hS.rexp.div_const Z).measurable.ennreal_ofReal
  rw [YMMeasure.law, integral_withDensity_eq_integral_toReal_smul hm
    (Filter.Eventually.of_forall (fun _ => ENNReal.ofReal_lt_top)), ← integral_div]
  apply integral_congr_ae
  filter_upwards with x
  simp only [ENNReal.toReal_ofReal (div_nonneg (Real.exp_pos (S x)).le hz.le),
    smul_eq_mul]
  rw [div_mul_eq_mul_div, mul_comm (Real.exp (S x))]

#print axioms integral_law
end YMLaw
