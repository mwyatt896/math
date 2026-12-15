import Components
import Redundancy

namespace HatRigidity
open GeometricInfo

/-- layer is distance to a finite erased set. One scope per elementary kite,
with candidate-anchor diameter at most two. The geometry is input data.
All errors and erasures here are on exterior symbols. -/
theorem repair (X : Bool → Set Code)
    (hc : ∀ i, IsCompact (X i)) (hr : ∀ i, CommonLanguage (X i))
    (hs : ∀ i, LocalRules (X i))
    {Q : Type} (scope : Q → Finset Site) (ok : ∀ q, (↥(scope q) → Fin 13) → Prop)
    (full : ∀ x : Code, x ∈ ⋃ i, X i ↔ ∀ q, ok q (fun i => x i.val))
    (layer : Site → ℕ)
    (span : ∀ q, ∀ u v : ↥(scope q), layer u.val ≤ layer v.val + 2)
    (e s : ℕ) (W : Finset Site)
    (cover : ∀ p, layer p ≤ 2*(2*e+s+1) → p ∈ W) :
    Robust (fun x : ↥(⋃ i, X i) => fun i : {p // layer p = 0} => x.val i.val)
      (fun x => x.val)
      (W.filter (fun p => 0 < layer p ∧ layer p ≤ 2*(2*e+s+1))) e s := by
  let R := fun j : ℕ => W.filter (fun p => 2*j < layer p ∧ layer p ≤ 2*j+2)
  apply disjoint_repair _ _ _ _ _ R
  · intro j hj p hp
    obtain ⟨hw,hlo,hhi⟩ := Finset.mem_filter.mp hp
    exact Finset.mem_filter.mpr ⟨hw,by omega,by omega⟩
  · intro i j _ _ p h h'
    obtain ⟨_,h1,h2⟩ := Finset.mem_filter.mp h
    obtain ⟨_,h3,h4⟩ := Finset.mem_filter.mp h'
    omega
  · intro j hj x y he
    let z : Code := fun p => if layer p ≤ 2*j then x.val p else y.val p
    have hz : z ∈ ⋃ i, X i := by
      apply (full _).mpr
      intro q
      by_cases h : ∃ v : ↥(scope q), layer v.val ≤ 2*j
      · obtain ⟨v,hv⟩ := h
        have eq : (fun i : ↥(scope q) => z i.val) = (fun i => x.val i.val) := by
          funext i
          have hi := span q i v
          unfold z
          split
          · rfl
          · exact (he i.val (Finset.mem_filter.mpr
              ⟨cover _ (by omega),by omega,by omega⟩)).symm
        rw [eq]
        exact (full _).mp x.property q
      · have eq : (fun i : ↥(scope q) => z i.val) = (fun i => y.val i.val) := by
          funext i
          exact if_neg (fun hi => h ⟨i,hi⟩)
        rw [eq]
        exact (full _).mp y.property q
    have hh := registered X hc hr hs hz y.property W (by
      intro p hp
      have hl : ¬ layer p ≤ 2*j := fun h => hp (cover _ (by omega))
      exact if_neg hl)
    funext i
    simpa only [z,i.property,Nat.zero_le,if_true] using congrFun hh i.val

#print axioms repair
end HatRigidity
