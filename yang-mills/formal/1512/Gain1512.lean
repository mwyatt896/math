import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace Gain1512
theorem two_colors (k j₀ j₁ c s t : ℝ) (hc : 0 ≤ c)
    (hs : s ≤ t) (h : c*t ≤ k*j₀ + k*j₁) :
    2*k*(s+(j₀+j₁)/2) ≥ (2*k+c)*s := by
  nlinarith [mul_le_mul_of_nonneg_left hs hc]
theorem dual_drop (s t c : ℝ) (hs : 0 < s) (hc : 0 ≤ c)
    (h : (1+c)*s ≤ t) : 1/t ≤ 1/((1+c)*s) := by
  exact one_div_le_one_div_of_le (mul_pos (by linarith) hs) h
#print axioms two_colors
#print axioms dual_drop
end Gain1512
