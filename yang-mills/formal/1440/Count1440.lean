import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace Count1440
theorem weighted (x y p t a : ℝ) (hy : 0 < y) (ht : 0 ≤ t)
    (h : y*(t*(1-p)+p) ≤ t)
    (hx : 0 ≤ x) (scale : x*(1-y) ≤ a*y*(1-x)) :
    (1-t)*x*p ≤ t*a*(1-x) := by
  apply le_of_mul_le_mul_right _ hy
  nlinarith only [mul_le_mul_of_nonneg_left h hx, mul_le_mul_of_nonneg_left scale ht]
theorem transfer (q x p b : ℝ) (h : x*p ≤ b*(1-x)) (hq : x*(1-p) ≤ q) :
    1-q ≤ (1+b)*(1-x) := by linarith
#print axioms weighted
#print axioms transfer
end Count1440
