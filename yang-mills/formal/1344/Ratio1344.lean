import Cov1332
set_option autoImplicit false
namespace Ratio1344
theorem momentFloor (m : ℕ → ℝ) (a : ℝ) (ha : 0 ≤ a)
    (h0 : 0 < m 0) (start : a * m 0 ≤ m 1)
    (pos : ∀ n, 0 < m n)
    (conv : ∀ n, m (n+1)^2 ≤ m n * m (n+2)) (k : ℕ) :
    a^k ≤ m k / m 0 := by
  have step (n : ℕ) : a * m n ≤ m (n+1) := by
    induction n with
    | zero => exact start
    | succ n ih =>
      apply le_of_mul_le_mul_left _ (pos n)
      calc
        m n * (a * m (n+1)) = (a * m n) * m (n+1) := by ring
        _ ≤ m (n+1) * m (n+1) := mul_le_mul_of_nonneg_right ih (pos _).le
        _ ≤ m n * m (n+2) := by simpa [pow_two] using conv n
  apply (le_div_iff₀ h0).mpr
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ', mul_assoc]
    exact (mul_le_mul_of_nonneg_left ih ha).trans (step k)
theorem noUniformFloor (c : ℝ) (hc : 0 < c) :
    ∃ t : ℝ, 0 < t ∧ t < 1 ∧ t*(1-t^2)/(1-t^2) < c := by
  let t := min c 1 / 2
  have p : 0 < min c 1 := lt_min hc zero_lt_one
  have u : t < 1 := by unfold t; linarith [min_le_right c (1:ℝ)]
  have v : t < c := by unfold t; linarith [min_le_left c (1:ℝ)]
  have w : 0 < t := half_pos p
  have z : 0 < 1-t^2 := by nlinarith
  exact ⟨t,w,u,by rw [mul_div_cancel_right₀ _ z.ne']; exact v⟩
#print axioms momentFloor
#print axioms noUniformFloor
end Ratio1344
