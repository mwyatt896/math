import Std
open Lean.Grind
namespace WilsonBoundary
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]
theorem reserve (s p t : R) (h : p-s ≤ t) :
    3-s-2*t ≤ 3-p-t := by grind

theorem direct (m e A B G b : R) (he : 0 ≤ e)
    (slice : m*A ≤ G) (score : e*G ≤ b^2*(B-A)) :
    (m*e+b^2)*A ≤ b^2*B := by
  have hm := OrderedRing.mul_le_mul_of_nonneg_left slice he
  grind

theorem cut (r p : R) (hp : 0 ≤ p)
    (h : (1-r)*(1+p) ≤ 1-p^2) : p ≤ r := by
  by_cases h1 : r < p
  · have hh := OrderedRing.mul_pos (show 0 < p-r by grind) (show 0 < 1+p by grind)
    grind
  · grind
#print axioms reserve
#print axioms direct
#print axioms cut
end WilsonBoundary
