import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace F1524

theorem rowBound (c b v : ℝ) (hc : 0 < c) (h : v ≤ (1-b)*(b-c)) :
    4*c*v ≤ (1-c)^2*b^2 := by
  nlinarith [mul_le_mul_of_nonneg_left h hc.le, sq_nonneg ((1+c)*b-2*c)]

theorem relative (c b v e r : ℝ) (hc : 0 < c) (hb : 0 < b) (he : 0 ≤ e)
    (h : v ≤ (1-b)*(b-c)) (hcov : b^2*r ≤ v*e) :
    4*c*r ≤ (1-c)^2*e := by
  apply le_of_mul_le_mul_left _ (pow_pos hb 2)
  nlinarith [mul_le_mul_of_nonneg_right (rowBound c b v hc h) he,
    mul_le_mul_of_nonneg_left hcov hc.le]

theorem regression (p q z t : ℝ) :
    z*(p-2*t*q+t^2*z) = z*p-q^2+(z*t-q)^2 := by
  linarith

theorem deficit (p q z t : ℝ) (hz : 0 < z) :
    p-q^2/z ≤ p-2*t*q+t^2*z := by
  rw [sub_le_comm]
  rw [le_div_iff₀ hz]
  nlinarith [sq_nonneg (z*t-q)]

#print axioms rowBound
#print axioms relative
#print axioms regression
#print axioms deficit
end F1524
