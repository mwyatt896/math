import Std
open Lean.Grind
namespace WilsonBracket

def d : Rat := 24/1000
def e (h : Rat) := -(1-2*h)*d/7
def brace (h u v : Rat) :=
  h*(1-h)-d+(1-2*h)*e h*v-(d*u-e h*v)^2

theorem disk (u v h : Rat) (hv : 0 ≤ v) (hs : u^2+v ≤ 9)
    (hh : h = 1/5 ∨ h = 2/5) : (119/1000 : Rat) ≤ brace h u v := by
  have a : 0 ≤ (u-3)^2 := OrderedRing.sq_nonneg
  have b : 0 ≤ (u+3)^2 := OrderedRing.sq_nonneg
  have c : 0 ≤ u^2 := OrderedRing.sq_nonneg
  have lo : 0 ≤ 3*d+(d*u-e h*v) := by rcases hh with rfl | rfl <;> unfold e d <;> grind
  have hi : 0 ≤ 3*d-(d*u-e h*v) := by rcases hh with rfl | rfl <;> unfold e d <;> grind
  have bound : (d*u-e h*v)^2 ≤ (3*d)^2 := by
    have := OrderedRing.mul_nonneg lo hi
    grind
  unfold brace
  rcases hh with rfl | rfl <;> unfold e d at bound ⊢ <;> grind

theorem bracket (h t z : Rat) (hh : h = 1/5 ∨ h = 2/5)
    (ht : 0 ≤ t) (ht' : t ≤ 3) (hz : -1 ≤ z) (hz' : z ≤ 1) :
    119/1000 ≤ brace h (t*z) (t^2*(1-z^2)) ∧
    119/1000 ≤ 5*d*z^2+(1-z^2)*brace h (t*z) (t^2*(1-z^2)) := by
  have ha : 0 ≤ 1-z^2 := by
    have := OrderedRing.mul_nonneg (show 0 ≤ 1-z by grind) (show 0 ≤ 1+z by grind)
    grind
  have ht2 : t^2 ≤ 9 := by
    have := OrderedRing.mul_nonneg (show 0 ≤ 3-t by grind) (show 0 ≤ 3+t by grind)
    grind
  have hb := disk (t*z) _ h (OrderedRing.mul_nonneg (show 0 ≤ t^2 from OrderedRing.sq_nonneg) ha)
    (by grind) hh
  refine ⟨hb, ?_⟩
  have := OrderedRing.mul_nonneg ha (show 0 ≤ brace h (t*z) (t^2*(1-z^2)) - 119/1000 by grind)
  have sq : 0 ≤ z^2 := OrderedRing.sq_nonneg
  unfold d
  grind

#print axioms disk
#print axioms bracket
end WilsonBracket
