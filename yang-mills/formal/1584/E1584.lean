import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Real.Basic

namespace E1584

theorem contrast (x : ℝ) :
    2*(1-3*x/2+x^2-x^3/2)-(1-x^2)=(1-x)^3 := by ring

theorem weight (x : ℝ) (hx : 0 ≤ x) (hu : x ≤ 1) :
    7/8 ≤ 1-x/2+x^2/2 ∧ 1-x/2+x^2/2 ≤ 1 := by
  constructor
  · nlinarith [sq_nonneg (2*x-1)]
  · nlinarith

theorem edge (w δ z m e t : ℝ) (hw : 7/8 ≤ w) (hd : 0 ≤ δ)
    (hm : 1/2 ≤ m) (hz : 0 < z)
    (h : δ*w*m*z ≤ m*z^3+e)
    (ht : 0 ≤ t) (he : e ≤ t*z) :
    7*δ/8-2*t ≤ z^2 := by
  apply le_of_mul_le_mul_right _ (mul_pos (show 0 < m by linarith) hz)
  have h₁ := mul_le_mul_of_nonneg_right hw (show 0 ≤ δ*m*z by
    exact mul_nonneg (mul_nonneg hd (by linarith)) hz.le)
  have h₂ := mul_le_mul_of_nonneg_right hm (mul_nonneg ht hz.le)
  linarith

theorem stride (x : ℝ) (hx : 0 ≤ x) (k : ℕ) :
    1-x^k ≤ (k : ℝ)*(1-x) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ, Nat.cast_succ]
    nlinarith [mul_le_mul_of_nonneg_left ih hx,
      mul_nonneg (Nat.cast_nonneg (α := ℝ) k) (sq_nonneg (1-x))]

#print axioms contrast
#print axioms weight
#print axioms edge
#print axioms stride

end E1584
