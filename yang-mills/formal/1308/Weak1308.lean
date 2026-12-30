import Blocks1296
set_option autoImplicit false
namespace Weak1308

theorem radial {a b x y : ℝ} (hab : a ≤ b) (hxy : y ≤ x) :
    b*y + a*x ≤ b*x+a*y := by
  linarith only [mul_nonneg (sub_nonneg.mpr hab) (sub_nonneg.mpr hxy)]

theorem variation {u v : ℝ} (hu : 0 ≤ u) 
    (h : v^2 ≤ u^2/4) : v/2 ≤ u/4 := by
  nlinarith

theorem column {τ σ r b : ℝ} 
    (hr : τ < r) (hu : r < 1) (hc : 12*σ*(1+τ) < 1-τ)
    (hw : 12*σ*(r+τ) ≤ (r-τ)*b) : 12*σ*(1+τ)/(1-τ) < 1 ∧
    12*σ*((r+τ)/(r-τ)) ≤ b := by
  constructor
  · exact (div_lt_one (by linarith : 0 < 1-τ)).mpr hc
  · rw [← mul_div_assoc]
    exact (div_le_iff₀ (by linarith : 0 < r-τ)).mpr (by linarith only [hw])

theorem weighted {x y r : ℝ} {n : ℕ} (hr : 0 < r)
    (h : x * (1/r)^n ≤ y) : x ≤ y*r^n := by
  rw [one_div, inv_pow, ← div_eq_mul_inv] at h
  exact (div_le_iff₀ (by positivity)).mp h

theorem sweep {m b x e : ℝ} (hb : b < 1) 
    (h : x ≤ m + b*(m/(1-b)+e)) :
    x ≤ m/(1-b)+b*e := by
  have t := div_mul_cancel₀ m (by linarith : 1-b ≠ 0)
  linarith only [t,h]

#print axioms sweep
#print axioms radial
#print axioms variation
#print axioms column
#print axioms weighted
end Weak1308
