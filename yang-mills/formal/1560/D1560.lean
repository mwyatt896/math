import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace D1560
theorem directional (s v c r : ℝ) (hs : 0 < s) (hv : 0 ≤ v)
    (h : s^2 ≤ v*(s+2*c)) (hc : 2*c ≤ r*s) :
    (1-r)*v ≤ 2*v-s := by
  apply le_of_mul_le_mul_right _ hs
  nlinarith [mul_le_mul_of_nonneg_left hc hv]
theorem overlap (n a b k d rho : ℝ) (h : (1-rho)*n ≤ 2*a+2*b)
    (ha : a ≤ 19*d) (hb : b ≤ 324*k*d) :
    (1-rho)*n ≤ 2*(19+324*k)*d := by
  linarith
theorem cost (d m e k : ℝ) (hd : 0 ≤ d) (hm : 1/2 ≤ m)
    (he : e ≤ k*d) (hk : 0 ≤ k) :
    d*m^2+e*m ≤ (1+2*k)*d*m^2 := by
  have hp : 0 ≤ m := by linarith
  linarith [mul_le_mul_of_nonneg_right he hp,
    mul_nonneg (mul_nonneg (mul_nonneg hk hd) hp) (show 0 ≤ 2*m-1 by linarith)]
theorem cancel (z l c : ℝ) (hz : 0 < z) (hl : 0 ≤ l)
    (h : z*(1+l) ≤ c*(1-l^2)*(1-l)*z) :
    1 ≤ c*(1-l)^2 := by
  apply le_of_mul_le_mul_right _ (mul_pos hz (show 0 < 1+l by linarith))
  linarith
#print axioms directional
#print axioms overlap
#print axioms cost
#print axioms cancel
end D1560
