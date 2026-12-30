import Mathlib.Tactic.Linarith
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Real.Basic
namespace Mixed1500
open Finset
theorem dual (d a b : ℝ) (hd : 0 < d) (hb : 0 ≤ b)
    (h : 1 ≤ a*b) (had : a ≤ d) : 1/d ≤ b := by
  apply (div_le_iff₀ hd).mpr
  exact h.trans (by nlinarith [mul_le_mul_of_nonneg_right had hb])
theorem count {ι : Type} (s : Finset ι) (d b : ι → ℝ) (x C : ℝ)
    (hx : 0 < x) (hd : ∀ i ∈ s, 0 < d i)
    (hu : ∀ i ∈ s, d i ≤ x) (h : ∀ i ∈ s, 1 / d i ≤ b i)
    (budget : ∑ i ∈ s, b i ≤ C) : (s.card : ℝ) ≤ x*C := by
  calc
    (s.card : ℝ) = ∑ _i ∈ s, (1 : ℝ) := by simp
    _ ≤ ∑ i ∈ s, x*b i := by
      apply sum_le_sum
      intro i hi
      have hb := (div_le_iff₀ (hd i hi)).mp (h i hi)
      have hp := (div_pos zero_lt_one (hd i hi)).le.trans (h i hi)
      nlinarith [mul_le_mul_of_nonneg_right (hu i hi) hp]
    _ = x * ∑ i ∈ s, b i := by rw [Finset.mul_sum]
    _ ≤ x*C := mul_le_mul_of_nonneg_left budget hx.le
#print axioms dual
#print axioms count
end Mixed1500
