import YMCov
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.Bochner.Set

open MeasureTheory TopologicalSpace
noncomputable section
namespace YMTensor
variable {X Y : Type} [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X]
  [BorelSpace X] [SecondCountableTopology X] [T2Space X]
  [TopologicalSpace Y] [CompactSpace Y] [MeasurableSpace Y]
  [BorelSpace Y] [SecondCountableTopology Y] [T2Space Y]
  (μ : Measure X) [IsProbabilityMeasure μ] (ν : Measure Y) [IsProbabilityMeasure ν]

def variance (f : X → ℝ) := (∫ x, (f x)^2 ∂μ) - (∫ x, f x ∂μ)^2

omit [MeasurableSpace X] [BorelSpace X] [SecondCountableTopology Y] [T2Space Y] in
theorem avg (f : X × Y → ℝ) (hf : Continuous f) :
    Continuous (fun x => ∫ y, f (x,y) ∂ν) := by
  simpa using continuous_parametric_integral_of_continuous (μ := ν)
    (f := fun x y => f (x,y)) hf isCompact_univ

omit [SecondCountableTopology X] [T2Space X] in
theorem centered (f : X → ℝ) (hf : Continuous f) :
    (∫ x, (YMCov.center μ f x)^2 ∂μ) = variance μ f := by
  simpa [variance, pow_two] using YMCov.centeredProduct μ f f hf hf

theorem tensor (f : X × Y → ℝ) (hf : Continuous f) :
    variance (μ.prod ν) f ≤
      (∫ x, variance ν (fun y => f (x,y)) ∂μ) +
      (∫ y, variance μ (fun x => f (x,y)) ∂ν) := by
  let m := fun x => ∫ y, f (x,y) ∂ν
  have cm : Continuous m := avg ν f hf
  let g := fun p : X × Y => YMCov.center μ (fun x => f (x,p.2)) p.1
  have cg : Continuous g :=
    hf.sub ((avg μ (fun p : Y × X => f p.swap) (hf.comp continuous_swap)).comp continuous_snd)
  have ic {Z : Type} [TopologicalSpace Z] [CompactSpace Z] [MeasurableSpace Z]
      [BorelSpace Z] (ρ : Measure Z) [IsProbabilityMeasure ρ]
      {a : Z → ℝ} (ha : Continuous a) : Integrable a ρ :=
    ha.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have eq (x : X) : (∫ y, g (x,y) ∂ν) = YMCov.center μ m x := by
    unfold g YMCov.center m
    erw [integral_sub (ic ν (hf.comp ((continuous_const (y := x)).prodMk continuous_id)))
      (ic ν (avg μ (fun p : Y × X => f p.swap) (hf.comp continuous_swap)))]
    erw [← integral_prod_symm f (ic (μ.prod ν) hf), integral_prod f (ic (μ.prod ν) hf)]
    rfl
  have h := integral_mono (ic μ ((cm.sub (continuous_const (y := ∫ x, m x ∂μ))).pow 2))
    (ic μ (avg ν _ (cg.pow 2))) (fun x => by
      change (YMCov.center μ m x)^2 ≤ ∫ y, g (x,y)^2 ∂ν
      rw [← eq]
      exact continuousSecond ν _ (cg.comp (continuous_const.prodMk continuous_id)))
  change (∫ x, (YMCov.center μ m x)^2 ∂μ) ≤ ∫ x, ∫ y, g (x,y)^2 ∂ν ∂μ at h
  erw [centered μ m cm, ← integral_prod _ (ic (μ.prod ν) (cg.pow 2)),
    integral_prod_symm _ (ic (μ.prod ν) (cg.pow 2))] at h
  have gy (y : Y) : (∫ x, g (x,y)^2 ∂μ) = variance μ (fun x => f (x,y)) :=
    centered μ _ (hf.comp (continuous_id.prodMk continuous_const))
  change variance μ m ≤ ∫ y, ∫ x, g (x,y)^2 ∂μ ∂ν at h
  rw [funext gy] at h
  refine le_trans ?_ (add_le_add_right h _)
  unfold variance m
  erw [integral_prod _ (ic (μ.prod ν) (hf.pow 2)), integral_prod _ (ic (μ.prod ν) hf),
      integral_sub (ic μ (avg ν _ (hf.pow 2))) (ic μ (cm.pow 2))]
  exact le_of_eq (by simp only [Pi.pow_apply, m]; ring)

#print axioms tensor
end YMTensor
