import Std
namespace WilsonTilt

/-- Numerator and denominator for §1067, ρ(u)=(4+u C(u)) C(u). -/
def num (u : Rat) := (80+u)*(4*(480+16*u)+u*(80+u))
def den (u : Rat) := (480+16*u)^2

theorem rhoCross (x y : Rat) (hx : 0 ≤ x) (hxy : x ≤ y) :
    num x * den y ≤ num y * den x := by
  have h : num y * den x - num x * den y =
      256*(y-x)*(2880000+48000*(x+y)+900*(x*x+x*y+y*y)+60*x*y*(x+y)+x*x*y*y) := by
    unfold num den
    grind
  have hy : 0 ≤ y := by grind
  have hp : 0 ≤ 256*(y-x)*(2880000+48000*(x+y)+900*(x*x+x*y+y*y)+60*x*y*(x+y)+x*x*y*y) := by
    repeat' first | apply Rat.mul_nonneg | apply Rat.add_nonneg
    all_goals grind
  grind

#print axioms rhoCross
end WilsonTilt
