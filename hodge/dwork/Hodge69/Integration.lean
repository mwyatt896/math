import Std
open Lean.Grind
namespace H69
variable {R : Type} [CommRing R]
set_option maxHeartbeats 3000000
theorem hesse (x y z : R) :
 x^3+y^3+z^3-3*x*y*z=(x+y+z)*(x^2+y^2+z^2-x*y-y*z-z*x) := by grind
theorem binarySection (x u v z g : R) :
 z^2+x^3-g*x = (x-u)*(x^2+x*u+u^2-g)+(z-v)*(z+v)+v^2+u^3-g*u := by grind
theorem extract (s p a : R) :
 s^3-3*s*p^3=(s-a)*(s^2+s*a+a^2-3*p^3)+a^3-3*a*p^3 := by grind
theorem deformation (a b c d p r u t : R) (ha : c^3 = -3*a) (hb : d^3 = -3*b) :
 u^3-3*(a*t^3)*p^3-3*(b*t^3)*r^3-3*c*d*u*t^2*p*r =
 u^3+(c*t*p)^3+(d*t*r)^3-3*u*(c*t*p)*(d*t*r) := by grind
#print axioms hesse
#print axioms binarySection
#print axioms extract
#print axioms deformation
end H69
