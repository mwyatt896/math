import Std
open Lean.Grind
namespace WilsonConvex
variable {R : Type} [CommRing R]

def num (B x : R) := 6*B+x
def den (B x : R) := 24*B+(4+B)*x

/-- Remainder after multiplying the tangent inequality at m by den(x) den(m)^2. -/
theorem remainder (B m x : R) :
    num B x * den B m ^ 2 -
      den B x * (num B m * den B m - 6*B^2*(x-m)) =
      6*B^2*(4+B)*(x-m)^2 := by
  unfold num den
  grind

variable [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R]
/-- For B positive and x,m nonnegative, the denominators are positive.
    The cleared inequality itself only needs B nonnegative. -/
theorem supportingLine (B m x : R) (hb : 0 ≤ B) :
    den B x * (num B m * den B m - 6*B^2*(x-m)) ≤
      num B x * den B m ^ 2 := by
  have h1 : 0 ≤ 6*B^2 := by
    have hs : 0 ≤ B^2 := OrderedRing.sq_nonneg
    grind
  have h2 : 0 ≤ 4+B := by grind
  have h3 : 0 ≤ (x-m)^2 := OrderedRing.sq_nonneg
  have h := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg h1 h2) h3
  rw [← remainder] at h
  grind

#print axioms remainder
#print axioms supportingLine
end WilsonConvex
