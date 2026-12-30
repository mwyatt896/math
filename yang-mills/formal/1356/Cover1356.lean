import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace Cover1356
theorem pairBound (v x y r : ℝ) (hv : 0 ≤ v) (hp : 0 ≤ x+y) (hr : 0 ≤ r)
    (cs : (x+y)^2 ≤ v*((x+y)+r*(x+y))) :
    (1-r)*v ≤ (v-x)+(v-y) := by
  by_cases h : x+y ≤ 0
  · nlinarith
  have c : x+y ≤ v*(1+r) := by
    by_contra! p
    nlinarith [mul_pos (lt_of_not_ge h) (sub_pos.mpr p)]
  linarith

theorem telescope (v e p : ℕ → ℝ) (D : ℝ) (n : ℕ)
    (step : ∀ i, p (i+1) * v (i+1) ≤ p i * (e i + v i))
    (cost : ∀ i, p i * e i ≤ D) (start : v 0 = 0) :
    p n * v n ≤ n * D := by
  induction n with
  | zero => simp [start]
  | succ n ih =>
    push_cast
    linarith [step n, cost n]

theorem coverage (v e p : ℕ → ℝ) (D c : ℝ) (n : ℕ)
    (step : ∀ i, p (i+1) * v (i+1) ≤ p i * (e i + v i))
    (cost : ∀ i, p i * e i ≤ D) (start : v 0 = 0)
    (vv : 0 ≤ v n) (lower : c ≤ p n) :
    c * v n ≤ n * D := by
  exact (mul_le_mul_of_nonneg_right lower vv).trans (telescope v e p D n step cost start)
#print axioms pairBound
#print axioms telescope
#print axioms coverage
end Cover1356
