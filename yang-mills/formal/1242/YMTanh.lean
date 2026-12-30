import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp

namespace YMTanh
open Real

theorem abs_le_tanh {x a B : ℝ} (hx : x^2 ≤ 1-a^2)
    (ha : 1 ≤ (cosh B)^2*a^2) (hB : 0 ≤ B) : |x| ≤ tanh B := by
  rw [tanh_eq_sinh_div_cosh, le_div_iff₀ (cosh_pos B)]
  apply le_of_sq_le_sq _ (sinh_nonneg_iff.mpr hB)
  rw [mul_pow, sq_abs]
  have h := mul_le_mul_of_nonneg_left hx (sq_nonneg (cosh B))
  nlinarith [cosh_sq_sub_sinh_sq B]

theorem subadd {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) :
    tanh (x+y) ≤ tanh x + tanh y := by
  have px := cosh_pos x
  have py := cosh_pos y
  have sx := sinh_nonneg_iff.mpr hx
  have sy := sinh_nonneg_iff.mpr hy
  simp only [tanh_eq_sinh_div_cosh, sinh_add, cosh_add]
  calc
    _ ≤ (sinh x * cosh y + cosh x * sinh y) / (cosh x * cosh y) := by
      exact div_le_div_of_nonneg_left (by positivity) (by positivity)
        (le_add_of_nonneg_right (by positivity))
    _ = _ := by field_simp

theorem tanh_nat_mul (n : ℕ) {b : ℝ} (hb : 0 ≤ b) :
    tanh (n*b) ≤ n*tanh b := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.cast_succ, add_mul, one_mul, add_mul, one_mul]
    exact (subadd (by positivity) hb).trans (add_le_add_left ih _)

#print axioms abs_le_tanh
#print axioms subadd
#print axioms tanh_nat_mul
end YMTanh
