import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Data.Real.Basic

namespace YMSeed.Renew

/-- The first child loses one coordinate, the second spends one layer
and can introduce at most 24 new coordinates. -/
structure Rules (R : ℕ → ℕ → ℝ → ℝ → Prop) : Prop where
  base : ∀ k M z, R 0 k M z → |z| ≤ 2*M
  zero : ∀ d M z, R d 0 M z → z = 0
  nonneg : ∀ d k M z, R d k M z → 0 ≤ M
  step : ∀ d k M z, R (d+1) (k+1) M z →
    ∃ a b, z = a + b ∧ R (d+1) k M a ∧ R d (k+25) (M/1000) b

theorem mix {R : ℕ → ℕ → ℝ → ℝ → Prop} (rules : Rules R)
    (d k : ℕ) (M z : ℝ) (h : R d k M z) :
    |z| ≤ 2*M*(17/16:ℝ)^k*(1/8:ℝ)^d := by
  have hm := rules.nonneg _ _ _ _ h
  induction d generalizing k M z with
  | zero =>
    rw [pow_zero,mul_one]
    exact (rules.base _ _ _ h).trans
      (le_mul_of_one_le_right (by positivity) (one_le_pow₀ (by norm_num)))
  | succ d ih =>
    induction k generalizing M z with
    | zero =>
      rw [rules.zero _ _ _ h,abs_zero]
      positivity
    | succ k hk =>
      obtain ⟨a,b,eq,ha,hb⟩ := rules.step d k M z h
      rw [eq]
      refine (abs_add_le a b).trans ((add_le_add (hk M a ha hm)
        (ih _ _ _ hb (by positivity))).trans ?_)
      rw [pow_succ (1/8:ℝ),pow_succ (17/16:ℝ) k,pow_add (17/16:ℝ) k 25]
      have ht : 0 ≤ M * (17/16:ℝ)^k * (1/8:ℝ)^d := by positivity
      norm_num
      linarith only [ht]

theorem four {R : ℕ → ℕ → ℝ → ℝ → Prop} (rules : Rules R)
    (d : ℕ) (z : ℝ) (h : R d 4 1 z) : |z| ≤ 3 * (1/8:ℝ)^d := by
  exact (mix rules _ _ _ _ h).trans
    (mul_le_mul_of_nonneg_right (by norm_num) (by positivity))

#print axioms mix
#print axioms four
end YMSeed.Renew
