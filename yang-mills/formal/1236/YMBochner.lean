import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.Linarith

namespace YMBochner
open scoped RealInnerProductSpace
open Finset
variable {H I : Type} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
  [Fintype I] [DecidableEq I]

/-- The cross sum counts ordered pairs of distinct indices. -/
theorem coercivity (Q : I → H → H)
    (symm : ∀ i x y, ⟪Q i x, y⟫ = ⟪x, Q i y⟫)
    (idem : ∀ i x, Q i (Q i x) = Q i x) (q : ℝ) (f : H)
    (cross : -q * (∑ i, ‖Q i f‖ ^ 2) ≤
      ∑ i, ∑ j ∈ univ.erase i, ⟪Q i f, Q j f⟫) :
    (1-q) * ⟪∑ i, Q i f, f⟫ ≤ ‖∑ i, Q i f‖ ^ 2 := by
  have diag (i : I) : ⟪Q i f, f⟫ = ‖Q i f‖ ^ 2 := by
    rw [← real_inner_self_eq_norm_sq, symm i f (Q i f), idem, symm i f f]
  have row (i : I) : ⟪Q i f, ∑ j, Q j f⟫ =
      (∑ j ∈ univ.erase i, ⟪Q i f, Q j f⟫) + ‖Q i f‖ ^ 2 := by
    rw [inner_sum, ← real_inner_self_eq_norm_sq]
    exact (sum_erase_add _ _ (mem_univ i)).symm
  rw [← real_inner_self_eq_norm_sq, sum_inner, sum_inner]
  simp_rw [diag, row]
  rw [sum_add_distrib]
  linarith

#print axioms coercivity
end YMBochner
