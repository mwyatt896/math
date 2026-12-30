import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
namespace YMPatch
open Finset
variable {I P : Type} [Fintype I] [Fintype P] [DecidableEq I]
theorem assemble (u : I → ℝ) (C : I → I → ℝ) (w : P → I → ℝ) (a : P → I → I → ℝ)
    (k δ : ℝ) (hu : ∀ i, 0 ≤ u i) (hd : 0 ≤ δ)
    (cover : ∀ i, ∑ p, w p i ≤ k)
    (pairs : ∀ i j, i ≠ j → (∑ p, a p i j) * C i j ≤ C i j)
    (patch : ∀ p, -δ * (∑ i, w p i * u i) ≤
      ∑ i, ∑ j ∈ univ.erase i, a p i j * C i j) :
    -(δ*k) * (∑ i, u i) ≤ ∑ i, ∑ j ∈ univ.erase i, C i j := by
  have hc : (∑ p, ∑ i, w p i * u i) ≤ k * ∑ i, u i := by
    rw [sum_comm, mul_sum]
    apply sum_le_sum
    intro i _
    rw [← sum_mul]
    exact mul_le_mul_of_nonneg_right (cover i) (hu i)
  have hp := sum_le_sum (s := univ) (fun p _ => patch p)
  rw [← mul_sum, sum_comm (f := fun p i => ∑ j ∈ univ.erase i, a p i j * C i j)] at hp
  refine le_trans ?_ (le_trans hp ?_)
  · nlinarith [mul_le_mul_of_nonneg_left hc hd]
  · apply sum_le_sum
    intro i _
    rw [sum_comm]
    apply sum_le_sum
    intro j hj
    rw [← sum_mul]
    exact pairs i j (mem_erase.mp hj).1.symm
#print axioms assemble
end YMPatch
