import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace D1572

theorem energy (exact approx x tail r : ℝ)
    (h : approx - exact ≤ r^2 * tail) (hx : tail ≤ x) :
    approx ≤ exact + r^2 * x := by
  linarith [mul_le_mul_of_nonneg_left hx (sq_nonneg r)]

theorem metric (x y y' r : ℝ) (hx : 0 ≤ x) (hr : 0 ≤ r) (hr' : r ≤ 1)
    (lo : (1-r)^2 * y ≤ y') (hi : y' ≤ (1+r)^2 * y) :
    (1-r)^2 * (x+y) ≤ x+y' ∧ x+y' ≤ (1+r)^2 * (x+y) := by
  have a : (1-r)^2 ≤ 1 := by nlinarith
  have b : 1 ≤ (1+r)^2 := by nlinarith
  constructor
  · linarith [mul_le_mul_of_nonneg_right a hx]
  · linarith [mul_le_mul_of_nonneg_right b hx]

theorem criterion (g s d v : ℝ) (hd : 0 < d) (hv : 0 < v)
    (h : s * (d-g) ≤ d*g) (lower : v ≤ s) :
    v*d/(v+d) ≤ g := by
  apply (div_le_iff₀ (add_pos hv hd)).mpr
  by_cases hgd : g ≤ d
  · linarith [mul_le_mul_of_nonneg_right lower (sub_nonneg.mpr hgd)]
  · nlinarith [mul_nonneg (show 0 ≤ g-d by linarith) hv.le,
      mul_pos hd (show 0 < g by linarith)]

#print axioms energy
#print axioms metric
#print axioms criterion
end D1572
