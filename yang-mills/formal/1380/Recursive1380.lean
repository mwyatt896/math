import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace Recursive1380

theorem projectionDrop (u d b : ℝ) (h : u ≤ d+b) (hu : 0 ≤ u) :
    u^2 ≤ 2*d^2 + 2*b^2 := by
  nlinarith [sq_nonneg (d-b)]

theorem total (err : ℕ → ℝ) (C : ℝ) (start : 0 ≤ err 0)
    (cost : ∀ j, err (j+1) ≤ err j + C) (n : ℕ) :
    err n ≤ err 0 + n*C := by
  induction n with
  | zero => simp
  | succ n ih =>
    push_cast
    linarith [cost n]

theorem absorb (E E₀ D r n : ℝ) (h : E ≤ E₀ + n * (2*D + 2*r*E))
    (he : 0 ≤ E) (budget : 4*n*r ≤ 1) : E ≤ 2*E₀ + 4*n*D := by
  linarith [mul_le_mul_of_nonneg_right budget he]

theorem varianceLoss (E E₀ D n : ℝ) (cost : E ≤ 2*E₀ + 4*n*D)
    (full : E = 1) : 1/2 - 2*n*D ≤ E₀ := by linarith

#print axioms projectionDrop
#print axioms total
#print axioms absorb
#print axioms varianceLoss
end Recursive1380
