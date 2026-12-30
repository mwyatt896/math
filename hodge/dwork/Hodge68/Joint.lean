import Std
open Lean.Grind
namespace H68
variable {R : Type} [CommRing R]
theorem cubicReduction (a b x y t : R) :
  let S := a^2+b^2
  let P := a*b
  let T := x^4+y^4
  let Q := x^2*y^2
  a^6+b^6+x^12+y^12-t*a^2*b^2*x^2*y^2 =
  S^3-3*S*P^2+T^3-3*T*Q^2-t*P^2*Q := by dsimp; grind
theorem crossLine (s p t q : R) :
  s^3-3*s*p^2+t^3-3*t*q^2 =
  (s+t)*(s^2-s*t+t^2-3*p^2)+(p+q)*(3*t*(p-q)) := by grind
theorem removeSum (a b c x y z w : R) :
 let S := a+b
 let h := -w*c*x*y
 a^3+b^3+c^6+x^12+y^12+z^2-3*w*a*b*c*x*y =
 (S-h)*(S^2+S*h+h^2-3*a*b)+z^2+c^6+x^12+y^12-w^3*c^3*(x*y)^3 := by dsimp; grind
theorem sectionSplit (c x y z u v w : R) :
 let X := x^4+y^4
 let Q := x*y
 z^2+c^6+x^12+y^12-w*c^3*Q^3 =
 (X-u)*(X^2+X*u+u^2-3*Q^4)+(z-v)*(z+v)+
 (v^2+c^6+u^3-3*u*Q^4-w*c^3*Q^3) := by dsimp; grind
#print axioms cubicReduction
#print axioms crossLine
#print axioms removeSum
#print axioms sectionSplit
end H68
