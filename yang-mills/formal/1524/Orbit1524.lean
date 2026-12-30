import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace Orbit1524
theorem chain (j orbit good base s a b c e : ℝ)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (h1 : a*orbit ≤ j) (h2 : b*good ≤ orbit)
    (h3 : c*base ≤ good) (h4 : e*s ≤ base) :
    a*(b*(c*(e*s))) ≤ j := by
  exact (mul_le_mul_of_nonneg_left
    ((mul_le_mul_of_nonneg_left
      ((mul_le_mul_of_nonneg_left h4 hc).trans h3) hb).trans h2) ha).trans h1
theorem projection (x y z l : ℝ) (hz : 0 < z)
    (h : l*x*z ≤ y*z) : l*x ≤ y := by
  exact le_of_mul_le_mul_right h hz
#print axioms chain
#print axioms projection
end Orbit1524
