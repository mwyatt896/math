import Backfill1320
set_option autoImplicit false
open scoped RealInnerProductSpace
namespace Recur1416
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
theorem sweepStep (x y f : E) (hy : ⟪x-y,y⟫ = 0) (p : E)
    (hp : ⟪x-y,p⟫ = 0) :
    (‖x‖^2 - ‖y‖^2) + 2*‖y-f‖^2 ≤ 2*‖x-f‖^2 + 4*‖f-p‖^2 := by
  have h := norm_nonneg (x-y - (2:ℝ) • (f-p))
  have u := sq_nonneg ‖x-y - (2:ℝ) • (f-p)‖
  rw [norm_sub_sq_real, norm_smul, Real.norm_eq_abs, abs_of_pos (by norm_num : (0:ℝ)<2),
    real_inner_smul_right, inner_sub_right, hp, inner_sub_left, norm_sub_sq_real] at u
  rw [inner_sub_left,real_inner_self_eq_norm_sq] at hy
  rw [norm_sub_sq_real y f,norm_sub_sq_real x f]
  linarith
theorem total (s e c : ℕ → ℝ) (n : ℕ)
    (hs : ∀ i, s i - s (i+1) + 2*e (i+1) ≤ 2*e i + 4*c i)
    (h : e 0 = 0) :
    s 0 - s n + 2*e n ≤ 4 * ∑ i ∈ Finset.range n, c i := by
  induction n with
  | zero => simp [h]
  | succ n ih =>
    rw [Finset.sum_range_succ]
    linarith [hs n]
theorem tail (a b c t : ℝ) (h : (1-t)*a ≤ b) (g : b ≤ 4*c)
    (ht : t < 1) : a ≤ 4*c / (1-t) := by
  apply (le_div_iff₀ (by linarith : 0 < 1-t)).mpr
  linarith
theorem rankBound (n t u : ℝ) (ht : 0<t) (h : n*t ≤ u) : n ≤ u/t :=
  (le_div_iff₀ ht).mpr h
#print axioms sweepStep
#print axioms total
#print axioms tail
#print axioms rankBound
end Recur1416
