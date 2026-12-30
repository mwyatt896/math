import YMLiftCost
open Finset YMLiftCost
namespace YMJointCount
variable {L P : Type} [DecidableEq L] [Fintype P]
variable (S : P → Square L)
  (degree : ∀ j, (univ.filter fun p => j ∈ edges (S p)).card ≤ 6)
include degree

/-- Count the six initial faces directly. Each has at most three further
links, and each of those meets at most five additional faces. -/
theorem sharp (i : P) :
    (univ.filter fun k => ∃ p, (S i).a ∈ edges (S p) ∧
      ¬ Disjoint (edges (S p)) (edges (S k))).card ≤ 96 := by
  classical
  let a := (S i).a
  let N := fun x => univ.filter fun p => x ∈ edges (S p)
  let M := fun p => ((edges (S p)).erase a).biUnion fun x => (N x).erase p
  have size (p : P) : (edges (S p)).card ≤ 4 := by
    unfold edges
    exact (card_insert_le _ _).trans (Nat.succ_le_succ
      ((card_insert_le _ _).trans (Nat.succ_le_succ
        ((card_insert_le _ _).trans (Nat.succ_le_succ (card_singleton _).le)))))
  have hm (p) (hp : p ∈ N a) : (M p).card ≤ 15 := by
    have h3 : ((edges (S p)).erase a).card ≤ 3 := by
      rw [card_erase_of_mem (mem_filter.mp hp).2]
      exact Nat.sub_le_sub_right (size p) 1
    refine le_trans (card_biUnion_le_card_mul _ _ 5 ?_) (Nat.mul_le_mul_right 5 h3)
    intro x hx
    have hxp : p ∈ N x := mem_filter.mpr ⟨mem_univ _, (mem_erase.mp hx).2⟩
    rw [card_erase_of_mem hxp]
    exact Nat.sub_le_sub_right (degree x) 1
  have sub : (univ.filter fun k => ∃ p, a ∈ edges (S p) ∧
      ¬ Disjoint (edges (S p)) (edges (S k))) ⊆ N a ∪ (N a).biUnion M := by
    intro k hk
    obtain ⟨p,hp,h⟩ := (mem_filter.mp hk).2
    obtain ⟨x,hx,hy⟩ := not_disjoint_iff.mp h
    have hp' : p ∈ N a := mem_filter.mpr ⟨mem_univ _,hp⟩
    by_cases he : x = a
    · exact mem_union_left _ (mem_filter.mpr ⟨mem_univ _,he ▸ hy⟩)
    by_cases he' : k = p
    · exact mem_union_left _ (he'.symm ▸ hp')
    exact mem_union_right _ (mem_biUnion.mpr ⟨p,hp',mem_biUnion.mpr
      ⟨x,mem_erase.mpr ⟨he,hx⟩,mem_erase.mpr ⟨he',mem_filter.mpr ⟨mem_univ _,hy⟩⟩⟩⟩)
  refine (card_le_card sub).trans ((card_union_le _ _).trans ?_)
  have h : (N a).card ≤ 6 := degree a
  exact Nat.add_le_add h ((card_biUnion_le_card_mul (N a) M 15 hm).trans
    (Nat.mul_le_mul_right 15 h))

theorem bound (i : P) :
    (univ.filter fun k => ∃ p, (S i).a ∈ edges (S p) ∧
      ¬ Disjoint (edges (S p)) (edges (S k))).card ≤ 144 :=
  (sharp S degree i).trans (by decide)

#print axioms sharp
#print axioms bound
end YMJointCount
