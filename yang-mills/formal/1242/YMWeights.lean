import YMCover
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
namespace YMWeights
open Finset YMCover
variable {V : Type*} [AddCommGroup V] [DecidableEq V]

def shared (s : Dir → V) (e : Link V) (p : Block V) : Prop :=
  p.2.1 ≠ p.2.2 ∧ e.2 = p.2.2 ∧ e.1 = p.1 + s p.2.1

instance (s : Dir → V) (e : Link V) (p : Block V) : Decidable (shared s e p) := by
  unfold shared
  infer_instance

theorem sharedCount [Fintype V] (s : Dir → V) (e : Link V) :
    (univ.filter (shared s e)).card ≤ 3 := by
  have sub : univ.filter (shared s e) ⊆
      (univ.erase e.2).image (fun j => (e.1 - s j,j,e.2)) := by
    rintro ⟨x,a,b⟩ hp
    obtain ⟨hab,hi,h⟩ := (mem_filter.mp hp).2
    change a ≠ b at hab
    change e.2 = b at hi
    change e.1 = x + s a at h
    exact mem_image.mpr ⟨a, by simp [hi,hab], by simp [hi,h]⟩
  exact (card_le_card sub).trans (card_image_le.trans (by simp [Dir, card_erase_of_mem]))

noncomputable def weight (s : Dir → V) (e : Link V) (p : Block V) : ℝ :=
  (if touches s e p then 1 else 0) + (if shared s e p then 1 else 0)

theorem weightedOverlap [Fintype V] (s : Dir → V) (e : Link V) :
    ∑ p : Block V, weight s e p ≤ 24 := by
  simp only [weight, sum_add_distrib, ← sum_filter, sum_const, nsmul_eq_mul, mul_one]
  exact_mod_cast (show (univ.filter (touches s e)).card +
      (univ.filter (shared s e)).card ≤ 24 from
    Nat.add_le_add (overlap s e) (sharedCount s e))

theorem units : 6*(3/4:ℝ) + 1*(3/2) = 6 := by norm_num

/-- Outer is the sum over six outer link energies, middle the shared one.
The input is the absolute row estimate for the two plaquettes. -/
theorem deficit (cross rho outer middle : ℝ)
    (h : -(3*(rho/4)*outer + 6*(rho/4)*middle) ≤ cross) :
    -(3*rho/4)*(outer + 2*middle) ≤ cross := by linarith

theorem total (rho : ℝ) : 24*(3*rho/4) = 18*rho := by ring

#print axioms sharedCount
#print axioms weightedOverlap
#print axioms units
#print axioms deficit
#print axioms total
end YMWeights
