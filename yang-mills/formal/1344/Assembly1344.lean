import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Defs

namespace Assembly1344
open Finset
variable (e g : ℕ → ℝ) (he : ∀ i, 0 ≤ e i) (hg : ∀ i, 0 ≤ g i)
  (step : ∀ i, g i * e i ≤ e i - e (i+1))

include he hg step in
theorem accumulated (n : ℕ) :
    (1 + ∑ i ∈ range n, g i) * e n ≤ e 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    have m : e (n+1) ≤ e n := by linarith [step n, mul_nonneg (hg n) (he n)]
    have s : 0 ≤ ∑ i ∈ range n, g i := sum_nonneg fun i _ => hg i
    rw [sum_range_succ]
    linarith [step n, mul_le_mul_of_nonneg_left m s, mul_le_mul_of_nonneg_left m (hg n)]

include he hg step in
theorem block (n : ℕ) (k : ℝ) (budget : k ≤ ∑ i ∈ range n, g i) :
    (1 + k) * e n ≤ e 0 :=
  le_trans (mul_le_mul_of_nonneg_right (add_le_add_right budget 1) (he n))
    (accumulated e g he hg step n)

theorem split (a b c r s : ℝ) (c0 : 0 ≤ c)
    (gain : c * b ≤ s) (cover : a * r ≤ b) :
    (c * a) * r ≤ s := by
  rw [mul_assoc]
  exact (mul_le_mul_of_nonneg_left cover c0).trans gain

#print axioms accumulated
#print axioms block
#print axioms split
end Assembly1344
