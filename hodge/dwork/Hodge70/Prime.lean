import Std
namespace H70Prime
set_option maxHeartbeats 4000000
def oddLift (p a : Nat) : Nat := if (a%p)%2==1 then a%p else a%p+p
def triple (p i j : Nat) : Bool :=
 let m := [0,2*i,2*j]
 let v := [oddLift p i, oddLift p j, oddLift p (i+j)]
 let pairs := v.filter (fun x => !(m.contains ((x+p)%(2*p))))
 let reverseOK := v.all fun x => v.all fun y => x==y || m.any (fun z => (2*z)%p==(x+y)%p)
 !reverseOK || (v.eraseDups.length == 3 && pairs.length == min 3 (p-3))
def allTriples (p : Nat) : Bool :=
 (List.range p).all fun i => (List.range p).all fun j =>
 if 0<i ∧ i<j then triple p i j else true
theorem small : allTriples 5 && allTriples 7 := by decide
#print axioms small
open Lean.Grind
theorem coefficient {R : Type} [CommRing R] (k : R) :
  k*(k-1)-2*k=k*(k-3) := by grind
theorem obstruction {R : Type} [CommRing R] (x : R)
 (h : x=4*x ∨ x=4^2*x ∨ x=4^3*x) : 315*x=0 := by
 rcases h with h|h|h <;> grind
#print axioms coefficient
#print axioms obstruction
end H70Prime
