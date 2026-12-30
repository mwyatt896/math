import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Function.LocallyIntegrable

open MeasureTheory TopologicalSpace Function
noncomputable section
namespace YMCommute
variable {E G : Type} [DecidableEq E] [TopologicalSpace G] [CompactSpace G]
  [MeasurableSpace G] [BorelSpace G] [SecondCountableTopology G]

def refresh (i : E) (K : (E → G) → Measure G) (f : (E → G) → ℝ) (x : E → G) :=
  ∫ u, f (update x i u) ∂(K x)

/-- Nonadjacency enters through invariance of each conditional law
    under an update of the other coordinate. -/
theorem commute (i j : E) (h : i ≠ j) (K L : (E → G) → Measure G)
    [∀ x, IsProbabilityMeasure (K x)] [∀ x, IsProbabilityMeasure (L x)]
    (hk : ∀ x v, K (update x j v) = K x)
    (hl : ∀ x u, L (update x i u) = L x)
    (f : (E → G) → ℝ) (hf : Continuous f) :
    refresh i K (refresh j L f) = refresh j L (refresh i K f) := by
  funext x
  let g := fun p : G × G => f (update (update x i p.1) j p.2)
  have hg : Continuous g :=
    hf.comp (((continuous_const (y := x)).update i continuous_fst).update j continuous_snd)
  have hi : Integrable g ((K x).prod (L x)) :=
    hg.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have eq := (integral_prod g hi).symm.trans (integral_prod_symm g hi)
  simp only [refresh, hk, hl, update_comm h.symm]
  exact eq

#print axioms commute
end YMCommute
