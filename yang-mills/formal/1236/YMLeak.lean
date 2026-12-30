import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.Normed.Group.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

namespace YMLeak
variable {E : Type*} [NormedAddCommGroup E]

/-- The ambient type may itself be the physical space. Only compressed
states need to stay in S. The transfer is nonexpansive on the ambient type. -/
theorem cumulative (T P : E → E) (S : Set E)
    (contract : ∀ x y, ‖T x - T y‖ ≤ ‖x-y‖)
    (stable : ∀ y ∈ S, P (T y) ∈ S)
    {x : E} (hx : x ∈ S) (n : ℕ) :
    (P ∘ T)^[n] x ∈ S ∧
    ‖T^[n] x - (P ∘ T)^[n] x‖ ≤
      ∑ i ∈ Finset.range n, ‖T ((P ∘ T)^[i] x) - P (T ((P ∘ T)^[i] x))‖ := by
  induction n with
  | zero => simp [hx]
  | succ n ih =>
    rw [Function.iterate_succ_apply' T, Function.iterate_succ_apply' (P ∘ T), Finset.sum_range_succ]
    refine ⟨stable _ ih.1, ?_⟩
    exact (norm_sub_le_norm_sub_add_norm_sub _ (T ((P ∘ T)^[n] x)) _).trans
      (add_le_add (le_trans (contract _ _) ih.2) le_rfl)

theorem compressed_error (T P : E → E) (S : Set E) {ε : ℝ} (he : 0 ≤ ε)
    (contract : ∀ x y, ‖T x - T y‖ ≤ ‖x-y‖)
    (stable : ∀ y ∈ S, P (T y) ∈ S)
    (shrink : ∀ y ∈ S, ‖P (T y)‖ ≤ ‖y‖)
    (leak : ∀ y ∈ S, ‖T y - P (T y)‖ ≤ ε * ‖y‖)
    {x : E} (hx : x ∈ S) (n : ℕ) :
    ‖T^[n] x - (P ∘ T)^[n] x‖ ≤ n * (ε * ‖x‖) := by
  have aux (i : ℕ) : ‖(P ∘ T)^[i] x‖ ≤ ‖x‖ := by
    induction i with
    | zero => simp
    | succ i ih =>
      rw [Function.iterate_succ_apply']
      exact (shrink _ (cumulative T P S contract stable hx i).1).trans ih
  apply (cumulative T P S contract stable hx n).2.trans
  calc
    _ ≤ ∑ _i ∈ Finset.range n, ε * ‖x‖ := by
      apply Finset.sum_le_sum
      intro i _
      exact (leak _ (cumulative T P S contract stable hx i).1).trans
        (mul_le_mul_of_nonneg_left (aux i) he)
    _ = _ := by simp
#print axioms cumulative
#print axioms compressed_error
end YMLeak
