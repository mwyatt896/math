import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace Combine1452
theorem transfer (d c y z : ℝ) (h : c*y + c*z ≤ d/2)
    (n : y+z = 1-d) : 2*c ≤ (1+2*c)*d := by
  have e : c*(y+z) = c*(1-d) := by rw [n]
  nlinarith only [h,e]
theorem charged (d c v : ℝ) (hc : 0 ≤ c) (hv : 18/100 ≤ v)
    (h : 2*c*v ≤ (1+2*c)*d) :
    36/100*c ≤ (1+2*c)*d := by nlinarith
#print axioms transfer
#print axioms charged
end Combine1452
