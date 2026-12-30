import YMSlice
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
open MeasureTheory
namespace YMSlab
variable {X : Type} [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X]
  [BorelSpace X] [SecondCountableTopology X] (μ : Measure X) [IsProbabilityMeasure μ]
theorem floor (S : X × X → ℝ) (hs : Continuous S) (B : ℝ) (bound : ∀ z, |S z| ≤ B)
    (f : X → ℝ) (hf : Continuous f) (zero : (∫ x, f x ∂μ) = 0) :
    let ν := YMMeasure.law (μ.prod μ) S
    Real.exp (-2*B) * (∫ z, (f z.1)^2 + (f z.2)^2 ∂ν) ≤
      ∫ z, (f z.1 - f z.2)^2 ∂ν := by
  intro ν
  let A := fun z : X × X => (f z.1)^2 + (f z.2)^2
  let D := fun z : X × X => (f z.1 - f z.2)^2
  have ca : Continuous A := ((hf.comp continuous_fst).pow 2).add ((hf.comp continuous_snd).pow 2)
  have cd : Continuous D := ((hf.comp continuous_fst).sub (hf.comp continuous_snd)).pow 2
  have ic (g : X × X → ℝ) (hg : Continuous g) : Integrable g (μ.prod μ) :=
    hg.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have eq : (∫ z, D z ∂μ.prod μ) = ∫ z, A z ∂μ.prod μ := by
    have he : D = fun z => A z - 2*(f z.1*f z.2) := by funext z; unfold D A; ring
    rw [he, integral_sub (ic A ca) (ic (fun z => 2*(f z.1*f z.2)) (continuous_const.mul
      ((hf.comp continuous_fst).mul (hf.comp continuous_snd)))), integral_const_mul,
      integral_prod_mul, zero, zero_mul, mul_zero, sub_zero]
  change Real.exp (-2*B) * (∫ z, A z ∂YMMeasure.law (μ.prod μ) S) ≤
    ∫ z, D z ∂YMMeasure.law (μ.prod μ) S
  rw [YMLaw.integral_law _ _ hs A, YMLaw.integral_law _ _ hs D, ← mul_div_assoc]
  apply div_le_div_of_nonneg_right _ (YMWeight.partition_pos _ _ hs).le
  calc
    _ ≤ Real.exp (-B) * ∫ z, A z ∂μ.prod μ := by
      rw [← integral_const_mul, ← integral_const_mul]
      apply integral_mono (ic _ (continuous_const.mul (ca.mul hs.rexp))) (ic _ (continuous_const.mul ca))
      intro z
      change Real.exp (-2*B) * (A z * Real.exp (S z)) ≤ Real.exp (-B) * A z
      rw [mul_left_comm, ← Real.exp_add, mul_comm (Real.exp (-B))]
      exact mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr (by linarith [(abs_le.mp (bound z)).2])) (by unfold A; positivity)
    _ ≤ _ := by
      rw [← eq, ← integral_const_mul]
      apply integral_mono (ic _ (continuous_const.mul cd)) (ic _ (cd.mul hs.rexp))
      intro z
      change Real.exp (-B) * D z ≤ D z * Real.exp (S z)
      rw [mul_comm]
      exact mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr (abs_le.mp (bound z)).1) (sq_nonneg _)
#print axioms floor
end YMSlab
