import YMLaw
import Mathlib.Analysis.Real.Sqrt
open MeasureTheory
noncomputable section
namespace YMAmplitude
variable {X : Type} [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X]
  [BorelSpace X] (μ : Measure X) [IsProbabilityMeasure μ]
def Z (S : X → ℝ) := ∫ x, Real.exp (S x) ∂μ
def amp (S : X → ℝ) (x : X) := Real.exp (S x / 2) / Real.sqrt (Z μ S)
omit [IsProbabilityMeasure μ] [CompactSpace X] [BorelSpace X] in
theorem cont (S : X → ℝ) (hs : Continuous S) : Continuous (amp μ S) :=
  (hs.div_const 2).rexp.div_const _
theorem square (S : X → ℝ) (hs : Continuous S) (x : X) :
    (amp μ S x)^2 = Real.exp (S x) / Z μ S := by
  unfold amp Z
  rw [div_pow, Real.sq_sqrt (YMWeight.partition_pos μ S hs).le, pow_two,
    ← Real.exp_add, add_halves]
theorem norm (S : X → ℝ) (hs : Continuous S) : (∫ x, (amp μ S x)^2 ∂μ) = 1 := by
  simp_rw [square μ S hs]
  rw [integral_div]
  exact div_self (YMWeight.partition_pos μ S hs).ne'
theorem expect (S : X → ℝ) (hs : Continuous S) (f : X → ℝ) :
    (∫ x, f x * (amp μ S x)^2 ∂μ) = ∫ x, f x ∂YMMeasure.law μ S := by
  simp_rw [square μ S hs, ← mul_div_assoc]
  rw [integral_div, YMLaw.integral_law μ S hs f]
  rfl
theorem cross (S T : X → ℝ) (hs : Continuous S) (ht : Continuous T) :
    (∫ x, amp μ S x * amp μ T x ∂μ)^2 =
    (∫ x, Real.exp ((S x + T x)/2) ∂μ)^2 / (Z μ S * Z μ T) := by
  simp_rw [amp, Z, div_mul_div_comm, ← Real.exp_add, ← add_div]
  rw [integral_div, div_pow, mul_pow, Real.sq_sqrt (YMWeight.partition_pos μ S hs).le,
    Real.sq_sqrt (YMWeight.partition_pos μ T ht).le]
#print axioms cont
#print axioms square
#print axioms norm
#print axioms expect
#print axioms cross
end YMAmplitude
