import Mathlib.Probability.Distributions.Gaussian.Multivariate
import Mathlib.Analysis.InnerProductSpace.Projection.Reflection

noncomputable section
open MeasureTheory ProbabilityTheory Real
open scoped RealInnerProductSpace
namespace WyattColor

def scale := √(2 * Real.pi)

theorem scalePos : 0 < scale := by unfold scale; positivity

theorem unitIntegral :
    (∫ x : ℝ in Set.Ioi 0, x * Real.exp (-(1/2:ℝ) * x^2)) = 1 := by
  have h := integral_mul_cexp_neg_mul_sq (b:=((1/2:ℝ):ℂ)) (by norm_num)
  apply Complex.ofReal_injective
  rw [← integral_complex_ofReal]
  simp only [Complex.ofReal_mul,Complex.ofReal_neg,Complex.ofReal_pow,Complex.ofReal_exp]
  exact h.trans (by norm_num)

theorem calibrated :
    scale * (∫ x : ℝ, max 0 x ∂gaussianReal 0 1) = 1 := by
  rw [integral_gaussianReal_eq_integral_smul (by norm_num : (1 : NNReal) ≠ 0)]
  have eq : (fun x : ℝ => gaussianPDFReal 0 1 x • max 0 x) =
      (Set.Ioi 0).indicator (fun x : ℝ => scale⁻¹ * (x * Real.exp (-(1/2:ℝ) * x^2))) := by
    ext x
    by_cases hx : 0 < x
    · rw [Set.indicator_of_mem (show x ∈ Set.Ioi 0 from hx),max_eq_right hx.le]
      simp only [gaussianPDFReal, NNReal.coe_one, mul_one, sub_zero, smul_eq_mul,
        scale, one_div]
      ring_nf
    · rw [Set.indicator_of_notMem (show x ∉ Set.Ioi 0 from hx),max_eq_left (not_lt.mp hx)]
      simp
  rw [eq, integral_indicator measurableSet_Ioi, integral_const_mul,unitIntegral,mul_one,
      mul_inv_cancel₀ scalePos.ne']

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]

theorem dualEndpoint (L : StrongDual ℝ E) :
    scale * (∫ x, max 0 (L x) ∂stdGaussian E) = ‖L‖ := by
  have law : (stdGaussian E).map L = (gaussianReal 0 1).map (‖L‖ * ·) := by
    rw [IsGaussian.map_eq_gaussianReal L, integral_strongDual_stdGaussian,
      variance_dual_stdGaussian,gaussianReal_map_const_mul,mul_zero,mul_one]
    congr 1
    ext
    exact Real.coe_toNNReal _ (sq_nonneg _)
  have cont : Continuous (fun x : ℝ => max 0 x) := by fun_prop
  rw [← integral_map L.continuous.aemeasurable cont.aestronglyMeasurable,
    law, integral_map (by fun_prop) cont.aestronglyMeasurable]
  have eq : (fun x : ℝ => max 0 (‖L‖ * x)) = (fun x : ℝ => ‖L‖ * max 0 x) := by
    ext x
    rw [mul_max_of_nonneg _ _ (norm_nonneg _),mul_zero]
  rw [eq, integral_const_mul,mul_left_comm,calibrated,mul_one]

theorem endpoint (v : E) :
    scale * (∫ x, max 0 ⟪v,x⟫ ∂stdGaussian E) = ‖v‖ := by
  simpa only [InnerProductSpace.toDual_apply_apply, LinearIsometryEquiv.norm_map]
    using dualEndpoint (InnerProductSpace.toDual ℝ E v)

#print axioms scalePos
#print axioms unitIntegral
#print axioms calibrated
#print axioms dualEndpoint
#print axioms endpoint
end WyattColor
