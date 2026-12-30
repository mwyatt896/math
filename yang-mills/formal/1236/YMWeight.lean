import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Function.LocallyIntegrable
import Mathlib.Analysis.SpecialFunctions.Exp
open MeasureTheory
namespace YMWeight
variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X]
  [BorelSpace X] (μ : Measure X) [IsProbabilityMeasure μ]

theorem weight_integrable (S : X → ℝ) (hS : Continuous S) :
    Integrable (fun x => Real.exp (S x)) μ :=
  hS.rexp.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)

theorem partition_pos (S : X → ℝ) (hS : Continuous S) :
    0 < ∫ x, Real.exp (S x) ∂μ := by
  apply (integral_pos_iff_support_of_nonneg (fun x => (Real.exp_pos (S x)).le)
    (weight_integrable μ S hS)).mpr
  have hs : Function.support (fun x => Real.exp (S x)) = Set.univ := by
    ext x
    simp [Function.mem_support, Real.exp_ne_zero]
  rw [hs, measure_univ]
  exact zero_lt_one

#print axioms weight_integrable
#print axioms partition_pos
end YMWeight
