import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace Cell1416
theorem pair (h a b u v : ℝ) (p : a^2 ≤ (1-h^2)*u)
    (q : b^2 ≤ (1-h^2)*v) :
    (a-b)^2 ≤ 2*(1-h^2)*(u+v) := by nlinarith [sq_nonneg (a+b)]
theorem mixture (s w v : ℝ) (p : s*w ≤ 2*(1-s)*v) :
    s*(v+w) ≤ (2-s)*v := by linarith
theorem step (s w v k : ℝ) (hs : 0 < s) (h : s*(v+w) ≤ (2-s)*v)
    (hk : s*k = 1) : v+w ≤ (2*k-1)*v := by
  apply le_of_mul_le_mul_left _ hs
  have e : s*k*v = 1*v := by rw [hk]
  nlinarith only [h, e]
#print axioms pair
#print axioms mixture
#print axioms step
end Cell1416
