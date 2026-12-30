import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace E1524

theorem combine (l l₁ p p₁ d e q : ℝ)
    (hl : 0 < l) (he : 0 < 1-e)
    (hT : l₁ ≤ q+d*l) (hP : (1-e)*q ≤ p₁) (hp : p ≤ l)
    (hp₁ : 0 ≤ p₁) (hp0 : 0 < p) :
    1 - d - p₁/p/(1-e) ≤ 1 - l₁/l := by
  have hle : p₁/l ≤ p₁/p := div_le_div_of_nonneg_left hp₁ hp0 hp
  have hq : (1-e)*(q/l) ≤ p₁/l := by
    rw [← mul_div_assoc]
    exact div_le_div_of_nonneg_right hP hl.le
  have hq' : q/l ≤ p₁/p/(1-e) := (le_div_iff₀ he).mpr (by
    rw [mul_comm]
    exact hq.trans hle)
  have h : l₁/l ≤ q/l+d := by
    apply (div_le_iff₀ hl).mpr
    rw [add_mul, div_mul_cancel₀ q hl.ne']
    exact hT
  linarith

theorem certificate (p p₁ s t : ℝ) (hp : 0 < p) (hs : 0 < s)
    (h : p₁ ≤ t) (h' : s ≤ p) (ht : 0 ≤ t) : p₁/p ≤ t/s := by
  exact (div_le_div_of_nonneg_right h hp.le).trans (div_le_div_of_nonneg_left ht hs h')

theorem physical (d e a c r : ℝ) (he : 0 < 1-e)
    (hr : r ≤ (1-e)*(1-d-c*a)) : c*a ≤ 1-d-r/(1-e) := by
  have h : r/(1-e) ≤ 1-d-c*a := (div_le_iff₀ he).mpr (by rw [mul_comm]; exact hr)
  linarith
#print axioms combine
#print axioms certificate
#print axioms physical
end E1524
