import YMWeight
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
open MeasureTheory
namespace YMOverlap

theorem pointwise (s t B : ℝ) (h : |t-s| ≤ B) :
    Real.exp s + Real.exp t ≤ 2 * Real.cosh (B/2) * Real.exp ((s+t)/2) := by
  have hc : Real.cosh ((t-s)/2) ≤ Real.cosh (B/2) := by
    apply Real.cosh_le_cosh.mpr
    rw [abs_div, abs_div]
    exact div_le_div_of_nonneg_right (h.trans (le_abs_self _)) (abs_nonneg _)
  calc
    _ = 2 * Real.cosh ((t-s)/2) * Real.exp ((s+t)/2) := by
      rw [Real.cosh_eq, mul_div_cancel₀ _ (by norm_num : (2:ℝ) ≠ 0)]
      rw [add_mul, ← Real.exp_add, ← Real.exp_add,
        show (t-s)/2 + (s+t)/2 = t by ring,
        show -((t-s)/2) + (s+t)/2 = s by ring, add_comm]
    _ ≤ _ := mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_left hc (by norm_num)) (Real.exp_pos _).le

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X]
  [BorelSpace X] (μ : Measure X) [IsProbabilityMeasure μ]

theorem overlap (S T : X → ℝ) (hS : Continuous S) (hT : Continuous T)
    (B : ℝ) (h : ∀ x, |T x - S x| ≤ B) :
    (∫ x, Real.exp (S x) ∂μ) * (∫ x, Real.exp (T x) ∂μ) ≤
      (Real.cosh (B/2))^2 * (∫ x, Real.exp ((S x + T x)/2) ∂μ)^2 := by
  have hs := YMWeight.weight_integrable μ S hS
  have ht := YMWeight.weight_integrable μ T hT
  have hm := YMWeight.weight_integrable μ (fun x => (S x + T x)/2) ((hS.add hT).div_const 2)
  have hh := integral_mono (hs.add ht) (hm.const_mul (2 * Real.cosh (B/2)))
    (fun x => pointwise (S x) (T x) B (h x))
  simp only [Pi.add_apply, integral_add hs ht, integral_const_mul] at hh
  have hn := add_nonneg (YMWeight.partition_pos μ S hS).le (YMWeight.partition_pos μ T hT).le
  have hp := pow_le_pow_left₀ hn hh 2
  nlinarith only [hp, sq_nonneg ((∫ x, Real.exp (S x) ∂μ) - (∫ x, Real.exp (T x) ∂μ))]

#print axioms pointwise
#print axioms overlap
end YMOverlap
