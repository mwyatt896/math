import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace Audit1404

theorem angle (b r : ℝ) (hr : 0 ≤ r) (hu : r < 1)
    (h : r^2*(1-r^2) ≤ b^2/12*(1-r^2)) : r^2 ≤ b^2/12 := by
  apply le_of_mul_le_mul_right h
  nlinarith

theorem positiveMargin (b a : ℝ) (ha : a^2 ≤ b^2/12)
    (h : 27*b^2 < 1) : 0 < 1-18*a := by
  by_contra! hn
  nlinarith

theorem plane (a x y t : ℝ) (ha : 0 ≤ a)
    (ht : -(a*x*y) ≤ t ∨ a*x*y ≤ t) :
    -(a*(x^2+y^2)) ≤ 2*t := by
  rcases ht with h|h
  · nlinarith only [h, mul_nonneg ha (sq_nonneg (x-y))]
  · nlinarith only [h, mul_nonneg ha (sq_nonneg (x+y))]

theorem sweep (d v delta D : ℝ) (hd : 0 < d)
    (hc : d * (v-delta) ≤ 18^2 * delta)
    (h : delta ≤ 4 * (9 * D)) : d*v/(36*(324+d)) ≤ D := by
  apply (div_le_iff₀ (show 0 < 36*(324+d) by linarith)).mpr
  nlinarith only [hc,mul_le_mul_of_nonneg_left h (show 0 ≤ 324+d by linarith)]

#print axioms angle
#print axioms positiveMargin
#print axioms plane
#print axioms sweep
end Audit1404
