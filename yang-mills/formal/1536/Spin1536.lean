import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace Spin1536
theorem boost (c s x y : ℝ) (h : c^2 - s^2 = 1) (hxy : x^2+y^2 ≤ 1) :
    (1+c*x)^2+(s*y)^2 ≤ (c+x)^2 := by
  nlinarith [congrArg (fun z : ℝ => z*x^2) h,
    mul_le_mul_of_nonneg_left hxy (sq_nonneg s)]
theorem window (b j t u : ℝ) (hu : 8*b*u = j)
    (hw : b*(t-u)^2 ≤ 1/4) :
    2*b*u^2 - 1/2 ≤ j*t/2 - 2*b*t^2 := by
  rw [← hu]
  linarith
theorem high (b j : ℝ) (hb : 0 ≤ b) (h : 4*b ≤ j) : j/8 ≤ j/4-b/4 := by linarith
#print axioms boost
#print axioms window
#print axioms high
end Spin1536
