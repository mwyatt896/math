import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace B1536

theorem pivot (b t x z q : ℝ) (hb : 0 ≤ b) (ht : b < t)
    (hx : 0 ≤ x) (h : z^2 ≤ b*x*q) (hq : 0 ≤ q) :
    2*z - (t-b)*q ≤ b*x/(t-b) := by
  have hp : 0 < t-b := by linarith
  apply (le_div_iff₀ hp).mpr
  by_cases h0 : q = 0
  · subst q
    have hz : z = 0 := by nlinarith
    rw [hz]
    nlinarith [mul_nonneg hb hx]
  have hpos : 0 < q := lt_of_le_of_ne hq (Ne.symm h0)
  apply le_of_mul_le_mul_right _ hpos
  nlinarith [sq_nonneg (z-(t-b)*q)]

theorem threshold (b t l : ℝ) (ht : b < t) (ht0 : 0 ≤ t) (hl : l ≤ t-b) :
    l + b*l/(t-b) ≤ t := by
  have hpos : 0 < t-b := by linarith
  have h : b*l/(t-b) ≤ t-l := by
    apply (div_le_iff₀ hpos).mpr
    nlinarith [mul_le_mul_of_nonneg_left hl ht0]
  linarith

theorem tail (b t lambda0 s : ℝ) (ht : 0 < t) (h : b*t ≤ lambda0*s) :
    b ≤ lambda0*s/t := (le_div_iff₀ ht).mpr h

#print axioms pivot
#print axioms threshold
#print axioms tail
end B1536
