import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace Cover1464
theorem relax (d b g u : ℝ) (h : d+g ≤ b) (hu : u ≤ d) :
    g ≤ b-u := by linarith
theorem frame (f b g : ℝ) (hf : 0 ≤ f) (hb : 0 < b)
    (h : b^2 ≤ f*g) (hu : g ≤ b) : b ≤ f := by
  have e : b*b ≤ f*b := by nlinarith [mul_le_mul_of_nonneg_left hu hf]
  exact le_of_mul_le_mul_right e hb
theorem sharpen (f b g : ℝ) (hf : 0 ≤ f) (hb : 0 < b)
    (h : b^2 ≤ f*g) (hu : g ≤ b-b^2) : b ≤ f*(1-b) := by
  have e : b*b ≤ (f*(1-b))*b := by nlinarith [mul_le_mul_of_nonneg_left hu hf]
  exact le_of_mul_le_mul_right e hb
#print axioms relax
#print axioms frame
#print axioms sharpen
end Cover1464
