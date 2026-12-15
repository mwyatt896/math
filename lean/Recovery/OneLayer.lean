import Components
import Redundancy

namespace HatRigidity
open GeometricInfo

/-- A walk through differing sites. In the geometric application each edge
is a triangular-lattice step. This definition imposes no bound on length. -/
inductive DiffWalk (adj : Site → Site → Prop) (x y : Code) : Site → Site → Prop where
  | nil {p} : x p ≠ y p → DiffWalk adj x y p p
  | cons {p q r} : x p ≠ y p → adj p q → DiffWalk adj x y q r → DiffWalk adj x y p r

theorem DiffWalk.start {adj : Site → Site → Prop} {x y : Code} {p q : Site}
    (h : DiffWalk adj x y p q) : x p ≠ y p := by
  cases h with
  | nil d => exact d
  | cons d _ _ => exact d

/-- A walk through disagreements cannot cross a complete agreeing layer. -/
theorem DiffWalk.side {adj : Site → Site → Prop} {x y : Code} {p q : Site}
    (h : DiffWalk adj x y p q) (layer : Site → ℕ)
    (step : ∀ a b, adj a b → layer a ≤ layer b + 1 ∧ layer b ≤ layer a + 1)
    (j : ℕ) (agree : ∀ a, layer a = j + 1 → x a = y a) :
    layer p ≤ j ↔ layer q ≤ j := by
  induction h with
  | nil _ => exact Iff.rfl
  | @cons a b c d edge tail ih =>
    have ha : layer a ≠ j + 1 := fun e => d (agree a e)
    have hb : layer b ≠ j + 1 := fun e => tail.start (agree b e)
    obtain ⟨h1,h2⟩ := step a b edge
    exact Iff.trans (by omega : layer a ≤ j ↔ layer b ≤ j) ih

variable {Q : Type}

/-- The full legal space is specified by unique coverage of each kite.
The predicate depends only on the kite, the site and its symbol. -/
def ExactCover (Y : Set Code) (covers : Q → Site → Fin 13 → Prop) : Prop :=
  ∀ x : Code, x ∈ Y ↔ ∀ k, ∃! p, covers k p (x p)

/-- External geometric input checked separately in code/one_layer.py.
A change of supplier has a path of differing sites between its endpoints. -/
def SupplierPaths (Y : Set Code) (covers : Q → Site → Fin 13 → Prop)
    (adj : Site → Site → Prop) : Prop :=
  ∀ x ∈ Y, ∀ y ∈ Y, ∀ k p q, covers k p (x p) → covers k q (y q) →
    p ≠ q → DiffWalk adj x y p q

/-- Splicing at a single agreeing layer preserves exact coverage. -/
theorem one_layer_splice {Y : Set Code} {covers : Q → Site → Fin 13 → Prop}
    {adj : Site → Site → Prop} (full : ExactCover Y covers)
    (paths : SupplierPaths Y covers adj) (layer : Site → ℕ)
    (step : ∀ a b, adj a b → layer a ≤ layer b + 1 ∧ layer b ≤ layer a + 1)
    {x y : Code} (hx : x ∈ Y) (hy : y ∈ Y)
    (j : ℕ) (agree : ∀ a, layer a = j + 1 → x a = y a) :
    (fun a => if layer a ≤ j then x a else y a) ∈ Y := by
  apply (full _).mpr
  intro k
  obtain ⟨p,hp,up⟩ := (full _).mp hx k
  obtain ⟨q,hq,uq⟩ := (full _).mp hy k
  have same : layer p ≤ j ↔ layer q ≤ j := by
    by_cases e : p = q
    · rw [e]
    · exact (paths x hx y hy k p q hp hq e).side layer step j agree
  by_cases inside : layer p ≤ j
  · refine ⟨p, by simpa only [if_pos inside] using hp, ?_⟩
    intro r h
    by_cases hr : layer r ≤ j
    · exact up r (by simpa only [if_pos hr] using h)
    · have e := uq r (by simpa only [if_neg hr] using h)
      exact (hr (e.symm ▸ same.mp inside)).elim
  · have outside : ¬ layer q ≤ j := fun h => inside (same.mpr h)
    refine ⟨q, by simpa only [if_neg outside] using hq, ?_⟩
    intro r h
    by_cases hr : layer r ≤ j
    · have e := up r (by simpa only [if_pos hr] using h)
      exact (inside (e ▸ hr)).elim
    · exact uq r (by simpa only [if_neg hr] using h)

