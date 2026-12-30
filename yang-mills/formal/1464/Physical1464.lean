import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace Physical1464

theorem step (x y b k : ℝ) (h : 2*k*(y-b) ≤ x-y) :
    (1+2*k)*y ≤ x+2*k*b := by linarith

theorem telescope (x y b k : ℝ) (w : ℕ → ℝ)
    (h0 : ∀ i, 0 ≤ w i) (n : ℕ)
    (h : (1+2*k)*y ≤ x+2*k*b) :
    w n*((1+2*k)*y) ≤ w n*x + w n*(2*k*b) := by
  rw [← mul_add]; exact mul_le_mul_of_nonneg_left h (h0 n)

theorem iterate (q e : ℝ) (x : ℕ → ℝ)
    (hq : 0 ≤ q) (h : ∀ i, x (i+1) ≤ q*x i + (1-q)*e) (n : ℕ) :
    x n ≤ q^n*(x 0-e)+e := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ]
    nlinarith only [h n, mul_le_mul_of_nonneg_left ih hq]

#print axioms step
#print axioms telescope
#print axioms iterate
end Physical1464
