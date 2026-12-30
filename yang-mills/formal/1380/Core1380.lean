import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace Core1380
theorem productStep (k i p q : ℝ) (hk : 1 ≤ k) (hi : 0 ≤ i) (hik : i+1 ≤ k)
    (hp : 0 ≤ p) (hb : p*(49*k^2-i) ≤ 49*k^2)
    (hq : q*(49*k^2) ≤ p*(49*k^2+1)) :
    q*(49*k^2-(i+1)) ≤ 49*k^2 := by
  have h : 0 < 49*k^2 := by nlinarith
  have hz : 0 ≤ 49*k^2-(i+1) := by nlinarith
  apply le_of_mul_le_mul_right _ h
  nlinarith only [mul_le_mul_of_nonneg_right hq hz, mul_le_mul_of_nonneg_right hb h.le,
    mul_nonneg hp (show 0 ≤ i+1 by linarith)]
theorem residual (k v d : ℝ) (hk : 1 ≤ k) (hv : 0 ≤ v)
    (h : (288*k-7)*v ≤ 288*k*d) : 281*v ≤ 288*d := by
  apply le_of_mul_le_mul_right _ (show 0 < k by linarith)
  nlinarith
#print axioms productStep
#print axioms residual
end Core1380
