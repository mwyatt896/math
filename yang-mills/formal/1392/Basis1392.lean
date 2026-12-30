import Mathlib.Algebra.Group.Defs
import Mathlib.Algebra.Group.Basic
import Mathlib.Tactic.Group
namespace Basis1392
variable {G : Type*} [Group G]

def fixEdge (a u b : G) : G := a * u * b⁻¹

theorem treeEdge (p u : G) : fixEdge p u (p * u) = 1 := by
  unfold fixEdge
  group

theorem rootChange (r a u b h k : G) :
    fixEdge (r*a*h⁻¹) (h*u*k⁻¹) (r*b*k⁻¹) = r * fixEdge a u b * r⁻¹ := by
  unfold fixEdge
  group

theorem reconstruct (a u b : G) : a⁻¹ * fixEdge a u b * b = u := by
  unfold fixEdge
  group

def side (x : G) (i : Bool) : G := if i then x else 1

def update (x : G) (s t : Bool) (z : G) : G :=
  fixEdge (side x s) z (side x t)

theorem pivot (x : G) :
    update x false true x = 1 ∧ update x false true 1 = x⁻¹ := by
  simp [update, side, fixEdge]

theorem undo (x z : G) (s t : Bool) :
    update x⁻¹ s t (update x s t z) = z := by
  cases s <;> cases t <;> simp [update, side, fixEdge] <;> group

theorem equivariant (x z r : G) (s t : Bool) :
    update (r*x*r⁻¹) s t (r*z*r⁻¹) = r * update x s t z * r⁻¹ := by
  cases s <;> cases t <;> simp [update, side, fixEdge] <;> group

#print axioms treeEdge
#print axioms rootChange
#print axioms reconstruct
#print axioms pivot
#print axioms undo
#print axioms equivariant
end Basis1392
