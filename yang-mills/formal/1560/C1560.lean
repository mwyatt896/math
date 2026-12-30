import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace C1560
theorem ratio (a d t u r b : ℝ) (ht : 0 < t)
    (hu : 0 ≤ u) (h : a ≤ d * u) (h₀ : d ≤ r * t)
    (hb : r * u ≤ b) : a / t ≤ b := by
  apply (div_le_iff₀ ht).mpr
  calc
    a ≤ d * u := h
    _ ≤ (r * t) * u := mul_le_mul_of_nonneg_right h₀ hu
    _ = r * u * t := by ac_rfl
    _ ≤ b * t := mul_le_mul_of_nonneg_right hb ht.le

theorem traceTest (a t x y z : ℝ) (ht : 0 < t) (hy : 0 < y)
    (ha : 0 ≤ a) (hx : a ≤ x) (hl : y ≤ z*t) :
    a / t ≤ x*z/y := by
  apply (div_le_div_iff₀ ht hy).mpr
  calc
    a*y ≤ x*y := mul_le_mul_of_nonneg_right hx hy.le
    _ ≤ x*(z*t) := mul_le_mul_of_nonneg_left hl (ha.trans hx)
    _ = x*z*t := by ac_rfl

theorem bridge (s d g k : ℝ) (hs : 0 ≤ s)
    (h : d ≤ g + s * k) (hk : k ≤ 2) : d ≤ g + 2*s := by
  nlinarith [mul_le_mul_of_nonneg_left hk hs]

#print axioms ratio
#print axioms traceTest
#print axioms bridge
end C1560
