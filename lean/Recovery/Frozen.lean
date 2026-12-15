import Mathlib.Order.PiLex
import Mathlib.Algebra.Order.Group.PiLex
import Mathlib.Algebra.Order.Group.Int
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Finset.Max
import Mathlib.Data.Finset.Prod
import Mathlib.Topology.Instances.Discrete
import Mathlib.Topology.Compactness.Compact
import Mathlib.Topology.Constructions
/-!
Rigidity of a recurrent finite-type language. All geometric inputs are explicit.
No assumption of injectivity, entropy, or absence of defects occurs in the general theorem.
The pattern-minimization argument is related to A. Callard, thesis, Prop. 8.13.
-/
namespace HatRigidity
open Set

variable {G A : Type} [AddCommGroup G]

def OccursAt (x z : G → A) (K : Finset G) (g : G) : Prop :=
  ∀ u ∈ K, z (g + u) = x u

def CommonLanguage (X : Set (G → A)) : Prop :=
  ∀ x ∈ X, ∀ K : Finset G, ∀ z ∈ X, ∃ g : G, OccursAt x z K g

def UniformLanguage (X : Set (G → A)) : Prop :=
  ∀ x ∈ X, ∀ K : Finset G, ∃ B : Finset G,
    ∀ z ∈ X, ∃ g ∈ B, OccursAt x z K g

def LocalRules (X : Set (G → A)) : Prop :=
  ∃ (D : Finset G) (ok : (↥D → A) → Prop),
    ∀ x, x ∈ X ↔ ∀ t : G, ok (fun d => x (t + d.val))

theorem uniform_of_compact [TopologicalSpace A] [DiscreteTopology A]
    {X : Set (G → A)} (hX : IsCompact X) (h : CommonLanguage X) :
    UniformLanguage X := by
  intro x hx K
  let U : G → Set (G → A) := fun g =>
    ⋂ u ∈ K, (fun z : G → A => z (g + u)) ⁻¹' ({x u} : Set A)
  have hu (g : G) : IsOpen (U g) := by
    apply isOpen_biInter_finset
    intro u _
    exact (isOpen_discrete _).preimage (continuous_apply _)
  have hc : X ⊆ ⋃ g, U g := by
    intro z hz
    obtain ⟨g,hg⟩ := h x hx K z hz
    exact mem_iUnion.mpr ⟨g, mem_iInter₂.mpr (fun i hi => hg i hi)⟩
  obtain ⟨B,hB⟩ := hX.elim_finite_subcover U hu hc
  refine ⟨B, ?_⟩
  intro z hz
  obtain ⟨g,hg,hocc⟩ := mem_iUnion₂.mp (hB hz)
  exact ⟨g,hg,fun i hi => mem_iInter₂.mp hocc i hi⟩

variable [LinearOrder G]

/-- Every check that can see a change in F lies inside this finite window. -/
def collar (F D : Finset G) : Finset G :=
  F ∪ F.biUnion (fun u => D.biUnion (fun d => D.image (fun e => u-d+e)))

theorem mem_collar {F D : Finset G} {t : G} (d e : ↥D)
    (h : t + d.val ∈ F) : t + e.val ∈ collar F D := by
  apply Finset.mem_union.mpr
  right
  refine Finset.mem_biUnion.mpr ⟨_,h,Finset.mem_biUnion.mpr ⟨_,d.property,?_⟩⟩
  exact Finset.mem_image.mpr ⟨_,e.property,by rw [add_sub_cancel_right]⟩

def splice (F : Finset G) (g : G) (z y : G → A) : G → A :=
  fun p => if p-g ∈ F then y (p-g) else z p

