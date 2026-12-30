import Std
open Lean.Grind
namespace WilsonOdds
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]
theorem tv (p q r : R) (hr : 1 ≤ r) (hp : p ≤ 1) (hq : 0 ≤ q)
    (odds : p*(1-q) ≤ r^2*q*(1-p)) :
    (r+1)*(p-q) ≤ r-1 := by
  have hh := OrderedRing.mul_nonneg (show 0 ≤ r-1 by grind) (show 0 ≤ r+1 by grind)
  have aux := OrderedRing.mul_nonneg hh (OrderedRing.sq_nonneg (a := p+q-1))
  have sq : (1+p-q)^2 ≤ (r*(1-p+q))^2 := by grind
  have h := OrderedRing.mul_nonneg (show 0 ≤ r by grind) (show 0 ≤ 1-p+q by grind)
  by_cases bad : r*(1-p+q) < 1+p-q
  · have pos := OrderedRing.mul_pos (show 0 < 1+p-q-r*(1-p+q) by grind)
        (show 0 < 1+p-q+r*(1-p+q) by grind)
    grind
  · grind
#print axioms tv
end WilsonOdds
