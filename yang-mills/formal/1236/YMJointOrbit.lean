import YMJoint
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Tactic.FieldSimp

/-! Two independent sign reversals of the compensated cross-integrand. -/
noncomputable section
namespace YMJointOrbit
open MeasureTheory Real

theorem tanhRatio (B : ℝ) :
    tanh B = (exp (2*B)-1)/(exp (2*B)+1) := by
  rw [tanh_eq, show 2*B = B+B by ring, exp_add, exp_neg]
  field_simp

theorem factor (B t : ℝ) (ht : |t| ≤ B) :
    |1 - exp (2*t)| ≤ tanh B * (1 + exp (2*t)) := by
  have h₁ : exp (2*t) ≤ exp (2*B) := exp_le_exp.mpr (by linarith [(abs_le.mp ht).2])
  have h₂ : 1 ≤ exp (2*t) * exp (2*B) := by
    rw [← exp_add, ← exp_zero]
    exact exp_le_exp.mpr (by linarith [(abs_le.mp ht).1])
  rw [tanhRatio, div_mul_eq_mul_div, le_div_iff₀ (by linarith [exp_pos (2*B)]),
    ← abs_of_pos (show 0 < exp (2*B)+1 by linarith [exp_pos (2*B)]),
    ← abs_mul]
  apply abs_le.mpr
  constructor <;> linarith

theorem pair (B t a : ℝ) (ht : |t| ≤ B) :
    |a + -exp (2*t)*a| ≤ tanh B * (|a| + |-exp (2*t)*a|) := by
  have h := mul_le_mul_of_nonneg_right (factor B t ht) (abs_nonneg a)
  rw [show a + -exp (2*t)*a = (1-exp (2*t))*a by ring, abs_mul, abs_mul,
      abs_neg, abs_of_pos (exp_pos _)]
  linarith

variable {X : Type*} [MeasurableSpace X] {μ : Measure X}

theorem symm (F : X → ℝ) (hF : Integrable F μ)
    (s : X → X) (hs : MeasurePreserving s μ μ) (he : MeasurableEmbedding s)
    (B : ℝ) (t : X → ℝ) (ht : ∀ x, |t x| ≤ B)
    (flip : ∀ x, F (s x) = -exp (2*t x) * F x) :
    (∫ x, |F x + F (s x)| ∂μ) ≤ tanh B * ((∫ x, |F x| ∂μ) + (∫ x, |F x| ∂μ)) := by
  have hS : Integrable (fun x => F (s x)) μ := hs.integrable_comp_of_integrable hF
  calc
    _ ≤ ∫ x, tanh B * (|F x| + |F (s x)|) ∂μ := by
      refine integral_mono (hF.add hS).abs ((hF.abs.add hS.abs).const_mul _) ?_
      intro x
      change |F x + F (s x)| ≤ tanh B * (|F x| + |F (s x)|)
      rw [flip]
      exact pair _ _ _ (ht x)
    _ = _ := by rw [integral_const_mul, integral_add hF.abs hS.abs,
                  hs.integral_comp he (fun x => |F x|)]

theorem one (F : X → ℝ) (hF : Integrable F μ)
    (s : X → X) (hs : MeasurePreserving s μ μ) (he : MeasurableEmbedding s)
    (B : ℝ) (t : X → ℝ) (ht : ∀ x, |t x| ≤ B)
    (flip : ∀ x, F (s x) = -exp (2*t x) * F x) :
    |∫ x, F x ∂μ| ≤ tanh B * (∫ x, |F x| ∂μ) := by
  have hS : Integrable (fun x => F (s x)) μ := hs.integrable_comp_of_integrable hF
  have h := abs_integral_le_integral_abs.trans (symm F hF s hs he B t ht flip)
  rw [integral_add hF hS, hs.integral_comp he F, ← two_mul, abs_mul, abs_of_pos (by norm_num : (0:ℝ)<2)] at h
  linarith

theorem two (F : X → ℝ) (hF : Integrable F μ)
    (s r : X → X) (hs : MeasurePreserving s μ μ) (hr : MeasurePreserving r μ μ)
    (es : MeasurableEmbedding s) (er : MeasurableEmbedding r)
    (comm : ∀ x, s (r x) = r (s x))
    (B : ℝ) (hB : 0 ≤ B) (t u : X → ℝ) (ht : ∀ x, |t x| ≤ B) (hu : ∀ x, |u x| ≤ B)
    (fix : ∀ x, u (s x) = u x)
    (flip : ∀ x, F (s x) = -exp (2*t x) * F x)
    (flop : ∀ x, F (r x) = -exp (2*u x) * F x) :
    |∫ x, F x ∂μ| ≤ tanh B ^ 2 * (∫ x, |F x| ∂μ) := by
  have hS : Integrable (fun x => F (s x)) μ := hs.integrable_comp_of_integrable hF
  have hp : 0 ≤ tanh B := by
    rw [tanh_eq_sinh_div_cosh]
    exact div_nonneg (sinh_nonneg_iff.mpr hB) (cosh_pos B).le
  have hG : ∀ x, F (r x) + F (s (r x)) = -exp (2*u x) * (F x + F (s x)) := by
    intro x
    rw [comm, flop, flop, fix, mul_add]
  have h := (one (fun x => F x + F (s x)) (hF.add hS) r hr er B u hu hG).trans
    (mul_le_mul_of_nonneg_left (symm F hF s hs es B t ht flip) hp)
  rw [integral_add hF hS, hs.integral_comp es F, ← two_mul, abs_mul, abs_of_pos (by norm_num : (0:ℝ)<2)] at h
  linarith

#print axioms tanhRatio
#print axioms factor
#print axioms pair
#print axioms symm
#print axioms one
#print axioms two
end YMJointOrbit

namespace YMJointOrbit
open Real

theorem sharp447 : 5 * tanh 0.447 ^ 2 < 0.882 := by
  have hb := Real.exp_bound' (x := 0.894) (by norm_num) (by norm_num) (n := 7) (by decide)
  have he : Real.exp 0.894 < 71/29 := by
    exact lt_of_le_of_lt hb (by norm_num [Finset.sum_range_succ, Nat.factorial])
  have ht : tanh 0.447 < 0.42 := by
    rw [tanhRatio, show (2:ℝ)*0.447 = 0.894 by norm_num, div_lt_iff₀ (by linarith [exp_pos 0.894])]
    linarith
  have hp : 0 ≤ tanh 0.447 := by
    rw [tanh_eq_sinh_div_cosh]
    exact div_nonneg (sinh_nonneg_iff.mpr (by norm_num)) (cosh_pos _).le
  nlinarith

#print axioms sharp447
end YMJointOrbit
