import YMResponse
import YMSlice
import YMTensor
import Mathlib.Analysis.InnerProductSpace.Basic

/-! §1108. Conditional prediction for continuously tilted compact products.
Only the gradient representation and the two Poincaré inputs are external.
The normalization derivative, covariance, total variance and absorption are
proved for the actual probability measures. -/
open MeasureTheory YMTensor
open scoped RealInnerProductSpace
noncomputable section
namespace YMStripScore

variable {Y : Type} [TopologicalSpace Y] [CompactSpace Y] [MeasurableSpace Y]
    [BorelSpace Y] (ν : Measure Y) [IsProbabilityMeasure ν]
    {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]

/-- Testing in the unnormalized gradient direction removes any factor
depending on the dimension of the slice. -/
theorem directional (S f A : Y → ℝ) (cs : Continuous S) (cf : Continuous f)
    (ca : Continuous A) (g : H) (β c : ℝ) (hc : 0 < c)
    (der : HasDerivAt (fun u : ℝ =>
      ∫ y, f y ∂YMMeasure.law ν (fun z => S z + (u*β)*A z)) ⟪g,g⟫ 0)
    (endpoint : c * variance (YMMeasure.law ν S) A ≤ ‖g‖^2) :
    c * ‖g‖^2 ≤ β^2 * variance (YMMeasure.law ν S) f := by
  let ρ := YMMeasure.law ν S
  letI : IsProbabilityMeasure ρ := YMMeasure.probability ν S cs
  have hm := (hasDerivAt_id' (0:ℝ)).mul_const β
  rw [one_mul] at hm
  have hd := YMResponse.response ν f S A cf cs ca (0*β)
  have hh := hd.comp_of_eq 0 hm rfl
  have h := der.unique hh
  simp only [real_inner_self_eq_norm_sq, zero_mul, add_zero] at h
  have csq : (‖g‖^2)^2 ≤ variance ρ f * variance ρ A * β^2 := by
    rw [h, mul_pow]
    exact mul_le_mul_of_nonneg_right (YMCov.covarianceCS ρ f A cf ca) (sq_nonneg _)
  have vf : 0 ≤ variance ρ f := sub_nonneg.mpr (continuousSecond ρ f cf)
  by_cases hg : g = 0
  · rw [hg, norm_zero, zero_pow (by decide : 2 ≠ 0), mul_zero]
    exact mul_nonneg (sq_nonneg _) vf
  · apply (mul_le_mul_iff_left₀ (sq_pos_of_ne_zero (norm_ne_zero_iff.mpr hg))).mp
    change c * ‖g‖^2 * ‖g‖^2 ≤ β^2 * variance ρ f * ‖g‖^2
    have d := mul_le_mul_of_nonneg_left endpoint (mul_nonneg (sq_nonneg β) vf)
    change β^2 * variance ρ f * (c * variance ρ A) ≤ _ at d
    linarith only [mul_le_mul_of_nonneg_left csq hc.le, d]

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X]
    [BorelSpace X] [T2Space X] [SecondCountableTopology X] [SecondCountableTopology Y]
    (μ : Measure X) [IsProbabilityMeasure μ]

def read (S : X × Y → ℝ) (f : Y → ℝ) (x : X) :=
  ∫ y, f y ∂YMMeasure.law ν (fun z => S (x,z))

omit [MeasurableSpace X] [BorelSpace X]
  [SecondCountableTopology Y] in
