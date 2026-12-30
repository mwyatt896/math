import YMWitness18Apply
import YMLiftCostFraction
open YMWitness18 YMRotations Function
noncomputable section
namespace YMLiftCost
set_option maxHeartbeats 1500000
set_option maxRecDepth 8000

variable {L P : Type} [DecidableEq L] [Fintype L] [Fintype P]
variable (e : E ↪ L)

def embedded (i : I) : Square L where
  a := e (S i).a
  b := e (S i).b
  c := e (S i).c
  d := e (S i).d
  diff := by
    simp only [ne_eq, EmbeddingLike.apply_eq_iff_eq]
    exact (S i).diff

omit [Fintype L] in
theorem edgeMap (i : I) (j : E) (hj : j ∈ edges (S i)) :
    e j ∈ edges (embedded e i) := by
  simp only [edges, embedded, Finset.mem_insert, Finset.mem_singleton,
    EmbeddingLike.apply_eq_iff_eq] at *
  exact hj

variable (A B C D : P → L) (β : ℝ)

/-- On any finite link set containing the 63-link patch injectively, for all finite
Wilson face families, all couplings and continuous observables. -/
theorem wilson18 (f : (L → Q) → ℝ) (hf : Continuous f) :
    13 / 6 * (∑ i, coeffSq A B C D β (embedded e i) f) ≤
        ∑ j, energy A B C D β (e (κ j)) f ∧
    (∑ i, coeffSq A B C D β (embedded e i) f) ≤
        6 / 19 * ∑ j, energy A B C D β j f := by
  have ext (i : I) (j : J) (h : 0 < weight i j) :=
    edgeMap e i (κ j) (edgeJ i j h)
  exact ⟨cost A B C D β (embedded e) (e ∘ κ) weight nonneg budget row ext f hf,
    fraction A B C D β (embedded e) (e ∘ ι) (e ∘ κ) weight
      (e.injective.comp injι) (e.injective.comp injκ)
      (fun i j h => disjoint i j (e.injective h))
      nonneg budget row (fun i => edgeMap e i (ι i) (edgeI i)) ext f hf⟩

#print axioms edgeMap
#print axioms wilson18
end YMLiftCost
