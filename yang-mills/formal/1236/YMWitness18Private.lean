import YMWitness18Overlap
import YMLiftCost18
import YMJointWilson
open YMFlip YMLiftCost
noncomputable section
namespace YMWitness18
set_option maxHeartbeats 1800000
set_option maxRecDepth 8000

variable {L P : Type} [DecidableEq L] (e : E ↪ L) (A B C D : P → L)

/-- The finite action contains the oriented spectators, has no repetitions or
proper containments of plaquette supports, and at patch links its plaquettes
agree on the patch with elementary integer-lattice squares. -/
structure Regular : Prop where
  contains : ∀ i : I, ∃ p : P,
    YMColumn.faces A B C D p = edges (embedded e i) ∧
    ∀ U, YMProbeGauge.probe (A p) (B p) (C p) (D p) U = YMLiftCost.trace (embedded e i) U
  simple : ∀ p q, YMColumn.faces A B C D p ⊆ YMColumn.faces A B C D q → p = q
  localFaces : ∀ (x : E) (p : P), e x ∈ YMColumn.faces A B C D p →
    ∃ f ∈ YMFlip.faces x.val, ∀ y : E, e y ∈ YMColumn.faces A B C D p ↔ y.val ∈ x.val :: f

theorem outerBoundary {j : Link} {i : I} (hm : j ∈ outer i.val) : j ∈ boundary i.val := by
  simp only [outer,List.mem_cons,List.not_mem_nil,or_false] at hm
  simp only [boundary,List.mem_cons,List.not_mem_nil,or_false]
  rcases hm with h | h
  · rcases (squares _ (List.mem_toFinset.mp i.property)).2.2.2.2.2 with hm | hm
    · exact Or.inr (Or.inl (h.trans hm.2.symm))
    · exact Or.inl (h.trans hm.2.symm)
  · exact Or.inr (Or.inr h)

theorem edgeBoundary (x : E) (i : I) :
    e x ∈ edges (embedded e i) ↔ x.val ∈ boundary i.val := by
  simp only [edges,embedded,Finset.mem_insert,Finset.mem_singleton,EmbeddingLike.apply_eq_iff_eq]
  simp only [S,Subtype.ext_iff,boundary,List.mem_cons,List.not_mem_nil,or_false]

theorem edgeSource (x : L) (i : I) (hx : x ∈ edges (embedded e i)) :
    ∃ y : E, e y = x ∧ y.val ∈ boundary i.val := by
  have he : ∃ y : E, e y = x := by
    simp only [edges,embedded,Finset.mem_insert,Finset.mem_singleton] at hx
    rcases hx with rfl | rfl | rfl | rfl <;> exact ⟨_,rfl⟩
  obtain ⟨y,rfl⟩ := he
  exact ⟨y,rfl,(edgeBoundary e y i).mp hx⟩

theorem localPrivate (reg : Regular e A B C D) (j : J) (i k : I)
    (hi : j.val ∈ outer i.val) (hk : j.val ∈ outer k.val) (hne : i ≠ k) :
    ∃ u p, YMJointWilson.Private A B C D (embedded e i) (embedded e k) u p := by
  have h₁ := outerBoundary (i := i) hi
  have h₂ := outerBoundary (i := k) hk
  obtain ⟨hlen,_,_,hpj,hpi,_,_,_,_,hu⟩ :=
    privateOpposite (List.mem_toFinset.mp i.property) (List.mem_toFinset.mp k.property)
      (fun he => hne (Subtype.ext he)) h₁ h₂
  let u := opposite i.val j.val
  have hm : u ∈ patchSet := by
    change u ∈ boundary i.val at hpi
    simp only [boundary,List.mem_cons,List.not_mem_nil,or_false] at hpi
    rcases hpi with h | h | h | h
    · exact h.symm ▸ (patch i).1
    · exact h.symm ▸ (patch i).2.1
    · exact h.symm ▸ (patch i).2.2.1
    · exact h.symm ▸ (patch i).2.2.2
  let x : E := ⟨u,hm⟩
  have hno : x.val ∉ boundary k.val := by
    intro h
    have hj : j.val ∈ common i.val k.val :=
      List.mem_filter.mpr ⟨h₁,List.contains_iff_mem.mpr h₂⟩
    have hx : x.val ∈ common i.val k.val :=
      List.mem_filter.mpr ⟨hpi,List.contains_iff_mem.mpr h⟩
    obtain ⟨z,hz⟩ := List.length_eq_one_iff.mp hlen
    rw [hz,List.mem_singleton] at hj hx
    exact hpj (hx.trans hj.symm)
  obtain ⟨p,hp,hr⟩ := reg.contains i
  refine ⟨e x,p,(edgeBoundary e x i).mpr hpi,
    fun h => hno ((edgeBoundary e x k).mp h),?_,hr,?_⟩
  · rw [hp]
    exact Finset.not_disjoint_iff.mpr ⟨e (κ j),
      (edgeBoundary e (κ j) i).mpr h₁,(edgeBoundary e (κ j) k).mpr h₂⟩
  · intro q hq hqx
    obtain ⟨f,hf,hmf⟩ := reg.localFaces x q hqx
    obtain ⟨z,hzq,hzk⟩ := Finset.not_disjoint_iff.mp hq
    obtain ⟨y,rfl,hyk⟩ := edgeSource e z k hzk
    have hy := (hmf y).mp hzq
    have hyf : y.val ∈ f := (List.mem_cons.mp hy).resolve_left (fun he => hno (he ▸ hyk))
    have heq := hu f hf ⟨y.val,hyf,hyk⟩
    apply Eq.symm
    apply reg.simple
    rw [hp]
    intro z hz
    obtain ⟨w,rfl,hw⟩ := edgeSource e z i hz
    exact (hmf w).mpr ((heq w.val).mpr hw)

#print axioms outerBoundary
#print axioms edgeBoundary
#print axioms edgeSource
#print axioms localPrivate
end YMWitness18
