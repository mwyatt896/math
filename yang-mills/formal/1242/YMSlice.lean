import YMLaw
import Mathlib.MeasureTheory.Integral.Prod
open MeasureTheory
namespace YMSlice
variable {X Y : Type} [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X]
  [BorelSpace X] [SecondCountableTopology X]
  [TopologicalSpace Y] [CompactSpace Y] [MeasurableSpace Y]
  [BorelSpace Y] [SecondCountableTopology Y]
  (μ : Measure X) (ν : Measure Y) [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]

theorem disintegrate (S f : X × Y → ℝ) (hS : Continuous S) (hf : Continuous f) :
    (∫ p, f p ∂YMMeasure.law (μ.prod ν) S) =
      (∫ x, (∫ y, f (x,y) ∂YMMeasure.law ν (fun y => S (x,y))) *
        (∫ y, Real.exp (S (x,y)) ∂ν) ∂μ) /
      (∫ x, (∫ y, Real.exp (S (x,y)) ∂ν) ∂μ) := by
  have hi : Integrable (fun p => f p * Real.exp (S p)) (μ.prod ν) :=
    (hf.mul hS.rexp).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  rw [YMLaw.integral_law _ _ hS, integral_prod _ hi,
    integral_prod _ (YMWeight.weight_integrable (μ.prod ν) S hS)]
  congr 1
  apply integral_congr_ae
  filter_upwards with x
  have hs : Continuous (fun y => S (x,y)) :=
    hS.comp (continuous_const.prodMk continuous_id)
  rw [YMLaw.integral_law ν _ hs, div_mul_cancel₀ _ (YMWeight.partition_pos ν _ hs).ne']

#print axioms disintegrate
end YMSlice
