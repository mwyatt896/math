import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace Physical1440

theorem cross (x d r q : ℝ) (h : r*x ≤ q*x+d) : (r-q)*x ≤ d := by
  linarith

theorem wordBound (x y z c d r q : ℝ) (h : (r-q)*x ≤ d)
    (hx : z ≤ y + c*x) (hc : 0 ≤ c) (hr : q < r) :
    (r-q)*z ≤ (r-q)*y + c*d := by
  have p := mul_le_mul_of_nonneg_left hx (sub_nonneg.mpr hr.le)
  have s := mul_le_mul_of_nonneg_left h hc
  nlinarith only [p,s]

#print axioms cross
#print axioms wordBound
end Physical1440
