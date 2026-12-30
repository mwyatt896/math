import Gain1332
set_option autoImplicit false
open scoped RealInnerProductSpace
namespace Audit1452
variable {E V : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [NormedAddCommGroup V] [InnerProductSpace ℝ V]

theorem scoreSquare (z s : E) : ⟪z,s⟫^2 ≤ ‖z‖^2 * ‖s‖^2 := by
  have h := abs_real_inner_le_norm z s
  rw [← mul_pow]
  nlinarith [sq_abs ⟪z,s⟫, abs_nonneg ⟪z,s⟫]

theorem fisher (S : V →ₗ[ℝ] E) (z : E) (g v : V)
    (gradient : ∀ w, ⟪g,w⟫ = ⟪z,S w⟫)
    (inverse : ∀ w, ⟪g,w⟫ = ⟪S v,S w⟫) :
    ⟪g,v⟫ + ‖z-S v‖^2 = ‖z‖^2 := by
  rw [norm_sub_sq_real, ← gradient v, inverse v, real_inner_self_eq_norm_sq]
  ring

theorem oneSided (S : V →ₗ[ℝ] E) (z : E) (g v : V)
    (gradient : ∀ w, ⟪g,w⟫ = ⟪z,S w⟫)
    (inverse : ∀ w, ⟪g,w⟫ = 2 * ⟪S v,S w⟫) :
    2 * ⟪g,v⟫ + ‖z-(2:ℝ) • S v‖^2 = ‖z‖^2 := by
  have h := norm_sub_sq_real z ((2:ℝ) • S v)
  rw [real_inner_smul_right, ← gradient v, inverse v,
      real_inner_self_eq_norm_sq, norm_smul, Real.norm_eq_abs, abs_of_pos (by norm_num : (0:ℝ)<2)] at h
  rw [h, inverse v, real_inner_self_eq_norm_sq]
  ring
#print axioms scoreSquare
#print axioms fisher
#print axioms oneSided
end Audit1452
