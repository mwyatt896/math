import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Linarith

namespace YMRecurrence
open Finset

/-- Retain the terminal shell while telescoping the recurrence. -/
theorem balance (s e : ℕ → ℝ) (q : ℝ) (n : ℕ)
    (step : ∀ i < n, s (i+1) ≤ q*s i + e i) :
    (1-q)*(∑ i ∈ range (n+1), s i) + q*s n ≤ s 0 + ∑ i ∈ range n, e i := by
  induction n with
  | zero => simp; linarith
  | succ n ih =>
    have prev := ih (fun i hi => step i (Nat.lt_succ_of_lt hi))
    have last := step n (Nat.lt_succ_self n)
    rw [sum_range_succ, sum_range_succ e]
    linarith

theorem shellSum (s e : ℕ → ℝ) (q E : ℝ) (n : ℕ)
    (hq : 0 ≤ q) (h1 : q < 1) (hs : ∀ i, 0 ≤ s i)
    (step : ∀ i < n, s (i+1) ≤ q*s i + e i)
    (budget : ∑ i ∈ range n, e i ≤ E) :
    ∑ i ∈ range (n+1), s i ≤ (s 0 + E)/(1-q) := by
  apply (le_div_iff₀ (sub_pos.mpr h1)).mpr
  linarith [balance s e q n step, mul_nonneg hq (hs n)]

#print axioms balance
#print axioms shellSum
end YMRecurrence
