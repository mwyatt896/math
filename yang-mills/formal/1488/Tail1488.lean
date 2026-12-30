import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace Tail1488
theorem highAxis (mass low tail : ℝ) (hm : mass ≤ 3*low + 3*tail)
    (hl : 6*low ≤ mass) : mass ≤ 6*tail := by
  linarith
theorem loss (w b z t d eps : ℝ) (hw : 0 ≤ w)
    (hc : b^2 ≤ w*t) (ht : t ≤ eps*d) (hz : w*d ≤ z) (he : 0 ≤ eps) :
    b^2 ≤ eps*z := by
  calc
    b^2 ≤ w*t := hc
    _ ≤ w*(eps*d) := mul_le_mul_of_nonneg_left ht hw
    _ = eps*(w*d) := by ac_rfl
    _ ≤ eps*z := mul_le_mul_of_nonneg_left hz he
#print axioms highAxis
#print axioms loss
end Tail1488
