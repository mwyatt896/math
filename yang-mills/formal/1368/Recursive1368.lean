import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace Recursive1368

theorem step (err loss cost next : ℝ) (h : next + loss = err + cost)
    (hl : 0 ≤ loss) : next ≤ err + cost := by linarith

theorem linearCost (err cost : ℕ → ℝ) (D : ℝ) (n : ℕ)
    (start : err 0 = 0)
    (stepCost : ∀ i, err (i+1) ≤ err i + cost i)
    (budget : ∀ i, cost i ≤ D) :
    err n ≤ n * D := by
  induction n with
  | zero => simp [start]
  | succ n ih =>
    push_cast
    linarith [stepCost n, budget n]

theorem overlap (err next cost loss drop : ℝ)
    (h : next + loss = err + cost)
    (hd : drop ≤ 2*cost + 2*loss) :
    2*next + drop ≤ 2*err + 4*cost := by linarith

theorem rate (err D a C d : ℝ) (n : ℕ)
    (low : d ≤ err) (high : err ≤ n * D)
    (ha : 0 ≤ a) (hD : 0 ≤ D) (time : a * n ≤ C) :
    a*d ≤ C*D := by
  calc
    a*d ≤ a*(n*D) := mul_le_mul_of_nonneg_left (low.trans high) ha
    _ = (a*n)*D := by ring
    _ ≤ C*D := mul_le_mul_of_nonneg_right time hD

#print axioms step
#print axioms linearCost
#print axioms overlap
#print axioms rate
end Recursive1368
