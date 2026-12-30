import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace Gap1428
theorem transfer (x p q t : ℝ) (ht : t ≤ 1)
    (mass : x*(t*(1-p)+p) ≤ t) (core : x*(1-p) ≤ q) :
    (1-t)*(1-q) ≤ 1-x := by
  nlinarith only [mass, mul_le_mul_of_nonneg_left core (sub_nonneg.mpr ht)]
#print axioms transfer
end Gap1428
