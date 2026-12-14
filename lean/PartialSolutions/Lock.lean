import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.SDiff
import Mathlib.Data.Finset.Union

/-! A table-independent limitation of reducing the exterior radius to one. -/
namespace Lock
variable {X : Type} [DecidableEq X]

/-- The unprojected zero row and rows containing each selector pair are
mandatory even if the deletion witnesses are replaced adversarially.
The conclusion concerns any center and any deleted coordinates. -/
theorem rigid (T B C : Finset X) (W : Finset X → Prop)
    (start : W ∅)
    (pairs : ∀ i ∈ T, ∀ j ∈ T, i ≠ j → ∃ v, W v ∧ i ∈ v ∧ j ∈ v)
    (radius : ∀ v, W v → ((v \ (B ∪ C)) ∪ (C \ (B ∪ v))).card ≤ 1) :
    T.card ≤ B.card + 2 := by
  have z := radius ∅ start
  simp at z
  have small : (T \ (B ∪ C)).card ≤ 1 := by
    by_contra! h
    obtain ⟨i, hi, j, hj, diff⟩ := Finset.one_lt_card.mp h
    obtain ⟨hit, hic⟩ := Finset.mem_sdiff.mp hi
    obtain ⟨hjt, hjc⟩ := Finset.mem_sdiff.mp hj
    obtain ⟨v, hv, iv, jv⟩ := pairs i hit j hjt diff
    apply (not_lt_of_ge (radius v hv))
    exact Finset.one_lt_card.mpr ⟨i, Finset.mem_union_left _ (Finset.mem_sdiff.mpr ⟨iv,hic⟩),
      j, Finset.mem_union_left _ (Finset.mem_sdiff.mpr ⟨jv,hjc⟩), diff⟩
  have size : T.card ≤ (T \ (B ∪ C)).card + (B ∪ C).card := Finset.card_le_card_sdiff_add_card
  have bc : (B ∪ C).card ≤ B.card + 1 := by
    have eq : B ∪ C = B ∪ (C \ B) := by
      ext i
      by_cases h : i ∈ B <;> simp [h]
    rw [eq]
    exact (Finset.card_union_le _ _).trans (Nat.add_le_add_left z _)
  omega

#print axioms rigid
end Lock
