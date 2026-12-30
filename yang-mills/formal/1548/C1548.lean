import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace C1548
theorem swap (r b D u : ℝ) (hb : b^2 ≤ D) (hu : r^2 - 2*r*b ≤ u) :
    r^2 / 2 - 2*D ≤ u := by
  nlinarith [sq_nonneg (r - 2*b)]
theorem mixed (m d r u : ℝ) (hm : 0 ≤ m) (hu : u ≤ m)
    (h : r^2 / 2 - 2*d ≤ u) : r^2/16 - d/4 ≤ m := by
  linarith
theorem contrast (p q a b : ℝ) (h : p = q+a) (hg : p = -q+b) :
    2*p = a+b := by linarith
#print axioms swap
#print axioms mixed
#print axioms contrast
end C1548
