import Mathlib.Tactic.Linarith
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Real.Basic
open Finset
namespace Depth1572
theorem row {ι : Type} (s : Finset ι) (w : ι → ι → ℝ) (x : ι → ℝ)
    (h : ∀ i j, 0 ≤ w i j) (hs : ∀ i j, w i j = w j i)
    (hr : ∀ i ∈ s, ∑ j ∈ s, w i j ≤ 4) :
    ∑ i ∈ s, ∑ j ∈ s, w i j * (x i * x j) ≤ 4 * ∑ i ∈ s, (x i)^2 := by
  have p : ∑ i ∈ s, ∑ j ∈ s, w i j * (x i)^2 ≤ 4 * ∑ i ∈ s, (x i)^2 := by
    rw [mul_sum]
    apply sum_le_sum
    intro i hi
    rw [← sum_mul]
    exact mul_le_mul_of_nonneg_right (hr i hi) (sq_nonneg _)
  have q : ∑ i ∈ s, ∑ j ∈ s, w i j * (x j)^2 ≤ 4 * ∑ i ∈ s, (x i)^2 := by
    rw [sum_comm]
    refine le_trans ?_ p
    apply sum_le_sum
    intro i _
    apply sum_le_sum
    intro j _
    rw [hs j i]
  have r : 2*(∑ i ∈ s, ∑ j ∈ s, w i j * (x i * x j)) ≤
      (∑ i ∈ s, ∑ j ∈ s, w i j * (x i)^2) + (∑ i ∈ s, ∑ j ∈ s, w i j * (x j)^2) := by
    rw [mul_sum, ← sum_add_distrib]
    apply sum_le_sum
    intro i _
    rw [mul_sum, ← sum_add_distrib]
    apply sum_le_sum
    intro j _
    nlinarith [mul_nonneg (h i j) (sq_nonneg (x i-x j))]
  linarith
#print axioms row
end Depth1572
