import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Fintype.Basic
import Mathlib.Tactic.NormNum

namespace YMIncidence
open Finset
variable {E P : Type} [Fintype E] [Fintype P] [DecidableEq E]

theorem column (F : P → Finset E) (size : ∀ p, (F p).card ≤ 4)
    (degree : ∀ j, (univ.filter fun p => j ∈ F p).card ≤ 6) (j : E) :
    (∑ i ∈ univ.erase j, ((univ.filter fun p => i ∈ F p ∧ j ∈ F p).card : ℝ)) ≤ 18 := by
  let S := univ.filter fun p => j ∈ F p
  have count (i : E) :
      ((univ.filter fun p => i ∈ F p ∧ j ∈ F p).card : ℝ) =
      ∑ p ∈ S, if i ∈ F p then (1 : ℝ) else 0 := by
    rw [← sum_filter]
    simp [S, filter_filter, and_comm]
  simp_rw [count]
  rw [sum_comm]
  calc
    _ ≤ ∑ _p ∈ S, (3 : ℝ) := by
      apply sum_le_sum
      intro p hp
      have hj := (mem_filter.mp hp).2
      have eq : ((univ.erase j).filter fun i => i ∈ F p) = (F p).erase j := by
        ext i
        simp
      rw [← sum_filter, eq, sum_const, nsmul_eq_mul, mul_one]
      have hc := card_erase_of_mem hj
      have hs := size p
      have ht : ((F p).erase j).card ≤ 3 := by omega
      exact_mod_cast ht
    _ ≤ 18 := by
      rw [sum_const, nsmul_eq_mul]
      have hd : (S.card : ℝ) ≤ 6 := by exact_mod_cast degree j
      exact (mul_le_mul_of_nonneg_right hd (by norm_num : (0 : ℝ) ≤ 3)).trans (by norm_num)

#print axioms column
end YMIncidence
