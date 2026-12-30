import Gain1332
namespace Audit1380
open scoped RealInnerProductSpace

theorem density (q : ℝ) (lo : 3/4 ≤ q) (hi : q ≤ 4/3) :
    q^2 ≤ 25/12*q-1 := by
  nlinarith [mul_nonneg (sub_nonneg.mpr lo) (sub_nonneg.mpr hi)]

theorem pointVariance (s m : ℝ) (h : m ≤ 25/12*s-1) :
    m-s^2 ≤ s/12 := by
  nlinarith [sq_nonneg (s-1)]

theorem oldBudget (x u : ℝ) (h : 9/16*x^2 ≤ x^2-u^2) :
    u^2 ≤ 7/16*x^2 := by linarith

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
theorem project (f g p q : H) (c : ℝ) (hc : 0 ≤ c)
    (pair : ⟪f,g⟫ = ‖g‖^2) (adj : ⟪p,g⟫ = ⟪f,q⟫)
    (unit : ‖f‖ = 1) (budget : ‖q‖^2 ≤ c*‖g‖^2) :
    ‖g‖ ≤ Real.sqrt c + ‖f-p‖ := by
  have hq : ‖q‖ ≤ Real.sqrt c * ‖g‖ := by
    have t : ‖q‖^2 ≤ (Real.sqrt c * ‖g‖)^2 := by
      rw [mul_pow, Real.sq_sqrt hc]
      exact budget
    nlinarith [show 0 ≤ Real.sqrt c * ‖g‖ by positivity]
  have h := real_inner_le_norm f q
  rw [unit, one_mul] at h
  have k := real_inner_le_norm (f-p) g
  rw [inner_sub_left, pair, adj] at k
  by_cases z : g = 0
  · rw [z, norm_zero]; positivity
  apply le_of_mul_le_mul_right _ (norm_pos_iff.mpr z)
  nlinarith
#print axioms density
#print axioms pointVariance
#print axioms oldBudget
#print axioms project
end Audit1380
