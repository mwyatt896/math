import YMWitness18Weights
import YMLiftCost
open YMFlip
noncomputable section
namespace YMWitness18
set_option maxHeartbeats 1000000
set_option maxRecDepth 8000

theorem visible (i : I) :
    i.val = a i.val ∨ i.val = b i.val ∨ i.val = c i.val ∨ i.val = d i.val := by
  rcases (squares _ (List.mem_toFinset.mp i.property)).2.2.2.2.2 with h | h
  · exact Or.inl h.1.symm
  · exact Or.inr (Or.inl h.1.symm)

theorem touches {i : I} {j : J} (hw : 0 < weight i j) :
    j.val = a i.val ∨ j.val = b i.val ∨ j.val = c i.val ∨ j.val = d i.val := by
  have h := charged hw
  simp only [outer, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with h | h
  · rcases (squares _ (List.mem_toFinset.mp i.property)).2.2.2.2.2 with hm | hm
    · exact Or.inr (Or.inl (h.trans hm.2.symm))
    · exact Or.inl (h.trans hm.2.symm)
  · exact Or.inr (Or.inr h)

theorem distinct4 (i : I) :
    a i.val ≠ b i.val ∧ a i.val ≠ c i.val ∧ a i.val ≠ d i.val ∧
    b i.val ≠ c i.val ∧ b i.val ≠ d i.val ∧ c i.val ≠ d i.val := by
  have hi := List.mem_toFinset.mp i.property
  obtain ⟨hab,hac,hcd,_,ho,_,hc,_,hd⟩ := separated hi
  have ho' : i.val ≠ other i.val := fun h => ho (h ▸ hi)
  have hc' : i.val ≠ c i.val := fun h => hc (h ▸ hi)
  have hd' : i.val ≠ d i.val := fun h => hd (h ▸ hi)
  rcases (squares _ hi).2.2.2.2.2 with ⟨ha,hb⟩ | ⟨hb,ha⟩
  · rw [ha,hb]; exact ⟨ho',hc',hd',hab,hac,hcd⟩
  · rw [ha,hb]; exact ⟨ho'.symm,hab,hac,hc',hd',hcd⟩

def patchSet : Finset Link := insert central (neighbors.toFinset ∪ supports.toFinset)
abbrev E := ↥patchSet

def ι (i : I) : E := ⟨i.val, Finset.mem_insert_of_mem (Finset.mem_union_left _ i.property)⟩
def κ (j : J) : E := ⟨j.val, Finset.mem_insert_of_mem (Finset.mem_union_right _ j.property)⟩

theorem injι : Function.Injective ι := fun _ _ h => Subtype.ext (congrArg (fun x : E => x.val) h)
theorem injκ : Function.Injective κ := fun _ _ h => Subtype.ext (congrArg (fun x : E => x.val) h)
theorem disjoint (i : I) (j : J) : ι i ≠ κ j := by
  intro h
  have he : i.val = j.val := congrArg (fun x : E => x.val) h
  exact (outsideStar (List.mem_toFinset.mp j.property)).2 (he ▸ List.mem_toFinset.mp i.property)

theorem patch (i : I) :
    a i.val ∈ patchSet ∧ b i.val ∈ patchSet ∧ c i.val ∈ patchSet ∧ d i.val ∈ patchSet := by
  have hi := List.mem_toFinset.mp i.property
  have hp : ∀ j ∈ outer i.val, j ∈ patchSet :=
    fun j hj => Finset.mem_insert_of_mem (Finset.mem_union_right _
      (List.mem_toFinset.mpr (List.mem_flatMap.mpr ⟨i.val,hi,hj⟩)))
  have hp0 : i.val ∈ patchSet := Finset.mem_insert_of_mem (Finset.mem_union_left _ i.property)
  have ho := hp (other i.val) (by simp [outer])
  have hc := hp (c i.val) (by simp [outer])
  have hd := hp (d i.val) (by simp [outer])
  rcases (squares _ hi).2.2.2.2.2 with ⟨ha,hb⟩ | ⟨hb,ha⟩
  · rw [ha,hb]; exact ⟨hp0,ho,hc,hd⟩
  · rw [ha,hb]; exact ⟨ho,hp0,hc,hd⟩

def S (i : I) : YMLiftCost.Square E where
  a := ⟨a i.val,(patch i).1⟩
  b := ⟨b i.val,(patch i).2.1⟩
  c := ⟨c i.val,(patch i).2.2.1⟩
  d := ⟨d i.val,(patch i).2.2.2⟩
  diff := by
    simp only [ne_eq, Subtype.mk.injEq]
    exact distinct4 i

theorem edgeI (i : I) : ι i ∈ YMLiftCost.edges (S i) := by
  simp only [YMLiftCost.edges,S,ι,Finset.mem_insert,Finset.mem_singleton,Subtype.ext_iff]
  exact visible i

theorem edgeJ (i : I) (j : J) (hw : 0 < weight i j) :
    κ j ∈ YMLiftCost.edges (S i) := by
  simp only [YMLiftCost.edges,S,κ,Finset.mem_insert,Finset.mem_singleton,Subtype.ext_iff]
  exact touches hw

#print axioms visible
#print axioms touches
#print axioms distinct4
#print axioms injι
#print axioms injκ
#print axioms disjoint
#print axioms patch
#print axioms edgeI
#print axioms edgeJ
end YMWitness18
