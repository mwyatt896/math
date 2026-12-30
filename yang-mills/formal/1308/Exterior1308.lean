import Gram1308
set_option autoImplicit false
namespace Exterior1308

-- Units of one quarter. a,b,c denote transverse parities, h is the slice bit.
def side (b c h : Bool) : ℕ := if xor (xor b c) h then 2 else 0
def axis (a b c : Bool) : ℕ := if a = b ∧ b = c then 4 else 0

theorem transverse (a b c h : Bool) :
    side b c h + side (!b) c h + side a c h + side (!a) c h = 4 := by
  revert a b c h
  decide

theorem ordinary (b c h : Bool) :
    1 + 1 + side b c h + side b c (!h) = 4 := by
  revert b c h
  decide

theorem seam (a b c : Bool) :
    axis a b c + axis (!a) b c + side b c false + side b c false = 4 := by
  revert a b c
  decide

theorem star (x y z : ℕ) (face : 4+x+y+z = 4) : x=0 ∧ y=0 ∧ z=0 := by omega

theorem count {L F : Type} (H : Finset F) (I : Finset L)
    (w : L → ℕ) (m : F → L → ℕ) (good : ∀ p ∈ H, ∑ i ∈ I, w i * m p i = 4) :
    ∑ i ∈ I, w i * (∑ p ∈ H, m p i) = H.card * 4 := by
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm,Finset.sum_congr rfl good]
  simp

theorem deficit {L : Type} (I : Finset L) (star : Set L) (w h r : L → ℕ)
    (hz : ∀ i ∈ I, i ∈ star → w i = 0)
    (less : ∑ i ∈ I, w i * r i < ∑ i ∈ I, w i * h i) :
    ∃ i ∈ I, i ∉ star ∧ r i < h i := by
  by_contra! bad
  apply (not_le_of_gt less)
  apply Finset.sum_le_sum
  intro i hi
  by_cases t : i ∈ star
  · simp [hz i hi t]
  exact Nat.mul_le_mul_left _ (bad i hi t)
#print axioms transverse
#print axioms ordinary
#print axioms seam
#print axioms star
#print axioms count
#print axioms deficit
end Exterior1308
