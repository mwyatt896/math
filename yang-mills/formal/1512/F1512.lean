import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace F1512

theorem residual (s d L r : ℝ) (hd : 0 ≤ d) (hl : 0 ≤ L) (h : s^2 ≤ d*r)
    (hr : r ≤ L*s) : s ≤ d*L := by
  by_contra! hn
  have hp : 0 < s := lt_of_le_of_lt (mul_nonneg hd hl) hn
  nlinarith [mul_le_mul_of_nonneg_left hr hd, mul_lt_mul_of_pos_right hn hp]

theorem shifted (n u v : ℝ) :
    n^2*u^2+v^2 ≤ 4*(u^2+v^2)+2*(n*u+v)^2 := by
  nlinarith [sq_nonneg (n*u+2*v), sq_nonneg u, sq_nonneg v]

theorem weighted (n x y u v : ℝ) (hn : 0 < n) :
    (x*u+y*v)^2 ≤ (x^2/n^2+y^2)*(n^2*u^2+v^2) := by
  have hn2 := pow_pos hn 2
  rw [div_add' _ _ _ hn2.ne', div_mul_eq_mul_div]
  apply (le_div_iff₀ hn2).mpr
  nlinarith [sq_nonneg (x*v-n^2*y*u)]

theorem gap (n : ℝ) : 1 - (n^2-1)/(n^2+1) = 2/(n^2+1) := by
  have h : 0 < n^2+1 := by nlinarith
  rw [← sub_eq_zero, sub_sub, ← add_div, sub_eq_zero, eq_div_iff h.ne']
  linarith
#print axioms residual
#print axioms shifted
#print axioms weighted
#print axioms gap
end F1512
