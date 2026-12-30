import Std
open Lean.Grind
namespace WilsonStationary
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]
variable {α : Type}

/-- The kernel P is a density relative to the same base measure as K.
    The equilibrium density h² is left unnormalized. -/
theorem detailedBalance (K P : α → α → R) (h : α → R) (lam : R)
    (hl : 0 < lam) (symm : ∀ x y, K x y = K y x)
    (transform : ∀ x y, lam * h x * P x y = K x y * h y)
    (x y : α) : h x ^ 2 * P x y = h y ^ 2 * P y x := by
  have a := transform x y
  have b := transform y x
  rw [symm y x] at b
  have e : lam * (h x ^ 2 * P x y) = lam * (h y ^ 2 * P y x) := by grind
  have cancel (u v : R) (he : lam * u = lam * v) : u ≤ v := by
    apply Classical.byContradiction
    intro hn
    have ht : v < u := by grind
    have hc := OrderedRing.mul_lt_mul_of_pos_left ht hl
    grind
  have h1 := cancel _ _ e
  have h2 := cancel _ _ e.symm
  grind

#print axioms detailedBalance
end WilsonStationary
