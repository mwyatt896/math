import HaarBackfill
import Mathlib.Tactic.Ring
open MeasureTheory
namespace YMRoot
variable {X : Type} [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X]
  [BorelSpace X] (μ : Measure X) [IsProbabilityMeasure μ]

theorem root_bound (p q f : X → ℝ) (hp : Continuous p) (hq : Continuous q) (hf : Continuous f)
    (np : (∫ x, (p x)^2 ∂μ) = 1) (nq : (∫ x, (q x)^2 ∂μ) = 1)
    (bound : ∀ x, |f x| ≤ 1/2) :
    ((∫ x, f x*(p x)^2 ∂μ) - (∫ x, f x*(q x)^2 ∂μ))^2 ≤ 1-(∫ x, p x*q x ∂μ)^2 := by
  have ic (F : X → ℝ) (h : Continuous F) : Integrable F μ :=
    h.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have i := ic (fun x => (p x)^2) (hp.pow 2)
  have j := (ic (fun x => p x*q x) (hp.mul hq)).const_mul 2
  have k := ic (fun x => (q x)^2) (hq.pow 2)
  have plus : (∫ x, (p x+q x)^2 ∂μ) = 1 + 2*(∫ x, p x*q x ∂μ) + 1 := by
    simp only [show ∀ x, (p x+q x)^2 = (p x)^2+2*(p x*q x)+(q x)^2 by intro x; ring]
    rw [integral_add (show Integrable (fun x => (p x)^2+2*(p x*q x)) μ from i.add j) k, integral_add i j, integral_const_mul, np, nq]
  have minus : (∫ x, (p x-q x)^2 ∂μ) = 1 - 2*(∫ x, p x*q x ∂μ) + 1 := by
    simp only [show ∀ x, (p x-q x)^2 = (p x)^2-2*(p x*q x)+(q x)^2 by intro x; ring]
    rw [integral_add (show Integrable (fun x => (p x)^2-2*(p x*q x)) μ from i.sub j) k, integral_sub i j, integral_const_mul, np, nq]
  have h := continuousCS μ (fun x => f x*(p x+q x)) (fun x => p x-q x)
    (hf.mul (hp.add hq)) (hp.sub hq)
  have upper : (∫ x, (f x*(p x+q x))^2 ∂μ) ≤ (1/2:ℝ)^2*(∫ x, (p x+q x)^2 ∂μ) := by
    rw [← integral_const_mul]
    apply integral_mono (ic (fun x => (f x*(p x+q x))^2) ((hf.mul (hp.add hq)).pow 2))
      ((ic (fun x => (p x+q x)^2) ((hp.add hq).pow 2)).const_mul _)
    intro x
    change (f x*(p x+q x))^2 ≤ (1/2:ℝ)^2*(p x+q x)^2
    rw [mul_pow]
    exact mul_le_mul_of_nonneg_right (by simpa using pow_le_pow_left₀ (abs_nonneg _) (bound x) 2) (sq_nonneg _)
  have res := h.trans (mul_le_mul_of_nonneg_right upper (integral_nonneg (fun x => sq_nonneg (p x-q x))))
  simp only [show ∀ x, f x*(p x+q x)*(p x-q x) = f x*(p x)^2 - f x*(q x)^2 by intro x; ring] at res
  rw [integral_sub (ic (fun x => f x*(p x)^2) (hf.mul (hp.pow 2)))
    (ic (fun x => f x*(q x)^2) (hf.mul (hq.pow 2))), plus, minus] at res
  exact res.trans_eq (by ring)

#print axioms root_bound
end YMRoot
