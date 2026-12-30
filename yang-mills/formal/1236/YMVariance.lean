import YMResponse
import YMCov
open MeasureTheory TopologicalSpace
namespace YMVariance
variable {E P G : Type} [Fintype E] [Fintype P] [Group G] [TopologicalSpace G]
  [IsTopologicalGroup G] [CompactSpace G] [MeasurableSpace G] [BorelSpace G]
  [SecondCountableTopology G]
theorem wilsonBound (a b c d : P → E) (tr : G → ℝ) (ht : Continuous tr)
    (F : (E → G) → ℝ) (hf : Continuous F) (β : ℝ) :
    let A := fun U : E → G => ∑ p, tr (U (a p)*U (b p)*(U (c p))⁻¹*(U (d p))⁻¹)
    let ν := YMMeasure.wilson a b c d tr β
    (deriv (fun u => ∫ x, F x ∂(YMMeasure.wilson a b c d tr u)) β)^2 ≤
      ((∫ x, (F x)^2 ∂ν) - (∫ x, F x ∂ν)^2) *
      ((∫ x, (A x)^2 ∂ν) - (∫ x, A x ∂ν)^2) := by
  intro A ν
  have ha : Continuous A := YMAction.continuous_action a b c d tr ht
  have hd := YMResponse.response (YMHaar.normalized (E → G)) F (fun _ => 0) A
    hf continuous_const ha β
  simp only [zero_add] at hd
  letI : IsProbabilityMeasure ν := YMMeasure.wilsonProbability a b c d tr ht β
  have h := YMCov.covarianceCS ν F A hf ha
  unfold YMMeasure.wilson
  rw [hd.deriv]
  exact h
#print axioms wilsonBound
end YMVariance
