import Frozen
namespace HatRigidity
open Set
variable {G A : Type} [AddCommGroup G] [LinearOrder G]

omit [LinearOrder G] in
theorem shift_in {X : Set (G → A)} (hs : LocalRules X)
    {x : G → A} (hx : x ∈ X) (r : G) : (fun i => x (r+i)) ∈ X := by
  obtain ⟨D,ok,hD⟩ := hs
  apply (hD _).mpr
  intro t
  simpa only [add_assoc] using (hD _).mp hx (r+t)

/-- Every local check for X can be tested entirely away from F by recurrence in Y. -/
theorem transfer [Infinite G] {X Y : Set (G → A)} (sx : LocalRules X)
    (sy : LocalRules Y) (ry : UniformLanguage Y)
    {x y : G → A} (hx : x ∈ X) (hy : y ∈ Y) (F : Finset G)
    (he : ∀ p, p ∉ F → x p = y p) : y ∈ X := by
  obtain ⟨D,ok,hD⟩ := sx
  apply (hD _).mpr
  intro t
  let K := D.image (fun d => t+d)
  obtain ⟨B,hB⟩ := ry y hy K
  let bad := F.biUnion (fun p => B.biUnion (fun g => K.image (fun u => p-(g+u))))
  obtain ⟨r,hr⟩ := Infinite.exists_notMem_finset bad
  obtain ⟨g,hg,ho⟩ := hB _ (shift_in sy hy r)
  have hw : (fun d : ↥D => y (t+d.val)) =
      (fun d : ↥D => x (r+g+t+d.val)) := by
    funext d
    have hk : t+d.val ∈ K := Finset.mem_image.mpr ⟨_,d.property,rfl⟩
    have hn : r+(g+(t+d.val)) ∉ F := by
      intro hp
      exact hr (Finset.mem_biUnion.mpr ⟨_,hp,Finset.mem_biUnion.mpr ⟨_,hg,
        Finset.mem_image.mpr ⟨_,hk,add_sub_cancel_right _ _⟩⟩⟩)
    simp only [add_assoc]
    exact (ho _ hk).symm.trans (he _ hn).symm
  rw [hw]
  exact (hD _).mp hx _

variable [IsOrderedAddMonoid G] [LinearOrder A] [Fintype A]

theorem family_frozen [Infinite G] [TopologicalSpace A] [DiscreteTopology A]
    {I : Type} (X : I → Set (G → A))
    (hc : ∀ i, IsCompact (X i)) (hr : ∀ i, CommonLanguage (X i))
    (hs : ∀ i, LocalRules (X i)) {x y : G → A}
    (hx : x ∈ ⋃ i, X i) (hy : y ∈ ⋃ i, X i)
    (F : Finset G) (he : ∀ p, p ∉ F → x p = y p) : x = y := by
  obtain ⟨i,hi⟩ := mem_iUnion.mp hx
  obtain ⟨j,hj⟩ := mem_iUnion.mp hy
  have recX := fun k => uniform_of_compact (hc k) (hr k)
  exact frozen (recX i) (hs i) hi (transfer (hs i) (hs j) (recX j) hi hj F he) F he

abbrev Site := Lex (Fin 2 → ℤ)
abbrev Code := Site → Fin 13

/-- The symbolic conclusion for the two registered Hat components.
The geometric identification and language hypotheses are external inputs. -/
theorem registered (X : Bool → Set Code)
    (hc : ∀ i, IsCompact (X i)) (hr : ∀ i, CommonLanguage (X i))
    (hs : ∀ i, LocalRules (X i)) {x y : Code}
    (hx : x ∈ ⋃ i, X i) (hy : y ∈ ⋃ i, X i)
    (F : Finset Site) (he : ∀ p, p ∉ F → x p = y p) : x = y := by
  letI : Infinite Site := Infinite.of_injective
    (fun n : ℤ => toLex (fun _ : Fin 2 => n))
    (fun _ _ h => congrFun (congrArg ofLex h) 0)
  exact family_frozen X hc hr hs hx hy F he

#print axioms registered
end HatRigidity
