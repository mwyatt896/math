import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Filter
import Mathlib.Data.Finset.Max
import Mathlib.Data.Finset.Prod
import Mathlib.Data.Fintype.Card

/-! Hamming diameter, projection and disjoint supports for finite binary words. -/
namespace Diameter

abbrev Word (I : Type) := I → Bool
variable {I : Type} [Fintype I]

def diff (x y : Word I) : Finset I := Finset.univ.filter (fun i => x i ≠ y i)

def dist (x y : Word I) : ℕ := (diff x y).card

/-- Differences from x outside the coordinates where x and y disagree. -/
def exterior (x y z : Word I) : Finset I :=
  Finset.univ.filter (fun i => x i = y i ∧ x i ≠ z i)

theorem mem_diff {x y : Word I} {i : I} : i ∈ diff x y ↔ x i ≠ y i := by
  simp [diff]

theorem mem_exterior {x y z : Word I} {i : I} :
    i ∈ exterior x y z ↔ x i = y i ∧ x i ≠ z i := by
  simp [exterior]

/-- Every differing endpoint coordinate contributes one. Every exterior
    discrepancy contributes two. -/
theorem distance_sum (x y z : Word I) :
    dist x y + 2 * (exterior x y z).card = dist x z + dist y z := by
  classical
  have inter : diff x z ∩ diff y z = exterior x y z := by
    ext i
    rw [Finset.mem_inter, mem_diff, mem_diff, mem_exterior]
    cases x i <;> cases y i <;> cases z i <;> decide
  have joint : diff x z ∪ diff y z = diff x y ∪ exterior x y z := by
    ext i
    rw [Finset.mem_union, Finset.mem_union, mem_diff, mem_diff, mem_diff, mem_exterior]
    cases x i <;> cases y i <;> cases z i <;> decide
  have hd : Disjoint (diff x y) (exterior x y z) :=
    Finset.disjoint_left.mpr fun _ h k => (mem_diff.mp h) (mem_exterior.mp k).1
  have hs := Finset.card_union_add_card_inter (diff x z) (diff y z)
  rw [joint, inter, Finset.card_union_of_disjoint hd] at hs
  unfold dist
  omega

/-- A set has Hamming diameter at most d. -/
def Bounded (s : Finset (Word I)) (d : ℕ) : Prop :=
  ∀ x ∈ s, ∀ y ∈ s, dist x y ≤ d

/-- A diametral pair controls every exterior support. -/
theorem projection {s : Finset (Word I)} {x y : Word I} (hx : x ∈ s) (hy : y ∈ s)
    (maximal : Bounded s (dist x y)) :
    ∀ z ∈ s, (exterior x y z).card ≤ dist x y / 2 := by
  intro z hz
  have := distance_sum x y z
  have h₁ := maximal x hx z hz
  have h₂ := maximal y hy z hz
  omega

/-- The exceptional coordinates are precisely those of a longest pair. -/
theorem choose_pair {s : Finset (Word I)} {d : ℕ} (hs : s.Nonempty) (hb : Bounded s d) :
    ∃ x ∈ s, ∃ y ∈ s, (diff x y).card ≤ d ∧ Bounded s (dist x y) ∧
      ∀ z ∈ s, (exterior x y z).card ≤ d / 2 := by
  obtain ⟨u, hu⟩ := hs
  have ne : (s ×ˢ s).Nonempty := ⟨(u,u), Finset.mem_product.mpr ⟨hu,hu⟩⟩
  obtain ⟨⟨x,y⟩, hxy, hmax⟩ :=
    Finset.exists_max_image (s ×ˢ s) (fun p => dist p.1 p.2) ne
  obtain ⟨hx,hy⟩ := Finset.mem_product.mp hxy
  have hm : Bounded s (dist x y) := fun a ha b h => hmax (a,b) (Finset.mem_product.mpr ⟨ha,h⟩)
  have up := hb x hx y hy
  refine ⟨x,hx,y,hy,up,hm,?_⟩
  intro z hz
  exact (projection hx hy hm z hz).trans (Nat.div_le_div_right up)

theorem three {s : Finset (Word I)} (hs : s.Nonempty) (hb : Bounded s 3) :
    ∃ x ∈ s, ∃ y ∈ s, (diff x y).card ≤ 3 ∧ Bounded s (dist x y) ∧
      ∀ z ∈ s, (exterior x y z).card ≤ 1 :=
  choose_pair hs hb

theorem four {s : Finset (Word I)} (hs : s.Nonempty) (hb : Bounded s 4) :
    ∃ x ∈ s, ∃ y ∈ s, (diff x y).card ≤ 4 ∧ Bounded s (dist x y) ∧
      ∀ z ∈ s, (exterior x y z).card ≤ 2 :=
  choose_pair hs hb

/-- Two disjoint exterior supports that exhaust the distance budget leave
    no differences elsewhere. In particular each pair of disjoint two-bit
    supports in a diameter-four family has distance four. -/
theorem saturation {x y z w : Word I} (hd : Disjoint (exterior x y z) (exterior x y w))
    (hb : dist z w ≤ (exterior x y z).card + (exterior x y w).card) :
    dist z w = (exterior x y z).card + (exterior x y w).card ∧
    ∀ i ∈ diff x y, z i = w i := by
  classical
  have sub : exterior x y z ∪ exterior x y w ⊆ diff z w := by
    intro i hi
    apply mem_diff.mpr
    intro bad
    rcases Finset.mem_union.mp hi with hz | hw
    · have ⟨e,f⟩ := mem_exterior.mp hz
      exact Finset.disjoint_left.mp hd hz (mem_exterior.mpr ⟨e, fun a => f (a.trans bad.symm)⟩)
    · have ⟨e,f⟩ := mem_exterior.mp hw
      exact Finset.disjoint_left.mp hd (mem_exterior.mpr ⟨e, fun a => f (a.trans bad)⟩) hw
  rw [← Finset.card_union_of_disjoint hd] at hb ⊢
  have same := Finset.eq_of_subset_of_card_le sub hb
  refine ⟨le_antisymm hb (Finset.card_le_card sub), ?_⟩
  intro i hi
  by_contra bad
  have hm := mem_diff.mpr bad
  rw [← same] at hm
  rcases Finset.mem_union.mp hm with hz | hw
  · exact (mem_diff.mp hi) (mem_exterior.mp hz).1
  · exact (mem_diff.mp hi) (mem_exterior.mp hw).1

theorem two_pairs {x y z w : Word I} (hd : Disjoint (exterior x y z) (exterior x y w))
    (hz : (exterior x y z).card = 2) (hw : (exterior x y w).card = 2)
    (hb : dist z w ≤ 4) : dist z w = 4 ∧ ∀ i ∈ diff x y, z i = w i := by
  have h := saturation hd (by rw [hz,hw]; exact hb)
  rw [hz,hw] at h
  exact h

#print axioms distance_sum
#print axioms projection
#print axioms choose_pair
#print axioms three
#print axioms four
#print axioms saturation
#print axioms two_pairs
end Diameter
