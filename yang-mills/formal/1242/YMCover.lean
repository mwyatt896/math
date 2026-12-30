import Mathlib.Algebra.Group.Basic
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Finset.Prod
import Mathlib.Data.Finset.Image

namespace YMCover
open Finset
abbrev Dir := Fin 4
abbrev Block (V : Type*) := V × Dir × Dir
abbrev Link (V : Type*) := V × Dir
variable {V : Type*} [AddCommGroup V] [DecidableEq V]
/-- Basepoint x, long direction a and transverse direction b.
    Repeated directions are excluded from the indexed family. -/
def touches (s : Dir → V) (e : Link V) (p : Block V) : Prop :=
  let (x,a,b) := p
  a ≠ b ∧ ((e.2 = a ∧ (e.1 = x ∨ e.1 = x + s a ∨ e.1 = x + s b ∨
    e.1 = x + (s a + s b))) ∨
    (e.2 = b ∧ (e.1 = x ∨ e.1 = x + s a ∨ e.1 = x + (s a + s a))))

instance (s : Dir → V) (e : Link V) (p : Block V) : Decidable (touches s e p) := by
  unfold touches
  dsimp
  infer_instance

def origin (s : Dir → V) (e : Link V) (jk : Dir × Fin 7) : Block V :=
  let (y,i) := e
  let (j,k) := jk
  match k with
  | 0 => (y,i,j)
  | 1 => (y - s i,i,j)
  | 2 => (y - s j,i,j)
  | 3 => (y - (s i + s j),i,j)
  | 4 => (y,j,i)
  | 5 => (y - s j,j,i)
  | 6 => (y - (s j + s j),j,i)

/-- Works even if periodic identifications cause coincident edges. -/
theorem overlap [Fintype V] (s : Dir → V) (e : Link V) :
    (univ.filter (touches s e)).card ≤ 21 := by
  let C := (univ.erase e.2) ×ˢ (univ : Finset (Fin 7))
  have sub : univ.filter (touches s e) ⊆ C.image (origin s e) := by
    rintro ⟨x,a,b⟩ hp
    obtain ⟨hab,h⟩ := (mem_filter.mp hp).2
    apply mem_image.mpr
    rcases h with ⟨hi, h|h|h|h⟩ | ⟨hi, h|h|h⟩
    · exact ⟨(b,0), by simp [C,hi,Ne.symm hab], by simp [origin,hi,h]⟩
    · exact ⟨(b,1), by simp [C,hi,Ne.symm hab], by simp [origin,hi,h]⟩
    · exact ⟨(b,2), by simp [C,hi,Ne.symm hab], by simp [origin,hi,h]⟩
    · exact ⟨(b,3), by simp [C,hi,Ne.symm hab], by simp [origin,hi,h]⟩
    · exact ⟨(a,4), by simp [C,hi,hab], by simp [origin,hi,h]⟩
    · exact ⟨(a,5), by simp [C,hi,hab], by simp [origin,hi,h]⟩
    · exact ⟨(a,6), by simp [C,hi,hab], by simp [origin,hi,h]⟩
  exact (card_le_card sub).trans (card_image_le.trans (by simp [C, Dir, card_erase_of_mem]))
#print axioms overlap
end YMCover
