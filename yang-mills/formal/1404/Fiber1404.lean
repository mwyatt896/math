import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace Fiber1404
theorem variance (u w d t : ℝ) (bound : w ≤ t*u) (loss : u-w ≤ d) :
    (1-t)*u ≤ d := by linarith
theorem smooth (u d t n : ℝ) (hn : 0 ≤ n) (loss : (1-t)*u ≤ d)
    (small : n*d ≤ 1) : n*(1-t)*u ≤ 1 := by
  nlinarith [mul_le_mul_of_nonneg_left loss hn]
theorem radial (x y : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (p : 21/100 * (24/100-1/75) ≤ x^2) (q : y^2 ≤ 1/75) :
    1/100 ≤ (x-y)^2 := by
  have a : 218/1000 ≤ x := by nlinarith
  have b : y ≤ 116/1000 := by nlinarith
  nlinarith
#print axioms variance
#print axioms smooth
#print axioms radial
end Fiber1404
