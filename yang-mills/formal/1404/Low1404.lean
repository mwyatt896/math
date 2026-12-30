import Mathlib.Tactic.Linarith
import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
set_option autoImplicit false
namespace Low1404

theorem smoothLoss (x : ℝ) (n : ℕ) (hx : 0 ≤ x) (hu : x ≤ 1) :
    ((n:ℝ)+1)*(x^2)^n*(1-x^2) ≤ 1-(x^2)^(n+1) := by
  have a : 0 ≤ x^2 := sq_nonneg _
  have b : x^2 ≤ 1 := by nlinarith
  induction n with
  | zero => simp
  | succ n ih =>
    have h := mul_le_mul_of_nonneg_left ih a
    have w := mul_nonneg (sub_nonneg.mpr b)
      (sub_nonneg.mpr (pow_le_one₀ a b (n:=n+1)))
    rw [pow_succ (x^2) (n+1), Nat.cast_succ, pow_succ (x^2) n]
    rw [pow_succ (x^2) n] at h w
    nlinarith only [h, w]

theorem aggregate (z b h d r : ℝ) (hz : z^2 ≤ (b+r*h)^2)
    (hb : b^2 ≤ 9*d*h^2) (hb' : 0 ≤ b) (hh : 0 ≤ h) (hr : 0 ≤ r)
    (hu : 0 ≤ z) (s : ℝ) (hs : 0 ≤ s) (hd : d ≤ s^2) :
    z ≤ (3*s+r)*h := by
  have w : b ≤ 3*s*h := by
    nlinarith [mul_le_mul_of_nonneg_right hd (sq_nonneg h),
      mul_nonneg hs hh]
  have y : 0 ≤ b+r*h := add_nonneg hb' (mul_nonneg hr hh)
  nlinarith

theorem propagatedError (f g a b ε δ : ℝ) (hf : f ≤ g+a)
    (hg : g ≤ ε*b) (ha : a ≤ δ*b) : f ≤ (ε+δ)*b := by linarith
#print axioms smoothLoss
#print axioms aggregate
#print axioms propagatedError
end Low1404
