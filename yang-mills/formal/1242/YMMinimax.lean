import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

namespace YMMinimax
open Finset
variable {V : Type*} [Fintype V] [Nonempty V]

/-- w i j is the charge at i on the interaction with j, allowing nonnegative charges off graph. -/
def cost (w : V → V → ℝ) (i : V) := ∑ j, w i j

theorem regular_load (adj : V → Finset V) (degree : ∀ i, (adj i).card = 18)
    (w : V → V → ℝ) (ρ : ℝ) (pos : ∀ i j, 0 ≤ w i j)
    (cover : ∀ i j, j ∈ adj i → 2*ρ ≤ w i j + w j i) :
    ∃ i, 18*ρ ≤ cost w i := by
  have rows (i : V) : 2*(18*ρ) ≤ ∑ j, (w i j + w j i) := by
    calc
      _ = ∑ _j ∈ adj i, 2*ρ := by rw [sum_const, degree, nsmul_eq_mul]; norm_num; ring
      _ ≤ ∑ j ∈ adj i, (w i j + w j i) := sum_le_sum fun j hj => cover i j hj
      _ ≤ _ := sum_le_sum_of_subset_of_nonneg (subset_univ _)
        (fun j _ _ => add_nonneg (pos i j) (pos j i))
  have total := sum_le_sum (s := (univ : Finset V)) (fun i _ => rows i)
  simp only [sum_add_distrib] at total
  rw [sum_comm (f := fun i j => w j i)] at total
  by_contra h
  have strict : ∑ i, cost w i < ∑ _i : V, 18*ρ := by
    apply sum_lt_sum_of_nonempty univ_nonempty
    intro i _
    exact lt_of_not_ge (fun hi => h ⟨i, hi⟩)
  unfold cost at strict
  simp only [two_mul, sum_add_distrib] at total
  linarith

theorem edge_load (adj : V → Finset V) (sym : ∀ i j, j ∈ adj i → i ∈ adj j)
    (degree : ∀ i, (adj i).card = 18) (w : V → V → ℝ) (ρ : ℝ)
    (pos : ∀ i j, j ∈ adj i → 0 ≤ w i j)
    (cover : ∀ i j, j ∈ adj i → 2*ρ ≤ w i j + w j i) :
    ∃ i, 18*ρ ≤ ∑ j ∈ adj i, w i j := by
  classical
  let u := fun i j => if j ∈ adj i then w i j else 0
  have hu (i j : V) : 0 ≤ u i j := by
    by_cases h : j ∈ adj i
    · simpa [u,h] using pos i j h
    · simp [u,h]
  have hc (i j : V) (h : j ∈ adj i) : 2*ρ ≤ u i j + u j i := by
    simpa [u,h,sym i j h] using cover i j h
  obtain ⟨i,hi⟩ := regular_load adj degree u ρ hu hc
  refine ⟨i, ?_⟩
  simpa [cost,u,← sum_filter] using hi

#print axioms regular_load
#print axioms edge_load
end YMMinimax
