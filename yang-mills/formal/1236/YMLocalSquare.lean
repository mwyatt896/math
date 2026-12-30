import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.Linarith

namespace YMLocalSquare
open scoped RealInnerProductSpace
open Finset
variable {H I : Type} [NormedAddCommGroup H] [InnerProductSpace ℝ H] [DecidableEq I]

/-- Exact face expansion. The signed sum counts both orientations. -/
theorem expansion (F : Finset I) (x : I → H) :
    ‖∑ i ∈ F, x i‖ ^ 2 =
      (∑ i ∈ F, ∑ j ∈ F.erase i, ⟪x i, x j⟫) + ∑ i ∈ F, ‖x i‖ ^ 2 := by
  rw [← real_inner_self_eq_norm_sq, sum_inner, ← sum_add_distrib]
  apply sum_congr rfl
  intro i hi
  rw [inner_sum, ← real_inner_self_eq_norm_sq]
  exact (sum_erase_add _ _ hi).symm

theorem criterion (F : Finset I) (Q : I → H → H) (f : H) (q : ℝ) :
    (-q * (∑ i ∈ F, ‖Q i f‖ ^ 2) ≤
      ∑ i ∈ F, ∑ j ∈ F.erase i, ⟪Q i f, Q j f⟫) ↔
    (1-q) * (∑ i ∈ F, ‖Q i f‖ ^ 2) ≤ ‖∑ i ∈ F, Q i f‖ ^ 2 := by
  rw [expansion F (fun i => Q i f)]
  constructor <;> intro h <;> linarith

#print axioms expansion
#print axioms criterion
end YMLocalSquare
