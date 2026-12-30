import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace Physical1428
theorem factor (x : ℝ) (hx : 1 ≤ x) : (x+1)^2 ≤ 4*x^2 := by
  nlinarith
theorem window (a x H L : ℝ) (ha : 0 ≤ a) (hH : 0 ≤ H)
    (lo : (x-1)*H ≤ 2*L) (hi : 2*L ≤ 2+x*H) (hx : 2 ≤ x) :
    a*x*H ≤ 4*(a*L) ∧ 2*(a*L) ≤ 2*a+a*x*H := by
  have p := mul_le_mul_of_nonneg_right hx hH
  have q : x*H ≤ 4*L := by nlinarith
  constructor
  · nlinarith only [mul_le_mul_of_nonneg_left q ha]
  · nlinarith only [mul_le_mul_of_nonneg_left hi ha]
theorem transfer (u w δ r : ℝ) (hr : 0 < r)
    (hu : 0 ≤ u) (hw : 0 ≤ w) (hd : 0 ≤ δ)
    (h : r*u ≤ w+δ) : r^2*u^2 ≤ 2*w^2 + 2*δ^2 := by
  have p := mul_nonneg hr.le hu
  nlinarith [sq_nonneg (w-δ)]
#print axioms factor
#print axioms window
#print axioms transfer
end Physical1428
