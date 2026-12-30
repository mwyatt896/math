import Backfill1320
set_option autoImplicit false
open scoped RealInnerProductSpace
namespace Physical1416
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

theorem step (P : E →ₗ[ℝ] E) (x y : E)
    (adj : ∀ a b, ⟪P a,b⟫ = ⟪a,P b⟫) (idem : ∀ a, P (P a) = P a) :
    2*(⟪x,y⟫-⟪P x,y⟫) ≤ ‖x‖^2 - ‖P x‖^2 + ‖y-P y‖^2 := by
  have z : ⟪x-P x,y-P y⟫ = ⟪x,y⟫-⟪P x,y⟫ := by
    rw [inner_sub_right, inner_sub_left, inner_sub_left,adj x (P y),idem,sub_self,sub_zero]
  have p : ‖x-P x‖^2 = ‖x‖^2 - ‖P x‖^2 := by
    have hp := adj x (P x)
    rw [idem,real_inner_self_eq_norm_sq] at hp
    rw [norm_sub_sq_real, ← hp]
    ring
  have h := sq_nonneg ‖(x-P x)-(y-P y)‖
  rw [norm_sub_sq_real,z,p] at h
  linarith

theorem schedule (P : ℕ → E →ₗ[ℝ] E) (x : ℕ → E) (y : E) (n : ℕ)
    (adj : ∀ i a b, ⟪P i a,b⟫ = ⟪a,P i b⟫) (idem : ∀ i a, P i (P i a) = P i a)
    (hx : ∀ i, x (i+1) = P i (x i)) :
    2*(⟪x 0,y⟫-⟪x n,y⟫) ≤ ‖x 0‖^2 - ‖x n‖^2 + ∑ i ∈ Finset.range n, ‖y-P i y‖^2 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ, hx]
    linarith [step (P n) (x n) y (adj n) (idem n)]
#print axioms step
#print axioms schedule
end Physical1416