theorem splice_valid {D F : Finset G} {ok : (↥D → A) → Prop}
    {x y z : G → A} {g : G}
    (heq : ∀ u ∈ collar F D, u ∉ F → x u = y u)
    (hy : ∀ t : G, ok (fun d => y (t + d.val)))
    (hz : ∀ t : G, ok (fun d => z (t + d.val)))
    (ho : OccursAt x z (collar F D) g) :
    ∀ t : G, ok (fun d => splice F g z y (t + d.val)) := by
  intro t
  by_cases h : ∃ d : ↥D, t - g + d.val ∈ F
  · obtain ⟨d,hd⟩ := h
    have eq : (fun e : ↥D => splice F g z y (t + e.val)) =
        (fun e : ↥D => y (t - g + e.val)) := by
      funext e
      simp only [splice, ← sub_add_eq_add_sub]
      split
      · rfl
      · rename_i hne
        have a := ho _ (mem_collar d e hd)
        rw [← add_assoc,add_sub_cancel] at a
        exact a.trans (heq _ (mem_collar d e hd) hne)
    rw [eq]
    exact hy _
  · have eq : (fun e : ↥D => splice F g z y (t + e.val)) =
        (fun e : ↥D => z (t + e.val)) := by
      funext e
      simp only [splice, ← sub_add_eq_add_sub, if_neg (show t - g + e.val ∉ F from
        fun he => h ⟨e,he⟩)]
    rw [eq]
    exact hz _

variable [IsOrderedAddMonoid G] [LinearOrder A] [Fintype A]

theorem cannot_decrease {X : Set (G → A)} (hr : UniformLanguage X)
    (hs : LocalRules X) {x y : G → A} (hx : x ∈ X) (hy : y ∈ X)
    {F : Finset G} (heq : ∀ p, p ∉ F → x p = y p)
    (u : G) (hu : u ∈ F) (hfirst : ∀ p, p < u → x p = y p) :
    ¬ y u < x u := by
  classical
  intro hlt
  obtain ⟨D,ok,hD⟩ := hs
  obtain ⟨B,hB⟩ := hr x hx (collar F D)
  let W := B.biUnion (fun g => F.image (fun p => g+p))
  let read : (G → A) → (↥W → A) := fun w i => w i.val
  obtain ⟨v,⟨z,hz,rfl⟩,hmin⟩ := Set.exists_min_image (read '' X)
    (fun s => toLex s) (Set.toFinite _) ⟨_,x,hx,rfl⟩
  obtain ⟨g,hg,ho⟩ := hB z hz
  have legal : splice F g z y ∈ X := (hD _).mpr
    (splice_valid (ok:=ok) (fun u _ => heq u) ((hD _).mp hy) ((hD _).mp hz) ho)
  apply (not_lt_of_ge (hmin _ ⟨_,legal,rfl⟩))
  let i : ↥W := ⟨g+u, Finset.mem_biUnion.mpr ⟨g,hg,Finset.mem_image.mpr ⟨_,hu,rfl⟩⟩⟩
  refine ⟨i, ?_, ?_⟩
  · intro j hj
    change j.val < g+u at hj
    change splice F g z y j.val = z j.val
    unfold splice
    split
    · rename_i hF
      have hh := ho (j.val-g) (Finset.mem_union.mpr (Or.inl hF))
      rw [add_sub_cancel] at hh
      exact (hfirst _ (sub_lt_iff_lt_add'.mpr hj)).symm.trans hh.symm
    · rfl
  · change splice F g z y (g+u) < z (g+u)
    rw [ho _ (Finset.mem_union.mpr (Or.inl hu))]
    simpa only [splice,add_sub_cancel_left,if_pos hu] using hlt

theorem frozen {X : Set (G → A)} (hr : UniformLanguage X) (hs : LocalRules X)
    {x y : G → A} (hx : x ∈ X) (hy : y ∈ X)
    (D : Finset G) (heq : ∀ p, p ∉ D → x p = y p) : x = y := by
  classical
  by_contra hxy
  let F := D.filter (fun p => x p ≠ y p)
  have off (p : G) (hp : p ∉ F) : x p = y p := by
    by_contra ne
    exact hp (Finset.mem_filter.mpr ⟨by by_contra hn; exact ne (heq p hn),ne⟩)
  have hF : F.Nonempty := by
    by_contra h
    exact hxy (funext fun p => off p (fun hp => h ⟨p,hp⟩))
  let u := F.min' hF
  have hu : u ∈ F := F.min'_mem hF
  have first : ∀ p, p < u → x p = y p :=
    fun p hp => off p (fun h => (not_le_of_gt hp) (F.min'_le _ h))
  rcases lt_or_gt_of_ne (Finset.mem_filter.mp hu).2 with h|h
  · exact cannot_decrease hr hs hy hx (fun p hp => (off p hp).symm)
      u hu (fun p hp => (first p hp).symm) h
  · exact cannot_decrease hr hs hx hy off u hu first h

end HatRigidity
