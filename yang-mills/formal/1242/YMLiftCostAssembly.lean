import YMLiftCostSix
import YMJointApply
open YMWitness18 YMRotations Function Finset
noncomputable section
namespace YMLiftCost
set_option maxHeartbeats 1500000
set_option maxRecDepth 12000

variable {L P : Type} [DecidableEq L] [Fintype L] [Fintype P]
variable (e : E ↪ L) (A B C D : P → L) (β : ℝ)

def incidence : Prop :=
  ∀ (j : J) (i k : I), j.val ∈ outer i.val → j.val ∈ outer k.val → i ≠ k →
    ∃ u p, YMJointWilson.Private A B C D (embedded e i) (embedded e k) u p

theorem jointBlock (hi : incidence e A B C D) (f : (L → Q) → ℝ) (hf : Continuous f)
    (j : J) (hj : YMWitness18.multiplicity j.val ≠ 1) :
    (∑ i : I, if j.val ∈ outer i.val then coeffSq A B C D β (embedded e i) f else 0) ≤
      rho β * energy A B C D β (e (κ j)) f := by
  let g := (Fintype.equivFinOfCardEq (six j hj)).symm
  have hg (x : Fin 6) : j.val ∈ outer (g x).val.val :=
    (Finset.mem_filter.mp (g x).property).2
  let F := fun x => embedded e (g x).val
  have hx : YMJointWilson.Geometry A B C D F := by
    intro x y hxy
    exact hi j _ _ (hg x) (hg y) (fun h => hxy (g.injective (Subtype.ext h)))
  rw [sixSum j g (fun i => coeffSq A B C D β (embedded e i) f)]
  exact YMJointWilson.block A B C D β F hx (e (κ j))
    (fun x => outerEdge e j _ (hg x)) f hf

theorem assembled (hi : incidence e A B C D) (f : (L → Q) → ℝ) (hf : Continuous f) :
    (2*rho β + 1) * (∑ i, coeffSq A B C D β (embedded e i) f) ≤
        rho β * ∑ j, energy A B C D β (e (κ j)) f ∧
    (∑ i, coeffSq A B C D β (embedded e i) f) ≤
        rho β / (3*rho β + 1) * ∑ j, energy A B C D β j f :=
  joint18 e A B C D β f hf (rho β) (rho_lower β) (jointBlock e A B C D β hi f hf)

theorem assembled447 (hi : incidence e A B C D) (f : (L → Q) → ℝ) (hf : Continuous f) :
    (∑ i, coeffSq A B C D 0.447 (embedded e i) f) ≤
        0.28313 * ∑ j, energy A B C D 0.447 j f :=
  (assembled e A B C D 0.447 hi f hf).2.trans (mul_le_mul_of_nonneg_right frac_447.le
    (sum_nonneg fun j _ => energy_nonneg _ _ _ _ _ j f))

#print axioms jointBlock
#print axioms assembled
#print axioms assembled447
end YMLiftCost
