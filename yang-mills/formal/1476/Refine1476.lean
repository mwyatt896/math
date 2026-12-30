import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace Refine1476
theorem contraction (l t r : ℝ) (hl : l ≤ t) (hu : t ≤ 1)
    (hr : 0 ≤ r) : (1-t)^2*r ≤ (1-l)^2*r :=
  mul_le_mul_of_nonneg_right (by nlinarith) hr
theorem recurrence (n : ℕ) (D : ℕ → ℝ) (s : ℝ) (hs : 0 ≤ s)
    (step : ∀ i < n, D (i+1) ≤ s * D i) : D n ≤ s^n * D 0 := by
  induction n with
  | zero => simp
  | succ i ih =>
    rw [pow_succ, mul_comm (s^i) s, mul_assoc]
    exact (step i (Nat.lt_succ_self i)).trans
      (mul_le_mul_of_nonneg_left (ih fun j hj => step j (Nat.lt_succ_of_lt hj)) hs)
theorem residualGain (k a b s : ℝ)
    (hd : k - 2*a + b ≤ s*k) (hp : 0 ≤ b) :
    (1-s)*k ≤ 2*a - b ∧ (1-s)*k*b ≤ a^2 := by
  have h : (1-s)*k ≤ 2*a-b := by linarith
  exact ⟨h, (mul_le_mul_of_nonneg_right h hp).trans (by nlinarith [sq_nonneg (a-b)])⟩
#print axioms contraction
#print axioms recurrence
#print axioms residualGain
end Refine1476
