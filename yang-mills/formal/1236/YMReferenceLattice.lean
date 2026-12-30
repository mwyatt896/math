import YMReferenceGeometry
import YMSpanEnergy

/-! The geometric hypotheses of the finite Wilson estimates follow directly
from embedding distinct four-link supports as integer lattice squares. -/
open Finset YMFlip YMLiftCost YMReferenceGeometry
namespace YMReferenceLattice

variable {L P : Type} [DecidableEq L]
variable (S : P → Square L) (embed : L ↪ Link)

def Geometry : Prop :=
  ∀ p, ∃ o a b, a ≠ b ∧ ∀ j, j ∈ edges (S p) ↔ embed j ∈ square o a b

variable (geom : Geometry S embed) (inj : Function.Injective fun p => edges (S p))

theorem imageSquare (p : P) (o : Site) (a b : Axis)
    (h : ∀ j, j ∈ edges (S p) ↔ embed j ∈ square o a b) :
    (edges (S p)).image embed = (square o a b).toFinset := by
  apply eq_of_subset_of_card_le
  · intro j hj
    obtain ⟨k,hk,rfl⟩ := mem_image.mp hj
    exact List.mem_toFinset.mpr ((h k).mp hk)
  rw [card_image_of_injective _ embed.injective]
  have hc : (edges (S p)).card = 4 := by
    obtain ⟨ab,ac,ad,bc,bd,cd⟩ := (S p).diff
    simp [edges,ab,ac,ad,bc,bd,cd]
  rw [hc]
  exact (List.toFinset_card_le (l := square o a b)).trans (by
    simp [square,others])

include geom in
theorem separate : YMSpanEnergy.Separate S := by
  intro i j hj
  obtain ⟨o,a,b,hab,h⟩ := geom i
  obtain ⟨u,hu,sep⟩ := squareSeparation o a b hab (embed j) (fun he => hj ((h j).mpr he))
  have hu' := List.mem_toFinset.mpr hu
  rw [← imageSquare S embed i o a b h] at hu'
  obtain ⟨k,hk,rfl⟩ := mem_image.mp hu'
  refine ⟨k,hk,fun e => hj (e.symm ▸ hk),?_⟩
  intro q hj' hk'
  obtain ⟨t,c,d,hcd,h'⟩ := geom q
  exact sep t c d hcd ((h' k).mp hk') ((h' j).mp hj')

include geom inj in
theorem single (p q : P) (hne : q ≠ p) :
    (edges (S p) ∩ edges (S q)).card ≤ 1 := by
  obtain ⟨o,a,b,hab,hp⟩ := geom p
  obtain ⟨t,c,d,hcd,hq⟩ := geom q
  apply card_le_one.mpr
  intro i hi j hj
  obtain ⟨hip,hiq⟩ := mem_inter.mp hi
  obtain ⟨hjp,hjq⟩ := mem_inter.mp hj
  by_contra hij
  have ht := squarePair o t a b c d hab hcd (embed i) (embed j)
    (embed.injective.ne hij) ((hp i).mp hip) ((hq i).mp hiq) ((hp j).mp hjp) ((hq j).mp hjq)
  apply hne
  apply inj
  ext k
  exact (hq k).trans ((ht (embed k)).symm.trans (hp k).symm)

include geom in
theorem incidentSet (j : L) (p : P) (hj : j ∈ edges (S p)) :
    ∃ F ∈ faces (embed j), ∀ k, k ∈ edges (S p) ↔ (embed k = embed j ∨ embed k ∈ F) := by
  obtain ⟨o,a,b,hab,hp⟩ := geom p
  have hm := (hp j).mp hj
  obtain ⟨F,hF,hg,hg'⟩ := incident o a b hab _ hm
  refine ⟨F,hF,fun k => (hp k).trans ⟨hg (embed k),?_⟩⟩
  rintro (hk|hk)
  · rw [hk]; exact hm
  exact hg' _ hk

include geom inj in
theorem degree [Fintype P] (j : L) :
    (univ.filter fun p => j ∈ edges (S p)).card ≤ 6 := by
  classical
  let Y := univ.filter fun p => j ∈ edges (S p)
  have exist (p : P) : ∃ F : List Link, p ∈ Y →
      F ∈ faces (embed j) ∧ ∀ k, k ∈ edges (S p) ↔ (embed k = embed j ∨ embed k ∈ F) := by
    by_cases h : p ∈ Y
    · obtain ⟨F,hF,hk⟩ := incidentSet S embed geom j p (mem_filter.mp h).2
      exact ⟨F,fun _ => ⟨hF,hk⟩⟩
    exact ⟨[],fun h' => (h h').elim⟩
  choose F hF using exist
  have hd := YMReferenceGeometry.degree (embed j)
  refine le_trans ?_ ((List.toFinset_card_le (l := faces (embed j))).trans hd.1.le)
  apply card_le_card_of_injOn F
  · intro p hp
    exact List.mem_toFinset.mpr (hF p hp).1
  intro p hp q hq he
  apply inj
  ext k
  rw [(hF p hp).2 k, (hF q hq).2 k, he]

#print axioms imageSquare
#print axioms separate
#print axioms single
#print axioms incidentSet
#print axioms degree
end YMReferenceLattice
