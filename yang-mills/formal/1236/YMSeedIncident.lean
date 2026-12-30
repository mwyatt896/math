import YMSeedHaar
open Finset YMLiftCost
noncomputable section
namespace YMSeed.Wilson

def planes (i : Axis) : Finset Directions :=
  univ.filter fun q => q.val.1 = i ∨ q.val.2 = i

theorem three : ∀ i, (planes i).card = 3 := by decide

variable (n : ℕ) [NeZero n] (hn : 1 < n)

def options (e : Edge n) (u : Directions) : Finset (Face n) :=
  {(e.1,u), (e.1 - Pi.single (if u.val.1 = e.2 then u.val.2 else u.val.1) 1,u)}

omit [NeZero n] in
theorem through (e : Edge n) (p : Face n) (he : e ∈ edges (square n hn p)) :
    p ∈ (planes e.2).biUnion (options n e) := by
  obtain ⟨x,⟨⟨i,j⟩,h⟩⟩ := p
  change i < j at h
  refine mem_biUnion.mpr ⟨⟨(i,j),h⟩,?_⟩
  simp only [edges,square,mem_insert,mem_singleton] at he
  rcases he with rfl|rfl|rfl|rfl <;>
    simp [planes,options,a,b,c,d,ne_of_lt h] <;> apply mem_filter.mpr <;> simp

theorem degree (e : Edge n) :
    (univ.filter (fun p => e ∈ edges (square n hn p))).card ≤ 6 := by
  apply le_trans (card_le_card (show _ ⊆ (planes e.2).biUnion (options n e)
    from fun p hp => through n hn e p (mem_filter.mp hp).2))
  refine le_trans (card_biUnion_le_card_mul _ _ 2 ?_) (by rw [three])
  intro u _
  unfold options
  exact le_trans (card_insert_le _ _) (by simp)
#print axioms three
#print axioms through
#print axioms degree
end YMSeed.Wilson

namespace YMSeed.Haar
variable {L P : Type} [DecidableEq L] [Fintype P]
    (S : P → Square L)

def active (i : P) : Finset P :=
  univ.filter (fun k => ¬ Disjoint (edges (S i)) (edges (S k)))

theorem member (i : P) : i ∈ active S i := by
  apply mem_filter.mpr
  exact ⟨mem_univ _,not_disjoint_iff.mpr ⟨(S i).a,by simp [edges],by simp [edges]⟩⟩

theorem count (deg : ∀ e, (univ.filter (fun p => e ∈ edges (S p))).card ≤ 6)
    (i : P) : (active S i).card ≤ 21 := by
  classical
  let A := fun e => (univ.filter fun p => e ∈ edges (S p)).erase i
  have ha (e : L) (he : e ∈ edges (S i)) : (A e).card ≤ 5 := by
    have hm : i ∈ univ.filter (fun p => e ∈ edges (S p)) := mem_filter.mpr ⟨mem_univ _,he⟩
    unfold A
    rw [card_erase_of_mem hm]
    exact Nat.sub_le_sub_right (deg e) 1
  have sub : active S i ⊆ insert i ((edges (S i)).biUnion A) := by
    intro k hk
    obtain ⟨e,h₁,h₂⟩ := not_disjoint_iff.mp (mem_filter.mp hk).2
    by_cases h : k = i
    · exact mem_insert.mpr (.inl h)
    · exact mem_insert.mpr (.inr (mem_biUnion.mpr
        ⟨e,h₁,mem_erase.mpr ⟨h,mem_filter.mpr ⟨mem_univ _,h₂⟩⟩⟩))
  refine le_trans (card_le_card sub) (le_trans (card_insert_le _ _) ?_)
  have h := card_biUnion_le_card_mul (edges (S i)) A 5 ha
  rw [four] at h
  omega

#print axioms member
#print axioms count
end YMSeed.Haar
