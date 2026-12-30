import Std
open Lean.Grind
namespace WilsonRatio
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]
variable {α : Type}

/-- Integrate a cross-product bound against nonnegative weights. -/
theorem integrate (xs : List α) (w f g : α → R) (a b : R)
    (hw : ∀ t, 0 ≤ w t) (bound : ∀ t, a * f t ≤ b * g t) :
    a * (xs.map fun t => w t * f t).sum ≤ b * (xs.map fun t => w t * g t).sum := by
  induction xs with
  | nil => simp <;> grind
  | cons t ts ih =>
    have h := OrderedRing.mul_le_mul_of_nonneg_left (bound t) (hw t)
    simp only [List.map_cons, List.sum_cons]
    grind

/-- For P(x,y) = K(x,y) h(y)/(λ h(x)), conclude ε P(z,y) ≤ P(x,y)
    with denominators cleared. The common base weights can be included in K. -/
theorem perron (xs : List α) (K : α → α → R) (h : α → R) (ε lam : R)
    (hh : ∀ t, 0 ≤ h t) (hl : 0 < lam)
    (eig : ∀ i, (xs.map fun t => h t * K i t).sum = lam * h i)
    (cross : ∀ x z y t, ε * K z y * K x t ≤ K x y * K z t)
    (x z y : α) :
    ε * (K z y * h y) * h x ≤ (K x y * h y) * h z := by
  have H := integrate xs h (K x) (K z) (ε * K z y) (K x y) hh (cross x z y)
  rw [eig x, eig z] at H
  have H' := OrderedRing.mul_le_mul_of_nonneg_left H (hh y)
  apply Classical.byContradiction
  intro hn
  have hlt : (K x y * h y) * h z < ε * (K z y * h y) * h x := by grind
  have ht := OrderedRing.mul_lt_mul_of_pos_left hlt hl
  grind

#print axioms integrate
#print axioms perron
end WilsonRatio
