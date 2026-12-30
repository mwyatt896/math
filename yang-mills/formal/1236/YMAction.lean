import Mathlib.Topology.Algebra.Group.Basic
import Mathlib.Topology.Instances.Real.Lemmas

namespace YMAction
variable {E P G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

theorem continuous_plaquette (a b c d : E) :
    Continuous (fun U : E → G => U a * U b * (U c)⁻¹ * (U d)⁻¹) :=
  (((continuous_apply a).mul (continuous_apply b)).mul
    (continuous_apply c).inv).mul (continuous_apply d).inv

/-- The two backwards edges use group inversion. Compactness and finiteness
    of the ambient edge set are unnecessary for this finite sum. -/
theorem continuous_action [Fintype P] (a b c d : P → E) (tr : G → ℝ)
    (ht : Continuous tr) :
    Continuous (fun U : E → G => ∑ p : P, tr (U (a p) * U (b p) * (U (c p))⁻¹ * (U (d p))⁻¹)) := by
  apply continuous_finsetSum
  intro p _
  exact ht.comp (continuous_plaquette (a p) (b p) (c p) (d p))

#print axioms continuous_plaquette
#print axioms continuous_action
end YMAction
