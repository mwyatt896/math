import Mathlib.Tactic.Linarith
import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
set_option autoImplicit false
namespace Spectral1392
theorem oneStep (x r : ℝ) (n : ℕ) (hx : 0 ≤ x) (hu : x ≤ 1)
    (hr : r ≤ x^n) : (n:ℝ)*r*(1-x^2) ≤ 2*(1-r) := by
  have geo : ∀ m : ℕ, (m:ℝ)*x^m*(1-x) ≤ 1-x^m := by
    intro m
    induction m with
    | zero => simp
    | succ m ih =>
      rw [pow_succ, Nat.cast_succ]
      have h1 := mul_le_mul_of_nonneg_left ih hx
      nlinarith [mul_nonneg (sub_nonneg.mpr hu)
        (sub_nonneg.mpr (pow_le_one₀ hx hu (n:=m)))]
  have h2 := mul_le_mul_of_nonneg_left hr (Nat.cast_nonneg (α:=ℝ) n)
  have h3 := mul_le_mul_of_nonneg_left (show 1-x^2 ≤ 2*(1-x) by nlinarith [sq_nonneg (1-x)])
    (mul_nonneg (Nat.cast_nonneg (α:=ℝ) n) (pow_nonneg hx n))
  nlinarith [mul_le_mul_of_nonneg_right h2 (show 0 ≤ 1-x^2 by nlinarith), geo n]

theorem transfer (mass core err h a d cross : ℝ)
    (hc : mass ≤ core + err + cross)
    (hp : cross ≤ h*a + h*d) :
    mass ≤ core + err + h*(a+d) := by linarith

#print axioms oneStep
#print axioms transfer
end Spectral1392
