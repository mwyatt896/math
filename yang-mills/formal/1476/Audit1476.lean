import Gain1332
set_option autoImplicit false
open scoped RealInnerProductSpace
namespace Audit1476
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

theorem defect (I : E →ₗ[ℝ] E)
    (sym : ∀ z w, ⟪z,I w⟫ = ⟪I z,w⟫) (u x : E) :
    ⟪u,I u⟫ - (2 * ⟪x,I u⟫ - ⟪x,I x⟫) = ⟪u-x,I (u-x)⟫ := by
  rw [map_sub, inner_sub_left, inner_sub_right, inner_sub_right, sym u x,
    real_inner_comm x (I u)]
  ring

theorem gain (I : E →ₗ[ℝ] E)
    (sym : ∀ z w, ⟪z,I w⟫ = ⟪I z,w⟫)
    (u x : E) (η : ℝ) (err : ⟪u-x,I (u-x)⟫ ≤ η * ⟪u,I u⟫) :
    (1-η)*⟪u,I u⟫ ≤ 2*⟪x,I u⟫ - ⟪x,I x⟫ := by
  linarith only [defect I sym u x, err]

theorem blind (I : E →ₗ[ℝ] E) (u x : E) (r : ℝ)
    (little : ⟪x,I u⟫ ≤ r * ‖x‖)
    (m : ℝ) (hm : 0 < m) (ell : m * ‖x‖^2 ≤ ⟪x,I x⟫) :
    2 * ⟪x,I u⟫ - ⟪x,I x⟫ ≤ r^2 / m := by
  apply (le_div_iff₀ hm).mpr
  nlinarith only [mul_le_mul_of_nonneg_left little hm.le,
     mul_le_mul_of_nonneg_left ell hm.le, sq_nonneg (r - m * ‖x‖)]
#print axioms defect
#print axioms gain
#print axioms blind
end Audit1476
