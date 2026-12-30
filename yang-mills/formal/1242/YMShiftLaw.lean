import YMMeasure

open MeasureTheory
namespace YMShiftLaw

/-- A common shift in the log weight cancels in the normalized density. -/
theorem shift {X : Type} [MeasurableSpace X] (μ : Measure X) (S : X → ℝ) (c : ℝ) :
    YMMeasure.law μ (fun x => S x + c) = YMMeasure.law μ S := by
  unfold YMMeasure.law
  apply congrArg (Measure.withDensity μ)
  funext x
  simp only [Real.exp_add, integral_mul_const, mul_div_mul_right _ _ (Real.exp_pos c).ne']

#print axioms shift
end YMShiftLaw
