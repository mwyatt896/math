import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace Parity1392
theorem gram (A F k t D : ℝ) (h0 : 0 ≤ A)
    (h1 : (1-k*t)*A ≤ F) (h2 : F^2 ≤ k*D*A)
    (h3 : 0 ≤ F) : (1-k*t)*F ≤ k*D ∨ F = 0 := by
  by_cases ha : A = 0
  · right
    rw [ha,mul_zero] at h2
    nlinarith
  left
  apply le_of_mul_le_mul_right _ (lt_of_le_of_ne h0 (Ne.symm ha))
  nlinarith only [h2, mul_le_mul_of_nonneg_right h1 h3]
#print axioms gram
end Parity1392
