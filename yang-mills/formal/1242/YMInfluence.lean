import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith

namespace YMInfluence
variable {X : Type} [Fintype X]

/-- For a nonnegative subsolution the column estimate alone suffices,
    so this also covers signed matrices satisfying the column bound. -/
theorem total (A : X → X → ℝ) (u b : X → ℝ) (q : ℝ)
    (hq : q < 1) (hu : ∀ i, 0 ≤ u i)
    (col : ∀ j, ∑ i, A i j ≤ q)
    (sub : ∀ i, u i ≤ b i + ∑ j, A i j * u j) :
    (∑ i, u i) ≤ (∑ i, b i) / (1 - q) := by
  have h := Finset.sum_le_sum (s := Finset.univ) (fun i _ => sub i)
  rw [Finset.sum_add_distrib, Finset.sum_comm] at h
  have ha : (∑ j, ∑ i, A i j * u j) ≤ q * ∑ j, u j := by
    rw [Finset.mul_sum]
    apply Finset.sum_le_sum
    intro j _
    rw [← Finset.sum_mul]
    exact mul_le_mul_of_nonneg_right (col j) (hu j)
  apply (le_div_iff₀ (sub_pos.mpr hq)).mpr
  linarith

/-- Absolute mass estimate with a nonnegative influence matrix. -/
theorem influence (A : X → X → ℝ) (u b : X → ℝ) (q : ℝ)
    (hq : q < 1) (ha : ∀ i j, 0 ≤ A i j)
    (col : ∀ j, ∑ i, A i j ≤ q)
    (sub : ∀ i, |u i| ≤ b i + |∑ j, A i j * u j|) :
    (∑ i, |u i|) ≤ (∑ i, b i) / (1 - q) := by
  apply total A (fun i => |u i|) b q hq (fun i => abs_nonneg _) col
  intro i
  refine (sub i).trans (add_le_add_right ?_ _)
  refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
  apply Finset.sum_le_sum
  intro j _
  rw [abs_mul, abs_of_nonneg (ha i j)]

#print axioms total
#print axioms influence
end YMInfluence
