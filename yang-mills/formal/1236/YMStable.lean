import YMReconstruct
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.Linarith

namespace YMStable
open scoped RealInnerProductSpace
variable {ι E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
variable (Q : ι → E →+ E)
    (idem : ∀ i x, Q i (Q i x) = Q i x)
    (comm : ∀ i j x, Q i (Q j x) = Q j (Q i x))
    (orth : ∀ i x y, ⟪Q i x, y - Q i y⟫ = 0)
include idem comm orth

theorem reduce (s : Finset ι) (x : E) :
    ∃ y : E, (∀ i ∈ s, Q i y = Q i x) ∧
      ‖y‖^2 ≤ ∑ i ∈ s, ‖Q i x‖^2 := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨0, by simp⟩
  | @insert i s hi ih =>
    obtain ⟨y,hy,hn⟩ := ih
    refine ⟨Q i x + (y-Q i y), ?_, ?_⟩
    · intro j hj
      rw [map_add, map_sub]
      rcases Finset.mem_insert.mp hj with rfl | hj
      · rw [idem, idem, sub_self, add_zero]
      · rw [comm j i x, comm j i y, hy j hj, add_sub_cancel]
    · rw [Finset.sum_insert hi, norm_add_sq_real, orth]
      have h := norm_add_sq_real (Q i y) (y-Q i y)
      rw [orth, add_sub_cancel] at h
      linarith [sq_nonneg ‖Q i y‖]

theorem stable [Fintype ι] (r : ι → E)
    (fixed : ∀ i, Q i (r i) = r i)
    (compat : ∀ i j, Q i (r j) = Q j (r i)) :
    ∃ y : E, (∀ i, Q i y = r i) ∧ ‖y‖^2 ≤ ∑ i, ‖r i‖^2 := by
  obtain ⟨x,hx⟩ := YMReconstruct.simultaneous Q r idem comm fixed compat
  obtain ⟨y,hy,hn⟩ := reduce Q idem comm orth Finset.univ x
  refine ⟨y, fun i => (hy i (Finset.mem_univ i)).trans (hx i), ?_⟩
  simpa only [hx] using hn

#print axioms reduce
#print axioms stable
end YMStable
