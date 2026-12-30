import Std
open Lean.Grind
namespace WilsonChain
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]
def arm (r x : R) : List R → R
 | [] => 0
 | y::ys => (1+r^2)*y^2-2*r*x*y+arm r y ys

theorem armBound (r x : R) (ys : List R) : 0 ≤ arm r x ys + r^2*x^2 := by
  induction ys generalizing x with
  | nil =>
    have h := OrderedRing.sq_nonneg (a := r*x)
    rw [arm]
    grind
  | cons y ys ih =>
    have h := OrderedRing.sq_nonneg (a := y-r*x)
    have k := ih y
    rw [arm]
    grind

theorem center (r x : R) (l u : List R) :
    (1-r^2)*x^2 ≤ (1+r^2)*x^2 + arm r x l + arm r x u := by
  have h := armBound r x l
  have k := armBound r x u
  grind

theorem edge (r x : R) (u : List R) :
    x^2 ≤ (1+r^2)*x^2 + arm r x u := by
  have h := armBound r x u
  grind

theorem absorb (r A B : R) (h : (1-r^2)*A ≤ r^2*(B-A)) :
    A ≤ r^2*B := by grind

theorem tilt (z h t : R) (hz : 0 ≤ 1-z^2) (hh : 0 ≤ h) (hu : h ≤ 1) :
    3 ≤ 3 + (1-z^2)*t^2*h*(1-h) := by
  have h1 := OrderedRing.mul_nonneg hz (OrderedRing.sq_nonneg (a := t))
  have h2 := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg h1 hh) (show 0 ≤ 1-h by grind)
  grind
#print axioms armBound
#print axioms center
#print axioms edge
#print axioms absorb
#print axioms tilt
end WilsonChain
