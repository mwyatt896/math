import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
namespace YMShell
variable {P : Type*} [Fintype P] (c : P → ℝ) (d : P → ℕ) (n : ℕ) (h : ∀ p, d p < n)
include h

theorem sum_shells :
    (∑ p, c p) = ∑ i ∈ Finset.range n, ∑ p ∈ Finset.univ.filter (fun p => d p = i), c p := by
  simp_rw [Finset.sum_filter]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro p _
  rw [Finset.sum_eq_single (d p)]
  · simp
  · intro i _ hi; simp [Ne.symm hi]
  · simp [h p]

theorem abs_sum_shells :
    |∑ p, c p| ≤ ∑ i ∈ Finset.range n, |∑ p ∈ Finset.univ.filter (fun p => d p = i), c p| := by
  rw [sum_shells c d n h]
  exact Finset.abs_sum_le_sum_abs _ _

#print axioms sum_shells
#print axioms abs_sum_shells
end YMShell
