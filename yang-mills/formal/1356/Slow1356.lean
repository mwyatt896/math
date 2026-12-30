import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace Slow1356

theorem scale (x : ℝ) (hx : 0 ≤ x) (hu : x ≤ 1) (n : ℕ) :
    n * (1-x) * x^n ≤ 1-x^n ∧ 1-x^n ≤ n * (1-x) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.cast_succ, pow_succ]
    have ht : x^n ≤ 1 := pow_le_one₀ hx hu
    have hm : x^n*x ≤ x^n := by nlinarith [pow_nonneg hx n]
    have hc : 0 ≤ ((n : ℝ)+1)*(1-x) := mul_nonneg (by linarith [Nat.cast_nonneg (α := ℝ) n]) (by linarith)
    constructor
    · linarith [ih.1, mul_le_mul_of_nonneg_left hm hc]
    · nlinarith [ih.2, mul_nonneg (sub_nonneg.mpr ht) (sub_nonneg.mpr hu)]

theorem slow (x ε : ℝ) (hx : 0 ≤ x) (hu : x ≤ 1) (n : ℕ)
    (survives : 1-ε ≤ x^n) :
    n * (1-x) * (1-ε) ≤ ε := by
  have hc : 0 ≤ (n : ℝ)*(1-x) := mul_nonneg (Nat.cast_nonneg n) (by linarith)
  linarith [(scale x hx hu n).1, mul_le_mul_of_nonneg_left survives hc]

theorem obstruction (x c : ℝ) (hx : 0 ≤ x) (hu : x ≤ 1) (n : ℕ)
    (cost : c ≤ n * (1-x)) :
    (1+c)*x^n ≤ 1 := by
  linarith [(scale x hx hu n).1, mul_le_mul_of_nonneg_right cost (pow_nonneg hx n)]

#print axioms scale
#print axioms slow
#print axioms obstruction
end Slow1356
