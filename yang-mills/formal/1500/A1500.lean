import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic

namespace A1500

theorem angle (q x d g : ℝ) (hx : x < 1)
    (hlo : g ≤ d) (hhi : d ≤ 1 - (1-x)*q) :
    q ≤ (1-g)/(1-x) := by
  apply (le_div_iff₀ (by linarith : 0 < 1-x)).mpr
  linarith

theorem inverseBudget (u m d c : ℝ) (hd : 0 < d) (hu : 0 ≤ u)
    (hc : 1 ≤ c*m) (hm : 0 ≤ m) (he : u*c ≤ d) :
    u/d ≤ m := by
  apply (div_le_iff₀ hd).mpr
  have h := mul_le_mul_of_nonneg_left hc hu
  have h' := mul_le_mul_of_nonneg_right he hm
  linarith

theorem counting (u eps n t : ℝ) (h : n*(u/eps) ≤ t)
    (he : 0 < eps) : n*u ≤ t*eps := by
  rw [← mul_div_assoc] at h
  exact (div_le_iff₀ he).mp h

theorem leakage (u d t r : ℝ) (hd : d ≤ 1) (hr : r ≤ t)
    (h : u ≤ d*(1-r) + r) : u ≤ d + (1-d)*t := by
  have hp := mul_le_mul_of_nonneg_left hr (sub_nonneg.mpr hd)
  linarith

#print axioms angle
#print axioms inverseBudget
#print axioms counting
#print axioms leakage
end A1500
