import YMLaw
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
open MeasureTheory
namespace YMTiltGap
variable {X : Type} [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X]
  [BorelSpace X] (μ : Measure X) [IsProbabilityMeasure μ]
theorem compare (S : X → ℝ) (hs : Continuous S) (B : ℝ) (bound : ∀ z, |S z| ≤ B)
    (A D : X → ℝ) (ca : Continuous A) (cd : Continuous D)
    (ha : ∀ z, 0 ≤ A z) (hd : ∀ z, 0 ≤ D z)
    (ref : (∫ z, A z ∂μ) ≤ ∫ z, D z ∂μ) :
    Real.exp (-2*B) * (∫ z, A z ∂YMMeasure.law μ S) ≤
    ∫ z, D z ∂YMMeasure.law μ S := by
  have ic (g : X → ℝ) (hg : Continuous g) : Integrable g μ :=
    hg.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  rw [YMLaw.integral_law _ _ hs A, YMLaw.integral_law _ _ hs D, ← mul_div_assoc]
  apply div_le_div_of_nonneg_right _ (YMWeight.partition_pos _ _ hs).le
  calc
    _ ≤ Real.exp (-B) * ∫ z, A z ∂μ := by
      rw [← integral_const_mul, ← integral_const_mul]
      apply integral_mono (ic _ (continuous_const.mul (ca.mul hs.rexp))) (ic _ (continuous_const.mul ca))
      intro z
      change Real.exp (-2*B) * (A z * Real.exp (S z)) ≤ Real.exp (-B) * A z
      rw [mul_left_comm, ← Real.exp_add, mul_comm (Real.exp (-B))]
      exact mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr (by linarith [(abs_le.mp (bound z)).2])) (ha z)
    _ ≤ Real.exp (-B) * ∫ z, D z ∂μ := mul_le_mul_of_nonneg_left ref (Real.exp_pos _).le
    _ ≤ _ := by
      rw [← integral_const_mul]
      apply integral_mono (ic _ (continuous_const.mul cd)) (ic _ (cd.mul hs.rexp))
      intro z
      change Real.exp (-B) * D z ≤ D z * Real.exp (S z)
      rw [mul_comm]
      exact mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr (abs_le.mp (bound z)).1) (hd z)
#print axioms compare
theorem localGap (S : X → ℝ) (hs : Continuous S) (B : ℝ) (bound : ∀ z, |S z| ≤ B)
    (f R D : X → ℝ) (hf : Continuous f) (hr : Continuous R) (hd : Continuous D)
    (pos : ∀ x, 0 ≤ D x) (ref : (∫ x, (f x)^2 ∂μ) ≤ ∫ x, D x ∂μ)
    (pair : (∫ x, f x * R x ∂YMMeasure.law μ S) = ∫ x, D x ∂YMMeasure.law μ S) :
    Real.exp (-2*B) * (∫ x, D x ∂YMMeasure.law μ S) ≤
      ∫ x, (R x)^2 ∂YMMeasure.law μ S := by
  let ν := YMMeasure.law μ S
  letI : IsProbabilityMeasure ν := YMMeasure.probability μ S hs
  let g := Real.exp (-2*B)
  have hv := compare μ S hs B bound (fun x => (f x)^2) D (hf.pow 2) hd (fun x => sq_nonneg _) pos ref
  have ic (u : X → ℝ) (h : Continuous u) : Integrable u ν :=
    h.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have h := integral_mono (ic (fun x => (2*g)*(f x*R x)) (continuous_const.mul (hf.mul hr)))
    (ic (fun x => (R x)^2 + g^2*(f x)^2) ((hr.pow 2).add (continuous_const.mul (hf.pow 2))))
    (by intro x; change 2*g*(f x*R x) ≤ (R x)^2 + g^2*(f x)^2; nlinarith [sq_nonneg (R x-g*f x)])
  rw [integral_const_mul, integral_add (ic (fun x => (R x)^2) (hr.pow 2))
    (ic (fun x => g^2*(f x)^2) (continuous_const.mul (hf.pow 2))), integral_const_mul] at h
  unfold ν g at h
  rw [pair] at h
  linarith [mul_le_mul_of_nonneg_left hv (Real.exp_pos (-2*B)).le]
#print axioms localGap
end YMTiltGap
