import Std
open Lean.Grind
namespace H69
variable {R : Type} [CommRing R]
set_option maxHeartbeats 3000000
theorem collinearCertificate (m a b c n d k B X : R) :
 let U := -B^3+a*B^2*X+b*B*X^2+c*X^3
 X*(m*B*U+n*B^3*X+d*X^4)^2+U^3-k*U^2*B^2*X+B^9+X^9 =
 (m^2+3*a-k)*B^2*X*U^2+
 (2*m*n-3*(a^2+b))*B^4*X^2*U+
 (2*m*d+3*b*c)*B*X^5*U+
 (n^2+a^3+3*c+3*a*b)*B^6*X^3+
 (2*n*d+b^3-3*c^2-3*a*b*c)*B^3*X^6+
 (d^2+c^3+1)*X^9 := by dsimp; grind
theorem collinearSplit (Y A B X U V k : R) :
 Y^2+A^3-k*A^2*B^2*X+B^9+X^9 =
 (Y-V)*(Y+V)+(A-U)*(A^2+A*U+U^2-k*B^2*X*(A+U))+
 (V^2+U^3-k*U^2*B^2*X+B^9+X^9) := by grind
#print axioms collinearCertificate
#print axioms collinearSplit
end H69
