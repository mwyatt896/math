import Mathlib.Analysis.SpecificLimits.Normed

open Finset
namespace YMTail
variable {C q : ℝ} {f : ℕ → ℝ}

/-- Uniform in the number of shells retained after radius R. -/
theorem shell_range (R n : ℕ) (hC : 0 ≤ C) (hq : 0 ≤ q) (small : q < 1)
    (env : ∀ i, R ≤ i → |f i| ≤ C * q^i) :
    ∑ j ∈ range n, |f (R+j)| ≤ C * q^R / (1-q) := by
  calc
    _ ≤ ∑ j ∈ range n, C * q^R * q^j := by
      apply sum_le_sum
      intro j _
      rw [mul_assoc, ← pow_add]
      exact env _ (Nat.le_add_right R j)
    _ = C * q^R * ∑ j ∈ range n, q^j := by rw [mul_sum]
    _ ≤ C * q^R * (1-q)⁻¹ := by
      apply mul_le_mul_of_nonneg_left _ (mul_nonneg hC (pow_nonneg hq R))
      exact (summable_geometric_of_lt_one hq small).sum_le_tsum (range n)
        (fun i _ => pow_nonneg hq i) |>.trans_eq (tsum_geometric_of_lt_one hq small)
    _ = _ := (div_eq_mul_inv _ _).symm

theorem shell_interval (R N : ℕ) (hC : 0 ≤ C) (hq : 0 ≤ q) (small : q < 1)
    (env : ∀ i, R ≤ i → |f i| ≤ C * q^i) :
    |∑ i ∈ Ico R N, f i| ≤ C * q^R / (1-q) := by
  apply (abs_sum_le_sum_abs _ _).trans
  rw [sum_Ico_eq_sum_range]
  exact shell_range R (N-R) hC hq small env

#print axioms shell_range
#print axioms shell_interval
end YMTail