theorem readCont (S : X × Y → ℝ) (f : Y → ℝ) (cs : Continuous S) (cf : Continuous f) :
    Continuous (read ν S f) := by
  have sw (x : X) : Continuous (fun z => S (x,z)) :=
    cs.comp (continuous_const.prodMk continuous_id)
  have ci (G : X × Y → ℝ) (cg : Continuous G) : Continuous (fun x => ∫ y, G (x,y) ∂ν) := by
    simpa using continuous_parametric_integral_of_continuous (μ := ν)
      (f := fun x y => G (x,y)) cg isCompact_univ
  have e : read ν S f = fun x => (∫ y, f y * Real.exp (S (x,y)) ∂ν) /
      (∫ y, Real.exp (S (x,y)) ∂ν) := funext fun x => YMLaw.integral_law ν _ (sw x) f
  rw [e]
  exact (ci (fun p => f p.2 * Real.exp (S p)) ((cf.comp continuous_snd).mul cs.rexp)).div
    (ci _ cs.rexp) (fun x => (YMWeight.partition_pos ν _ (sw x)).ne')

theorem tower (S : X × Y → ℝ) (f : Y → ℝ) (cs : Continuous S) (cf : Continuous f) :
    (∫ p, read ν S f p.1 ∂YMMeasure.law (μ.prod ν) S) =
    (∫ p, f p.2 ∂YMMeasure.law (μ.prod ν) S) := by
  rw [YMSlice.disintegrate μ ν S (fun p => read ν S f p.1)
      cs ((readCont ν S f cs cf).comp continuous_fst),
    YMSlice.disintegrate μ ν S (fun p => f p.2) cs (cf.comp continuous_snd)]
  have fixed (x : X) : (∫ _y, read ν S f x ∂YMMeasure.law ν (fun z => S (x,z))) =
      read ν S f x := by
    letI := YMMeasure.probability ν _ (show Continuous (fun z => S (x,z))
      from cs.comp (continuous_const.prodMk continuous_id))
    simp
  simp_rw [fixed]
  rfl

theorem total (S : X × Y → ℝ) (f : Y → ℝ) (cs : Continuous S) (cf : Continuous f) :
    (∫ p, variance (YMMeasure.law ν (fun z => S (p.1,z))) f ∂YMMeasure.law (μ.prod ν) S) =
      variance (YMMeasure.law (μ.prod ν) S) (fun p => f p.2) -
      variance (YMMeasure.law (μ.prod ν) S) (fun p => read ν S f p.1) := by
  let ρ := YMMeasure.law (μ.prod ν) S
  letI : IsProbabilityMeasure ρ := YMMeasure.probability _ S cs
  have ic (p : X × Y → ℝ) (hp : Continuous p) : Integrable p ρ :=
    hp.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  unfold variance
  change (∫ p, read ν S (fun y => (f y)^2) p.1 - (read ν S f p.1)^2 ∂ρ) = _
  rw [integral_sub (ic (fun p => read ν S (fun y => (f y)^2) p.1)
      ((readCont ν S _ cs (cf.pow 2)).comp continuous_fst))
    (ic (fun p => (read ν S f p.1)^2) (((readCont ν S f cs cf).comp continuous_fst).pow 2))]
  unfold ρ
  rw [tower ν μ S (fun y => (f y)^2) cs (cf.pow 2), tower ν μ S f cs cf]
  ring

theorem predict (S : X × Y → ℝ) (f : Y → ℝ) (cs : Continuous S) (cf : Continuous f)
    (grad : X → H) (cg : Continuous grad) (A : X → Y → ℝ) (ca : ∀ x, Continuous (A x))
    (r c : ℝ) (hc : 0 < c)
    (der : ∀ x : X, HasDerivAt (fun u : ℝ =>
      ∫ y, f y ∂YMMeasure.law ν (fun z => S (x,z) + (u*(r*c))*A x z)) ⟪grad x,grad x⟫ 0)
    (endpoint : ∀ x, c * variance (YMMeasure.law ν (fun z => S (x,z))) (A x) ≤ ‖grad x‖^2)
    (interior : c*(1-r^2) * variance (YMMeasure.law (μ.prod ν) S) (fun p => read ν S f p.1) ≤
      ∫ p, ‖grad p.1‖^2 ∂YMMeasure.law (μ.prod ν) S) :
    variance (YMMeasure.law (μ.prod ν) S) (fun p => read ν S f p.1) ≤
      r^2 * variance (YMMeasure.law (μ.prod ν) S) (fun p => f p.2) := by
  let ρ := YMMeasure.law (μ.prod ν) S
  letI : IsProbabilityMeasure ρ := YMMeasure.probability _ S cs
  have ic (p : X × Y → ℝ) (hp : Continuous p) : Integrable p ρ :=
    hp.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have vc : Continuous (fun p : X × Y => variance (YMMeasure.law ν (fun z => S (p.1,z))) f) :=
    ((readCont ν S (fun y => (f y)^2) cs (cf.pow 2)).sub
      ((readCont ν S f cs cf).pow 2)).comp continuous_fst
  have avg := integral_mono
    (ic (fun p => c * ‖grad p.1‖^2) (continuous_const.mul ((cg.comp continuous_fst).norm.pow 2)))
    (ic (fun p => (r*c)^2 * variance (YMMeasure.law ν (fun z => S (p.1,z))) f)
      (continuous_const.mul vc)) (fun p => directional ν (fun z => S (p.1,z)) f (A p.1)
        (cs.comp (continuous_const.prodMk continuous_id)) cf (ca _) (grad p.1) (r*c) c hc
        (der p.1) (endpoint p.1))
  unfold ρ at avg
  rw [integral_const_mul, integral_const_mul, total ν μ S f cs cf] at avg
  apply (mul_le_mul_iff_right₀ (sq_pos_of_pos hc)).mp
  linarith only [avg, mul_le_mul_of_nonneg_left interior hc.le]

#print axioms predict
#print axioms directional
#print axioms readCont
#print axioms tower
#print axioms total
end YMStripScore
