import Gain1332
namespace Audit1356

theorem matched (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (k n : ℕ) :
    a^(k+n)*b^(2*k)+b^(k+n)*a^(2*k) ≤
      a^(2*k+n)*b^k+b^(2*k+n)*a^k := by
  have p : 0 ≤ (a^k-b^k)*(a^n-b^n) := by
    rcases le_total a b with h|h
    · exact mul_nonneg_of_nonpos_of_nonpos (sub_nonpos.mpr (pow_le_pow_left₀ ha h _))
        (sub_nonpos.mpr (pow_le_pow_left₀ ha h _))
    · exact mul_nonneg (sub_nonneg.mpr (pow_le_pow_left₀ hb h _))
        (sub_nonneg.mpr (pow_le_pow_left₀ hb h _))
  have q := mul_nonneg (mul_nonneg (pow_nonneg ha k) (pow_nonneg hb k)) p
  simp only [pow_add, two_mul]
  linarith only [q]

theorem chart (t B : ℝ) (h : t^2*B = 1) :
    t^108 * B^54 = 1 := by
  rw [show 108 = 2*54 by decide, pow_mul, ← mul_pow, h, one_pow]

theorem cost (E C D B c : ℝ) (hE : 0 < E) (hc : 0 < c)
    (hC : 0 ≤ C) (hD : D ≤ C*B^2*E) (h : c ≤ E*B^54) :
    D/E^2 ≤ (C/c)*B^56 := by
  rw [div_mul_eq_mul_div, div_le_div_iff₀ (by positivity) hc]
  calc
    D*c ≤ C*B^2*E*c := mul_le_mul_of_nonneg_right hD hc.le
    _ ≤ C*B^2*E*(E*B^54) := mul_le_mul_of_nonneg_left h (by positivity)
    _ = _ := by ring

#print axioms matched
#print axioms chart
#print axioms cost
end Audit1356
