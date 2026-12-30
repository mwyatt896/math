import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic

namespace F1500

def total (f : ℕ → ℝ) : ℕ → ℝ
| 0 => 0
| n+1 => total f n + f n

theorem tangent (a m t : ℝ) (ha : 0 ≤ a) (hm : 0 < m) :
    2*t*a - m*a ≤ t^2*(if m ≤ 2*t then a/m else 0) := by
  split
  · apply le_of_mul_le_mul_right _ hm
    rw [mul_assoc (t^2), div_mul_cancel₀ a hm.ne']
    nlinarith only [mul_nonneg ha (sq_nonneg (t-m))]
  · rename_i h
    rw [mul_zero]
    exact sub_nonpos.mpr (mul_le_mul_of_nonneg_right (le_of_not_ge h) ha)

theorem truncated (a m : ℕ → ℝ) (t : ℝ) (n : ℕ)
    (ha : ∀ i, 0 ≤ a i) (hm : ∀ i, 0 < m i) :
    2*t*total a n - total (fun i => m i * a i) n ≤
      t^2 * total (fun i => if m i ≤ 2*t then a i/m i else 0) n := by
  induction n with
  | zero => simp [total]
  | succ n ih =>
    simp only [total]
    linarith only [ih, tangent (a n) (m n) t (ha n) (hm n)]

theorem gain (a m : ℕ → ℝ) (t : ℝ) (n : ℕ)
    (ha : ∀ i, 0 ≤ a i) (hm : ∀ i, 0 < m i) (ht : 0 < t)
    (hmean : total (fun i => m i * a i) n ≤ t * total a n) :
    total a n / t ≤ total (fun i => if m i ≤ 2*t then a i/m i else 0) n := by
  apply (div_le_iff₀ ht).mpr
  apply le_of_mul_le_mul_left _ ht
  linarith only [truncated a m t n ha hm, hmean]

#print axioms tangent
#print axioms truncated
#print axioms gain
end F1500
