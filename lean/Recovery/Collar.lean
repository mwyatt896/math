import Components
namespace HatRigidity
/-- A check-width exterior suffices for exact recovery across the whole union. -/
theorem ring_recovery (X : Bool → Set Code)
    (hc : ∀ i, IsCompact (X i)) (hr : ∀ i, CommonLanguage (X i))
    (hs : ∀ i, LocalRules (X i)) (D : Finset Site) (ok : (↥D → Fin 13) → Prop)
    (full : ∀ x : Code, x ∈ ⋃ i, X i ↔ ∀ t : Site, ok (fun d => x (t+d.val)))
    {x y : Code} (hx : x ∈ ⋃ i, X i) (hy : y ∈ ⋃ i, X i)
    (F : Finset Site) (h : ∀ p ∈ collar F D, p ∉ F → x p = y p) :
    ∀ p ∈ F, x p = y p := by
  have valid : splice F 0 x y ∈ ⋃ i, X i := (full _).mpr
    (splice_valid (ok:=ok) (g:=0) (z:=x) h ((full _).mp hy)
      ((full _).mp hx) (fun u _ => by simp))
  have hw := registered X hc hr hs hx valid F (fun p hp => by simp [splice,hp])
  intro p hp
  simpa only [splice,sub_zero,if_pos hp] using congrFun hw p
#print axioms ring_recovery
end HatRigidity
