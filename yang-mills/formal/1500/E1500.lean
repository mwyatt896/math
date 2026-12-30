import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic

namespace E1500
theorem reflection (G t C D r : ℝ) (hG : 0 < G)
    (h : t^2 ≤ G*D) (cert : r*C*G ≤ t^2) : r*C ≤ D := by
  apply le_of_mul_le_mul_right _ hG
  nlinarith only [h, cert]

theorem trial (G t D : ℝ) (hG : 0 < G) (h : t^2 ≤ G*D) :
    2*t-G ≤ D := by
  apply le_of_mul_le_mul_right _ hG
  nlinarith only [h, sq_nonneg (t-G)]

theorem finite_tail (p r d : ℝ) (h : r ≤ d*p+(1-p)) :
    (1-d)*p ≤ 1-r := by linarith

theorem residual (G t D C z e : ℝ) (h : D-2*t+G ≤ e*C)
    (hD : z*C ≤ D) : (z-e)*C ≤ 2*t-G := by linarith

#print axioms reflection
#print axioms trial
#print axioms finite_tail
#print axioms residual
end E1500
