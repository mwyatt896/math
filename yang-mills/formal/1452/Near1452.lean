import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace Near1452

theorem four (x y d : ℝ) (hd : d^2 = 2) :
    (x + y + d*x)^2 ≤ (4 + 2*d)*(x^2 + y^2) := by
  have h : (d^2 - 2) * (x^2 + y^2) = 0 := by rw [hd]; ring
  nlinarith only [h, sq_nonneg (x - (1+d)*y)]

theorem plane (a k e d : ℝ) (hk : 0 < k) (ha : 4*a^2 ≤ 2+d)
    (hp : k*(1-a^2) ≤ e) :
    k*(2-d)/4 ≤ e := by
  nlinarith [mul_le_mul_of_nonneg_left ha hk.le]

theorem floor (x s k c : ℝ)
    (hx : 0 ≤ x) (her : 2*x*s ≤ 1-x) (h : c*k ≤ s) :
    x*(1+2*c*k) ≤ 1 := by
  nlinarith [mul_le_mul_of_nonneg_left h hx]

#print axioms four
#print axioms plane
#print axioms floor
end Near1452
