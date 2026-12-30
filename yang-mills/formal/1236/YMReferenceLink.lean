import YMReferenceTilt
import YMLiftCostEnergy
import YMProduct

open MeasureTheory Function Finset YMRotations Metric
open scoped Quaternion
noncomputable section
namespace YMLiftCost

local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)

variable {E P : Type} [DecidableEq E] [Fintype P] [Fintype E]
variable (a b c d : P → E) (β : ℝ)

/-- Haar integration after resampling one coordinate. -/
theorem resample (j : E) (F : (E → Q) → ℝ) (hc : Continuous F) :
    (∫ U, F U ∂YMHaar.normalized (E → Q)) =
      ∫ U, ∫ v, F (update U j v) ∂YMHaar.normalized Q ∂YMHaar.normalized (E → Q) := by
  let put := fun z : (E → Q) × Q => update z.1 j z.2
  have hm : ∀ x y, put (x*y) = put x * put y := by
    intro x y
    funext e
    by_cases h : e = j
    · subst e
      simp only [put, Pi.mul_apply, update_self]
      rfl
    · simp only [put, Pi.mul_apply, update_of_ne h]
      rfl
  let φ : ((E → Q) × Q) →* (E → Q) := MonoidHom.mk' put hm
  have hs : Surjective φ := by
    intro U
    refine ⟨(U,U j), ?_⟩
    exact update_eq_self j U
  let m := (YMHaar.normalized (E → Q)).prod (YMHaar.normalized Q)
  have hp : MeasurePreserving put m (YMHaar.normalized (E → Q)) :=
    MonoidHom.measurePreserving (f := φ) (continuous_update j) hs (by rw [measure_univ, measure_univ])
  have hmap := integral_map (μ := m) hp.measurable.aemeasurable hc.aestronglyMeasurable
  rw [hp.map_eq] at hmap
  have hint : Integrable (fun z => F (put z)) m :=
    YMReference.ic m (hc.comp (continuous_update j))
  rw [integral_prod _ hint] at hmap
  exact hmap

theorem linkOrth (j : E) (f g : (E → Q) → ℝ) (hf : Continuous f) (hg : Continuous g)
    (blind : ∀ U v, g (update U j v) = g U) :
    (∫ U, g U * r a b c d β j f U ∂μ a b c d β) = 0 := by
  let F := fun U => g U * r a b c d β j f U * Real.exp (score a b c d β U)
  have hS := score_cont a b c d β
  have hF : Continuous F := (hg.mul (hf.sub (predict_cont a b c d β j f hf))).mul hS.rexp
  change (∫ U, g U * r a b c d β j f U
    ∂YMMeasure.law (YMHaar.normalized (E → Q)) (score a b c d β)) = 0
  rw [YMLaw.integral_law _ _ hS, resample j F hF]
  have h (U : E → Q) : (∫ v, F (update U j v) ∂YMHaar.normalized Q) = 0 := by
    simp only [F, blind, r, predict_blind, mul_assoc]
    rw [integral_const_mul]
    have hz := YMReference.tiltZero (YMHaar.normalized Q)
      (fun v => score a b c d β (update U j v)) (fun v => f (update U j v))
      (hS.comp (continuous_const.update j continuous_id))
      (hf.comp (continuous_const.update j continuous_id)) (predict a b c d β j f U) rfl
    rw [hz, mul_zero]
  simp only [h, integral_zero, zero_div]

theorem energyUpper (j : E) (f : (E → Q) → ℝ) (hf : Continuous f) :
    energy a b c d β j f ≤ ∫ U, f U ^ 2 ∂μ a b c d β := by
  let ν := μ a b c d β
  letI : IsProbabilityMeasure ν :=
    YMMeasure.wilsonProbability a b c d _ (continuous_coord 0) β
  let p := predict a b c d β j f
  let s := r a b c d β j f
  have cp : Continuous p := predict_cont a b c d β j f hf
  have cs : Continuous s := hf.sub cp
  have ho := linkOrth a b c d β j f p hf cp (predict_blind a b c d β j f)
  have he : (fun U => f U ^ 2) = fun U => s U ^ 2 + p U ^ 2 + 2 * (p U * s U) := by
    funext U
    unfold s r p
    ring
  have h1 : Integrable (fun U => s U ^ 2) ν := YMReference.ic _ (cs.pow 2)
  have h2 : Integrable (fun U => p U ^ 2) ν := YMReference.ic _ (cp.pow 2)
  have h3 : Integrable (fun U => 2 * (p U * s U)) ν :=
    YMReference.ic _ (continuous_const.mul (cp.mul cs))
  change (∫ U, s U ^ 2 ∂ν) ≤ ∫ U, f U ^ 2 ∂ν
  rw [he]
  erw [integral_add (h1.add h2) h3, integral_add h1 h2, integral_const_mul,
    ho, mul_zero, add_zero]
  exact le_add_of_nonneg_right (integral_nonneg fun U => sq_nonneg _)

theorem energyBlind (j : E) (f g : (E → Q) → ℝ) (hf : Continuous f) (hg : Continuous g)
    (blind : ∀ U v, g (update U j v) = g U) :
    energy a b c d β j (f + g) = energy a b c d β j f := by
  have e : r a b c d β j (f + g) = r a b c d β j f := by
    funext U
    let K := YMColumn.link a b c d (coord 0) β j U
    letI : IsProbabilityMeasure K := YMMeasure.probability (YMHaar.normalized Q)
      (fun v => score a b c d β (update U j v))
      ((score_cont a b c d β).comp (continuous_const.update j continuous_id))
    have hi : Integrable (fun v => f (update U j v)) K :=
      YMReference.ic K (hf.comp (continuous_const.update j continuous_id))
    have hi' : Integrable (fun v => g (update U j v)) K :=
      YMReference.ic K (hg.comp (continuous_const.update j continuous_id))
    simp only [r, predict, Pi.add_apply]
    erw [integral_add hi hi']
    change f U + g U - ((∫ v, f (update U j v) ∂K) +
      (∫ v, g (update U j v) ∂K)) = f U - ∫ v, f (update U j v) ∂K
    simp only [blind, integral_const, probReal_univ, one_smul, add_sub_add_right_eq_sub]
  unfold energy
  rw [e]

#print axioms resample
#print axioms linkOrth
#print axioms energyUpper
#print axioms energyBlind
end YMLiftCost
