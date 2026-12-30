import YMTriangularRange

open MeasureTheory Function Finset YMRotations Metric YMLiftCost YMTriangularRange
open scoped Quaternion
noncomputable section
namespace YMTriangularSplit

local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)
variable {E P : Type} [DecidableEq E] [Fintype P] [Fintype E]
variable (a b c d : P → E) (β : ℝ)
variable (f u : (E → Q) → ℝ) (hf : Continuous f) (hu : Continuous u)

include hf hu
omit [Fintype E] in
theorem residualSub (j : E) :
    r a b c d β j (f-u) = r a b c d β j f - r a b c d β j u := by
  funext U
  let K := YMColumn.link a b c d (coord 0) β j U
  letI : IsProbabilityMeasure K := YMMeasure.probability (YMHaar.normalized Q)
      (fun v => score a b c d β (update U j v))
      ((score_cont a b c d β).comp (continuous_const.update j continuous_id))
  have i₁ : Integrable (fun v => f (update U j v)) K :=
    YMReference.ic K (hf.comp (continuous_const.update j continuous_id))
  have i₂ : Integrable (fun v => u (update U j v)) K :=
    YMReference.ic K (hu.comp (continuous_const.update j continuous_id))
  simp only [r, predict, Pi.sub_apply]
  erw [integral_sub i₁ i₂]
  ring

theorem generatorSub :
    L a b c d β (f-u) = L a b c d β f - L a b c d β u := by
  funext U
  simp only [L, residualSub a b c d β f u hf hu, Pi.sub_apply, Finset.sum_sub_distrib]

theorem energySplit :
    (∑ j, energy a b c d β j f) ≤
      2 * (∑ j, energy a b c d β j (f-u)) + 2 * (∑ j, energy a b c d β j u) := by
  let ν := μ a b c d β
  letI : IsProbabilityMeasure ν :=
    YMMeasure.wilsonProbability a b c d _ (continuous_coord 0) β
  rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
  apply sum_le_sum
  intro j _
  have hi (x : (E → Q) → ℝ) (hx : Continuous x) :
      Integrable (fun U => r a b c d β j x U ^ 2) ν :=
    YMReference.ic ν ((hx.sub (predict_cont a b c d β j x hx)).pow 2)
  unfold energy
  rw [← integral_const_mul, ← integral_const_mul,
    ← integral_add ((hi (f-u) (hf.sub hu)).const_mul 2) ((hi u hu).const_mul 2)]
  refine integral_mono (hi f hf) (((hi (f-u) (hf.sub hu)).const_mul 2).add
    ((hi u hu).const_mul 2)) ?_
  intro U
  simp only [residualSub a b c d β f u hf hu, Pi.sub_apply]
  linarith only [sq_nonneg (r a b c d β j f U - 2 * r a b c d β j u U)]

theorem generatorSplit :
    (∫ U, (L a b c d β (f-u) U)^2 ∂μ a b c d β) ≤
      2 * (∫ U, (L a b c d β f U)^2 ∂μ a b c d β) +
      2 * (∫ U, (L a b c d β u U)^2 ∂μ a b c d β) := by
  let ν := μ a b c d β
  letI : IsProbabilityMeasure ν :=
    YMMeasure.wilsonProbability a b c d _ (continuous_coord 0) β
  have hi (x : (E → Q) → ℝ) (hx : Continuous x) :
      Integrable (fun U => L a b c d β x U ^ 2) ν :=
    YMReference.ic ν ((contL a b c d β x hx).pow 2)
  rw [← integral_const_mul, ← integral_const_mul,
    ← integral_add ((hi f hf).const_mul 2) ((hi u hu).const_mul 2)]
  refine integral_mono (hi (f-u) (hf.sub hu))
    (((hi f hf).const_mul 2).add ((hi u hu).const_mul 2)) ?_
  intro U
  simp only [generatorSub a b c d β f u hf hu, Pi.sub_apply]
  linarith only [sq_nonneg (L a b c d β f U + L a b c d β u U)]

#print axioms residualSub
#print axioms generatorSub
#print axioms energySplit
#print axioms generatorSplit
end YMTriangularSplit
