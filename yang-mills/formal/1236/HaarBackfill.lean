import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Function.LocallyIntegrable
import Mathlib.Tactic.Linarith
open MeasureTheory
noncomputable section
variable {X : Type} [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X]
  [BorelSpace X] (μ : Measure X) [IsProbabilityMeasure μ]
theorem continuousSecond (f : X → ℝ) (hf : Continuous f) :
    (∫ x, f x ∂μ)^2 ≤ ∫ x, (f x)^2 ∂μ := by
  let a := ∫ x, f x ∂μ
  have h1 : Integrable (fun x => f x ^ 2) μ := (hf.pow 2).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have h2 : Integrable (fun x => 2*a*f x) μ := ((continuous_const.mul hf) : Continuous (fun x => 2*a*f x)).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have h : 0 ≤ ∫ x, (f x)^2 - 2*a*f x + a^2 ∂μ :=
    integral_nonneg (fun x => by change 0 ≤ (f x)^2 - 2*a*f x + a^2; nlinarith [sq_nonneg (f x - a)])
  rw [integral_add (show Integrable (fun x => (f x)^2 - 2*a*f x) μ from h1.sub h2) (integrable_const _), integral_sub h1 h2, integral_const_mul, integral_const] at h
  simp only [probReal_univ, one_smul] at h
  change a^2 ≤ _
  change 0 ≤ (∫ x, (f x)^2 ∂μ) - 2*a*a + a^2 at h
  linarith
#print axioms continuousSecond

theorem continuousCS (f g : X → ℝ) (hf : Continuous f) (hg : Continuous g) :
    (∫ x, f x*g x ∂μ)^2 ≤ (∫ x, (f x)^2 ∂μ)*(∫ x, (g x)^2 ∂μ) := by
  let a := ∫ x, (f x)^2 ∂μ
  let b := ∫ x, f x*g x ∂μ
  let c := ∫ x, (g x)^2 ∂μ
  have ic (F : X → ℝ) (h : Continuous F) : Integrable F μ :=
    h.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have quad (u v : ℝ) : 0 ≤ u^2*a + 2*u*v*b + v^2*c := by
    have p : 0 ≤ ∫ x, u^2*(f x)^2 + 2*u*v*(f x*g x) + v^2*(g x)^2 ∂μ := by
      apply integral_nonneg
      intro x
      change 0 ≤ u^2*(f x)^2 + 2*u*v*(f x*g x) + v^2*(g x)^2
      nlinarith [sq_nonneg (u*f x+v*g x)]
    rw [integral_add (ic _ (by fun_prop)) (ic _ (by fun_prop)),
        integral_add (ic _ (by fun_prop)) (ic _ (by fun_prop)),
        integral_const_mul, integral_const_mul, integral_const_mul] at p
    exact p
  change b^2 ≤ a*c
  have ha : 0 ≤ a := by nlinarith [quad 1 0]
  have hc : 0 ≤ c := by nlinarith [quad 0 1]
  rcases ha.eq_or_lt with h|h
  · have z : b=0 := by
      by_contra hn
      have h1 := quad (-(c+1)) b
      rw [← h] at h1
      nlinarith [sq_pos_of_ne_zero hn, mul_nonneg hc (sq_nonneg b)]
    rw [z, ← h]; norm_num
  · apply le_of_mul_le_mul_left _ h
    nlinarith [quad b (-a)]
#print axioms continuousCS
