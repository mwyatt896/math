import YMHaar
import YMAction
import YMWeight
import HaarBackfill
import Mathlib.MeasureTheory.Measure.WithDensity
open MeasureTheory TopologicalSpace
noncomputable section
namespace YMMeasure
variable {X : Type} [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X]
  [BorelSpace X] (μ : Measure X) [IsProbabilityMeasure μ]
def law (S : X → ℝ) : Measure X :=
  μ.withDensity (fun x => ENNReal.ofReal (Real.exp (S x) / (∫ y, Real.exp (S y) ∂μ)))

theorem probability (S : X → ℝ) (hS : Continuous S) : IsProbabilityMeasure (law μ S) := by
  have hz := YMWeight.partition_pos μ S hS
  let Z := ∫ y, Real.exp (S y) ∂μ
  have hi := (YMWeight.weight_integrable μ S hS).div_const Z
  have hp : 0 ≤ᵐ[μ] (fun x => Real.exp (S x) / Z) :=
    Filter.Eventually.of_forall (fun x => div_nonneg (Real.exp_pos _).le hz.le)
  constructor
  rw [law, withDensity_apply _ MeasurableSet.univ, setLIntegral_univ,
    ← ofReal_integral_eq_lintegral_ofReal hi hp, integral_div]
  change ENNReal.ofReal (Z/Z) = 1
  rw [div_self hz.ne', ENNReal.ofReal_one]

variable {E P G : Type} [Fintype E] [Fintype P] [Group G] [TopologicalSpace G]
  [IsTopologicalGroup G] [T2Space G] [CompactSpace G]
  [MeasurableSpace G] [BorelSpace G] [SecondCountableTopology G]
def wilson (a b c d : P → E) (tr : G → ℝ) (β : ℝ) : Measure (E → G) :=
  law (YMHaar.normalized (E → G)) (fun U => β * ∑ p, tr (U (a p)*U (b p)*(U (c p))⁻¹*(U (d p))⁻¹))

omit [T2Space G] in
theorem wilsonProbability (a b c d : P → E) (tr : G → ℝ) (ht : Continuous tr) (β : ℝ) :
    IsProbabilityMeasure (wilson a b c d tr β) :=
  probability _ _ (continuous_const.mul (YMAction.continuous_action a b c d tr ht))

omit [T2Space G] in
theorem wilsonCS (a b c d : P → E) (tr : G → ℝ) (ht : Continuous tr) (β : ℝ)
    (f g : (E → G) → ℝ) (hf : Continuous f) (hg : Continuous g) :
    (∫ x, f x*g x ∂(wilson a b c d tr β))^2 ≤
    (∫ x, (f x)^2 ∂(wilson a b c d tr β))*(∫ x, (g x)^2 ∂(wilson a b c d tr β)) := by
  letI := wilsonProbability a b c d tr ht β
  exact continuousCS _ f g hf hg
#print axioms probability
#print axioms wilsonProbability
#print axioms wilsonCS
end YMMeasure
