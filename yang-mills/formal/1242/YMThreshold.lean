import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

namespace YMThreshold
open Real

theorem below : 18 * Real.tanh 0.0556 < 1 := by
  have h := Real.exp_bound' (x := 0.1112) (by norm_num) (by norm_num) (n := 4) (by decide)
  have he : Real.exp 0.1112 < 19 / 17 := by
    exact lt_of_le_of_lt h (by norm_num [Finset.sum_range_succ, Nat.factorial])
  have ht := mul_lt_mul_of_pos_right he (Real.exp_pos (-0.0556))
  rw [← Real.exp_add, show (0.1112 : ℝ) + -0.0556 = 0.0556 by norm_num] at ht
  rw [Real.tanh_eq, ← mul_div_assoc, div_lt_iff₀ (add_pos (Real.exp_pos _) (Real.exp_pos _))]
  linarith

theorem above : 1 < 18 * Real.tanh 0.447 := by
  have he : (19 : ℝ) / 17 < Real.exp 0.894 :=
    lt_of_lt_of_le (by norm_num) (Real.add_one_le_exp 0.894)
  have ht := mul_lt_mul_of_pos_right he (Real.exp_pos (-0.447))
  rw [← Real.exp_add, show (0.894 : ℝ) + -0.447 = 0.447 by norm_num] at ht
  rw [Real.tanh_eq, ← mul_div_assoc, lt_div_iff₀ (add_pos (Real.exp_pos _) (Real.exp_pos _))]
  linarith

#print axioms below
#print axioms above
end YMThreshold
