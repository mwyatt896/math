import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic

namespace D1488

theorem adjacent (b d x y : ℝ) (hb : 0 ≤ b) (hd : 0 ≤ d) :
    2*b*d*x*y ≤ b*d*x^2 + b*(d+1)*y^2 := by
  nlinarith [mul_nonneg (mul_nonneg hb hd) (sq_nonneg (x-y)),
    mul_nonneg hb (sq_nonneg y)]

theorem diagonal (b d : ℝ) (hb : 0 ≤ b) (hd : 1 ≤ d) :
    d*(d+2) + 3*b*d ≤ (3+3*b)*d^2 := by
  nlinarith [mul_nonneg (show 0 ≤ 2+3*b by linarith)
    (show 0 ≤ d^2-d by nlinarith)]

theorem tailSum (n : ℕ) (u v : ℕ → ℝ)
    (h : ∀ i < n, u i ≤ v i) :
    Nat.rec (motive := fun _ => ℝ) 0 (fun i s => s + u i) n ≤
    Nat.rec (motive := fun _ => ℝ) 0 (fun i s => s + v i) n := by
  induction n with
  | zero => exact le_rfl
  | succ n ih =>
    exact add_le_add (ih fun j hj => h j (Nat.lt_succ_of_lt hj)) (h n (Nat.lt_succ_self n))

theorem harmonic (m k a : ℝ) (hm : 0 < m) (ha : 0 ≤ a)
    (h : a^2 ≤ k*m*a) (hk : 0 ≤ k) : a/m ≤ k := by
  apply (div_le_iff₀ hm).mpr
  rcases ha.eq_or_lt with hz|hp
  · rw [← hz]
    exact mul_nonneg hk hm.le
  exact le_of_mul_le_mul_right (by nlinarith : a*a ≤ k*m*a) hp

#print axioms adjacent
#print axioms diagonal
#print axioms tailSum
#print axioms harmonic
end D1488
