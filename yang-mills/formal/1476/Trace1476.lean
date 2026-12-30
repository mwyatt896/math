import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace Trace1476
theorem pilot (y a b : ℝ) (hy : 0 ≤ y) (ha : 0 ≤ a)
    (h : 4*b^2 ≤ a^2) (hb : y ≤ b) : 2*y ≤ a := by
  nlinarith
theorem gram (m n c u : ℝ) (hm : 0 < m) (h : m*u ≤ n*c) :
    u ≤ n*c/m := (le_div_iff₀ hm).mpr (by linarith)
#print axioms pilot
#print axioms gram
end Trace1476
