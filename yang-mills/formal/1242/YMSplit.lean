import Mathlib.Topology.Homeomorph.Lemmas
import Mathlib.Algebra.Group.Equiv.Basic
import Mathlib.Algebra.Group.Pi.Basic
import Mathlib.Algebra.Group.Prod

namespace YMSplit
variable {E : Type*} [DecidableEq E] (G : Type*) [Group G] (i : E)

def split : (E → G) ≃* (G × ({e : E // e ≠ i} → G)) where
  toEquiv := Equiv.funSplitAt i G
  map_mul' := by intros; rfl

theorem split_apply (U : E → G) :
    split G i U = (U i, fun e => U e.val) := rfl

theorem split_update (U : E → G) (x : G) :
    split G i (Function.update U i x) = (x, fun e => U e.val) := by
  rw [split_apply]
  exact Prod.ext (Function.update_self i x U)
    (funext fun e => Function.update_of_ne e.property x U)

theorem symm_update (U : E → G) (x : G) :
    (split G i).symm (x, fun e => U e.val) = Function.update U i x := by
  rw [← split_update G i U x, MulEquiv.symm_apply_apply]

variable [TopologicalSpace G]
theorem continuous_split : Continuous (split G i) :=
  (Homeomorph.piSplitAt i (fun _ => G)).continuous

theorem continuous_split_symm : Continuous (split G i).symm :=
  (Homeomorph.piSplitAt i (fun _ => G)).symm.continuous

#print axioms split
#print axioms split_apply
#print axioms split_update
#print axioms symm_update
#print axioms continuous_split
#print axioms continuous_split_symm
end YMSplit