/-- Clean recovery. The finite window W contains everything up to the
inner side of the agreeing level. Only level j+1 must be observed. -/
theorem one_layer (X : Bool → Set Code)
    (hc : ∀ i, IsCompact (X i)) (hr : ∀ i, CommonLanguage (X i))
    (hs : ∀ i, LocalRules (X i))
    {covers : Q → Site → Fin 13 → Prop} {adj : Site → Site → Prop}
    (full : ExactCover (⋃ i, X i) covers)
    (paths : SupplierPaths (⋃ i, X i) covers adj) (layer : Site → ℕ)
    (step : ∀ a b, adj a b → layer a ≤ layer b + 1 ∧ layer b ≤ layer a + 1)
    {x y : Code} (hx : x ∈ ⋃ i, X i) (hy : y ∈ ⋃ i, X i)
    (j : ℕ) (W : Finset Site) (cover : ∀ p, layer p ≤ j → p ∈ W)
    (agree : ∀ a, layer a = j + 1 → x a = y a) :
    ∀ a, layer a ≤ j → x a = y a := by
  have hz := one_layer_splice full paths layer step hx hy j agree
  have he := registered X hc hr hs hz hy W (by
    intro p hp
    exact if_neg (fun h => hp (cover p h)))
  intro a ha
  simpa only [if_pos ha] using congrFun he a

/-- Width 2e+s+1 for e incorrect exterior readings and s flagged losses.
The geometric application sets layer to distance from the finite hole. -/
theorem one_layer_repair (X : Bool → Set Code)
    (hc : ∀ i, IsCompact (X i)) (hr : ∀ i, CommonLanguage (X i))
    (hs : ∀ i, LocalRules (X i))
    {covers : Q → Site → Fin 13 → Prop} {adj : Site → Site → Prop}
    (full : ExactCover (⋃ i, X i) covers)
    (paths : SupplierPaths (⋃ i, X i) covers adj) (layer : Site → ℕ)
    (step : ∀ a b, adj a b → layer a ≤ layer b + 1 ∧ layer b ≤ layer a + 1)
    (e s : ℕ) (W : Finset Site)
    (cover : ∀ p, layer p ≤ 2*e+s+1 → p ∈ W) :
    Robust (fun x : ↥(⋃ i, X i) => fun i : {p // layer p = 0} => x.val i.val)
      (fun x => x.val)
      (W.filter (fun p => 0 < layer p ∧ layer p ≤ 2*e+s+1)) e s := by
  let R := fun j : ℕ => W.filter (fun p => layer p = j+1)
  apply disjoint_repair _ _ _ _ _ R
  · intro j hj p hp
    obtain ⟨hw,hl⟩ := Finset.mem_filter.mp hp
    exact Finset.mem_filter.mpr ⟨hw,by omega,by omega⟩
  · intro i j _ _ p hp hq
    obtain ⟨_,h1⟩ := Finset.mem_filter.mp hp
    obtain ⟨_,h2⟩ := Finset.mem_filter.mp hq
    omega
  · intro j hj x y he
    funext a
    apply one_layer X hc hr hs full paths layer step x.property y.property j W
    · intro p h
      exact cover p (by omega)
    · intro p h
      exact he p (Finset.mem_filter.mpr ⟨cover _ (by omega),h⟩)
    · exact a.property.symm ▸ Nat.zero_le j

#print axioms one_layer
#print axioms one_layer_repair
end HatRigidity
