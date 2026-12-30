import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic

namespace D1524

theorem centered_transfer (s d e m k : ℝ) (hm : 0 < m) (hm' : m ≤ 1)
    (hd : 0 ≤ d) (he : e ≤ k*d) (h : s*m ≤ d*m^2 + e*m) :
    s ≤ (1+k)*d := by
  have ha : s ≤ d*m + e := by
    apply le_of_mul_le_mul_right _ hm
    nlinarith
  nlinarith [mul_le_mul_of_nonneg_left hm' hd]

theorem multiscale (u v b : ℝ) (hd : 0 < b) (h : b*u ≤ v) :
    u ≤ v/b := (le_div_iff₀ hd).mpr (by linarith)

theorem growth (n : ℕ) (s b : ℕ → ℝ)
    (h : ∀ i < n, 0 ≤ b i) (g : ∀ i < n, b i*s i ≤ s (i+1)) :
    Nat.rec (motive := fun _ => ℝ) (s 0) (fun i r => b i*r) n ≤ s n := by
  induction n with
  | zero => exact le_rfl
  | succ n ih =>
    exact (mul_le_mul_of_nonneg_left (ih (fun i hi => h i (Nat.lt_succ_of_lt hi))
      (fun i hi => g i (Nat.lt_succ_of_lt hi))) (h n (Nat.lt_succ_self n))).trans
      (g n (Nat.lt_succ_self n))

#print axioms centered_transfer
#print axioms multiscale
#print axioms growth
end D1524
