import Information
namespace GeometricInfo
variable {X L I A : Type} [DecidableEq I] [DecidableEq A]

/-- Independent regions means disjoint sensors. Their values may be correlated. -/
theorem disjoint_repair (M : X → L) (O : X → I → A) (S : Finset I)
    (e s : ℕ) (R : ℕ → Finset I)
    (included : ∀ j < 2*e+s+1, R j ⊆ S)
    (separate : ∀ i j, i < 2*e+s+1 → j < 2*e+s+1 →
      ∀ p ∈ R i, p ∈ R j → i=j)
    (decode : ∀ j < 2*e+s+1, ∀ x y, (∀ p ∈ R j, O x p = O y p) → M x = M y) :
    Robust M O S e s := by
  apply (robust_iff M O S e s).mpr
  intro x y hxy
  let K := Finset.range (2*e+s+1)
  have witness (j : ↥K) : ∃ p ∈ R j.val, O x p ≠ O y p := by
    by_contra! h
    exact hxy (decode j.val (Finset.mem_range.mp j.property) x y h)
  let choose : ↥K → ↥(diff O S x y) := fun j =>
    ⟨(witness j).choose, Finset.mem_filter.mpr
      ⟨included j.val (Finset.mem_range.mp j.property) (witness j).choose_spec.1,
        (witness j).choose_spec.2⟩⟩
  have inj : Function.Injective choose := by
    intro i j eq
    have hp : (witness i).choose = (witness j).choose := congrArg Subtype.val eq
    exact Subtype.ext (separate _ _ (Finset.mem_range.mp i.property)
      (Finset.mem_range.mp j.property) _ (witness i).choose_spec.1
      (hp.symm ▸ (witness j).choose_spec.1))
  have hcard := Finset.card_le_card_of_injective inj
  simpa only [K,Finset.card_range,Nat.succ_le_iff] using hcard

#print axioms disjoint_repair
end GeometricInfo
