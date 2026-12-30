import WilsonBoundary
import WilsonPhysical
import WilsonPoisson
open Lean.Grind
namespace WilsonLinked
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]
theorem prediction (V G X : Nat → R) (m e b q : R)
    (hm : 0 ≤ m) (he : 0 ≤ e) (hq : 0 ≤ q)
    (hp : 0 < m*e+b^2) (ratio : (m*e+b^2)*q = b^2)
    (var : ∀ n, 0 ≤ V n) (energy : ∀ n, 0 ≤ G n)
    (cs : ∀ n, V (n+1)^2 ≤ G n*X n)
    (floor : ∀ n, m*X n ≤ V (n+1))
    (score : ∀ n, e*G n ≤ b^2*(V n-V (n+1))) (N : Nat) :
    V N ≤ q^N*V 0 := by
  apply WilsonPhysical.decay V q hq _ N
  intro n
  have slice := WilsonPoisson.poisson _ _ _ _ (var (n+1)) (energy n) hm (cs n) (floor n)
  have joint := WilsonBoundary.direct _ _ _ _ _ _ he slice (score n)
  have eq := congrArg (fun a => a * V n) ratio
  by_cases bad : q*V n < V (n+1)
  · have pos := OrderedRing.mul_pos hp (show 0 < V (n+1)-q*V n by grind)
    grind
  · grind
#print axioms prediction
end WilsonLinked
