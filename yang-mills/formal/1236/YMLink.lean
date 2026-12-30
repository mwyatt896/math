import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Linarith

namespace YMLink
theorem change_bound {E P G : Type*} [DecidableEq E] [Fintype P]
    (F : P → Finset E) (T : P → (E → G) → ℝ)
    (locality : ∀ p U V, (∀ e ∈ F p, U e = V e) → T p U = T p V)
    (bound : ∀ p U, |T p U| ≤ 1) (i j : E) (U V : E → G) (x : G)
    (agree : ∀ e, e ≠ j → U e = V e) :
    |(∑ p ∈ Finset.univ.filter (fun p => i ∈ F p), T p (Function.update U i x)) -
     (∑ p ∈ Finset.univ.filter (fun p => i ∈ F p), T p (Function.update V i x))| ≤
    2 * ((Finset.univ.filter (fun p => i ∈ F p ∧ j ∈ F p)).card : ℝ) := by
  let A := Finset.univ.filter (fun p => i ∈ F p)
  let B := Finset.univ.filter (fun p => i ∈ F p ∧ j ∈ F p)
  let D := fun p => T p (Function.update U i x) - T p (Function.update V i x)
  have sub : B ⊆ A := by
    intro p hp
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, (Finset.mem_filter.mp hp).2.1⟩
  have cancel : ∑ p ∈ B, D p = ∑ p ∈ A, D p := by
    apply Finset.sum_subset sub
    intro p hp hp'
    have hj : j ∉ F p := fun hj => hp' (Finset.mem_filter.mpr
      ⟨Finset.mem_univ _, (Finset.mem_filter.mp hp).2, hj⟩)
    apply sub_eq_zero.mpr
    apply locality
    intro e he
    by_cases h : e = i
    · subst e; simp
    rw [Function.update_of_ne h, Function.update_of_ne h]
    exact agree e (fun eq => hj (eq ▸ he))
  rw [← Finset.sum_sub_distrib]
  change |∑ p ∈ A, D p| ≤ 2 * (B.card : ℝ)
  rw [← cancel]
  calc
    _ ≤ ∑ p ∈ B, |D p| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ _p ∈ B, (2 : ℝ) := by
      apply Finset.sum_le_sum
      intro p _
      exact (abs_sub _ _).trans ((add_le_add (bound p _) (bound p _)).trans (by linarith))
    _ = _ := by simp [mul_comm]
#print axioms change_bound
end YMLink
