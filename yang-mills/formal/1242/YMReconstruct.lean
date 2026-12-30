import Mathlib.Algebra.Group.Hom.Defs
import Mathlib.Data.Finset.Basic
import Mathlib.Data.Fintype.Basic

namespace YMReconstruct
variable {ι M : Type*} [AddCommGroup M]
variable (Q : ι → M →+ M) (r : ι → M)
  (idem : ∀ i x, Q i (Q i x) = Q i x)
  (comm : ∀ i j x, Q i (Q j x) = Q j (Q i x))
  (fixed : ∀ i, Q i (r i) = r i)
  (compat : ∀ i j, Q i (r j) = Q j (r i))
include idem comm fixed compat

/-- Solve all prescribed components on any finite set of indices. -/
theorem reconstruct (s : Finset ι) : ∃ f : M, ∀ i ∈ s, Q i f = r i := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨0, by simp⟩
  | @insert i s _ ih =>
    obtain ⟨f, hf⟩ := ih
    refine ⟨f + (r i - Q i f), ?_⟩
    intro j hj
    rw [map_add, map_sub]
    rcases Finset.mem_insert.mp hj with rfl | hj
    · rw [fixed, idem, add_comm, sub_add_cancel]
    · rw [comm j i, hf j hj, compat j i, sub_self, add_zero]

theorem simultaneous [Fintype ι] : ∃ f : M, ∀ i, Q i f = r i := by
  obtain ⟨f, hf⟩ := reconstruct Q r idem comm fixed compat Finset.univ
  exact ⟨f, fun i => hf i (Finset.mem_univ i)⟩

#print axioms reconstruct
#print axioms simultaneous
end YMReconstruct
