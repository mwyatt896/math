import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace Schur1560
theorem lower (g s d : ℝ) (hd : 0 < d) (hs : 0 < s)
    (h : s*(d-g) ≤ d*g) : s*d/(s+d) ≤ g := by
  apply (div_le_iff₀ (add_pos hs hd)).mpr
  linarith
theorem physical (d s k a : ℝ) (ha : 0 < a) (hk : 0 < k)
    (hd : k*a ≤ d) (hs : k*a ≤ s) : k*a/2 ≤ s*d/(s+d) := by
  have hp := mul_pos hk ha
  apply (le_div_iff₀ (add_pos (hp.trans_le hs) (hp.trans_le hd))).mpr
  nlinarith [mul_le_mul_of_nonneg_right hs (hp.le.trans hd),
    mul_le_mul_of_nonneg_right hd (hp.le.trans hs)]
#print axioms lower
#print axioms physical
end Schur1560
