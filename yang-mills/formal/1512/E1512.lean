import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace E1512

theorem compression (d e m z : ℝ) (h : m = 1-e)
    (hz : z ≤ d*m^2 + (m-m^2)) : z ≤ d*(1-e)^2+e*(1-e) := by
  subst m
  linarith

theorem coverage (d e L c z : ℝ) (hL : 0 ≤ L)
    (hz : z ≤ d*(1-e)^2+e*(1-e)) (hc : c ≤ e + L*z) :
    c ≤ L*d*(1-e)^2 + (1+L)*e-L*e^2 := by
  linarith only [hc, mul_le_mul_of_nonneg_left hz hL]

theorem budget (g b w d : ℝ) (hw : 0 < w)
    (h : g ≤ w*d+b) : (g-b)/w ≤ d := by
  apply (div_le_iff₀ hw).mpr
  linarith

theorem pair (x y z q : ℝ) (hq : 0 ≤ q) (h : z ≤ 2*q*x*y) :
    x^2+y^2+z ≤ (1+q)*(x^2+y^2) := by
  linarith only [h, mul_nonneg hq (sq_nonneg (x-y))]

theorem physical (g b w d a c : ℝ) (hw : 0 < w)
    (h : g ≤ w*d+b) (hc : a*c*w ≤ g-b) : a*c ≤ d := by
  exact le_trans ((le_div_iff₀ hw).mpr hc) (budget g b w d hw h)

#print axioms compression
#print axioms coverage
#print axioms budget
#print axioms pair
#print axioms physical
end E1512
