import Std
open Lean.Grind
namespace WilsonAngle
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]

/-- x = a²β² and y = a²b². Scale the gap by 1000 and cancel 12. -/
theorem angle (p q x y : R) (hpq : p ≤ q)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (top : y ≤ 4) (link : p*y=q*x) :
    p*(48+x)*(16+y)*(3000+119*y) ≤ q*(48+y)*(16+x)*(3000+119*x) := by
  have h := OrderedRing.mul_nonneg hx (show 0 ≤ 48000-808*y by grind)
  have t := OrderedRing.mul_nonneg (show 0 ≤ q-p by grind)
    (show 0 ≤ 2304000+48000*(x+y)-808*x*y by grind)
  have eq : q*(48+y)*(16+x)*(3000+119*x)-p*(48+x)*(16+y)*(3000+119*y)
      = (q-p)*(2304000+48000*(x+y)-808*x*y) := by grind
  grind

theorem angleSquared (a β b : R) (pos : 0 ≤ β) (ord : β ≤ b)
    (top : a^2*b^2 ≤ 4) :
    β^2*(48+a^2*β^2)*(16+a^2*b^2)*(3000+119*(a^2*b^2)) ≤
    b^2*(48+a^2*b^2)*(16+a^2*β^2)*(3000+119*(a^2*β^2)) := by
  have h := OrderedRing.mul_nonneg (show 0 ≤ b-β by grind) (show 0 ≤ b+β by grind)
  exact angle _ _ _ _ (by grind)
    (OrderedRing.mul_nonneg OrderedRing.sq_nonneg OrderedRing.sq_nonneg)
    (OrderedRing.mul_nonneg OrderedRing.sq_nonneg OrderedRing.sq_nonneg) top (by grind)

theorem gapRatio (a β b : R) (pos : 0 ≤ β) (ord : β ≤ b)
    (top : a^2*b^2 ≤ 4) :
    β*(3000+119*(a^2*b^2)) ≤ b*(3000+119*(a^2*β^2)) := by
  have h := OrderedRing.mul_nonneg (show 0 ≤ b-β by grind) (show 0 ≤ b by grind)
  have p := OrderedRing.mul_nonneg (show 0 ≤ a^2 from OrderedRing.sq_nonneg) h
  have q := OrderedRing.mul_nonneg (show 0 ≤ b-β by grind)
    (show 0 ≤ 3000-119*a^2*b*β by grind)
  grind

#print axioms angle
#print axioms angleSquared
#print axioms gapRatio
end WilsonAngle
