import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace Greedy1464
theorem schurGain (v g c : ℝ) :
    g*(2*c*v - g*c^2) ≤ v^2 := by
  nlinarith [sq_nonneg (g*c-v)]
theorem oldLoss (t u a : ℝ) (ht : 0 ≤ t) (ha : 0 ≤ a)
    (hs : u^2 ≤ a^2*t^2) : u ≤ a*t := by
  by_contra! hn
  nlinarith [mul_nonneg ha ht]
theorem whiten (k e b d p : ℝ) (hk : 0 < k) (hd : 0 ≤ d)
    (he : e ≤ b*k) (hb : d*(k-e) ≤ p*k) : d*(1-b) ≤ p := by
  apply le_of_mul_le_mul_right _ hk
  nlinarith only [hb, mul_le_mul_of_nonneg_left he hd]
theorem budget (n : ℕ) (w : ℕ → ℝ) (d r : ℝ)
    (h : ∀ i < n, w i + d ≤ w (i+1)) (hc : w n ≤ r) :
    w 0 + (n:ℝ)*d ≤ r := by
  suffices hv : w 0 + (n:ℝ)*d ≤ w n from hv.trans hc
  clear hc
  induction n with
  | zero => simp
  | succ i ih =>
    have hp := ih (fun j hj => h j (Nat.lt_succ_of_lt hj))
    have hs := h i (Nat.lt_succ_self i)
    rw [Nat.cast_succ]
    linarith
#print axioms schurGain
#print axioms oldLoss
#print axioms whiten
#print axioms budget
end Greedy1464
