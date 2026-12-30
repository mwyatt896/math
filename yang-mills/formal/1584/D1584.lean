import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic

namespace D1584
theorem agmon (d x y : ℝ) (hd : 0 < d) (hy : 0 ≤ y)
    (h : d/4*x^2 ≤ d/16*(x+y)^2) : x ≤ y := by
  have a : 4*x^2 ≤ (x+y)^2 := by
    apply le_of_mul_le_mul_left _ hd
    linarith
  nlinarith

theorem leak (z y q : ℝ) (hz : 0 ≤ z) (hq : 4 ≤ q)
    (h : (q-1)*z ≤ y) : z ≤ (4*y)/(3*q) := by
  apply (le_div_iff₀ (by linarith : 0 < 3*q)).mpr
  nlinarith [mul_nonneg (sub_nonneg.mpr hq) hz]

theorem row (s : ℝ) (h : s ≤ 1/3) : 3+2*(4/3)*s ≤ 4 := by linarith

theorem shell (d b : ℝ) (hd : 0 ≤ d) (hb : b ≤ 12) : d/256*b ≤ d/16 := by
  nlinarith [mul_le_mul_of_nonneg_left hb hd]

#print axioms agmon
#print axioms leak
#print axioms row
#print axioms shell
end D1584
