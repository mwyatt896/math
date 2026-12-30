import Gain1332
set_option autoImplicit false
open scoped RealInnerProductSpace
namespace Audit1464
variable {E V : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [NormedAddCommGroup V] [InnerProductSpace ℝ V]
theorem bound (z : E) (T : V →ₗ[ℝ] E) (a : V)
    (normal : ∀ b, ⟪T a,T b⟫ = ⟪z,T b⟫) :
    ⟪z,T a⟫ + ‖z-T a‖^2 = ‖z‖^2 := by
  rw [norm_sub_sq_real, ← normal a, real_inner_self_eq_norm_sq]
  ring

theorem enlarged (z : E) (T : V →ₗ[ℝ] E) (a : V)
    (normal : ∀ b, ⟪T a,T b⟫ = ⟪z,T b⟫)
    (w : E) (hw : 0 < ⟪w,w⟫) (orth : ∀ b, ⟪w,T b⟫ = 0)
    (b : V) (s : ℝ) :
    ⟪T a + (⟪z,w⟫ / ⟪w,w⟫) • w, T b + s • w⟫ = ⟪z,T b + s • w⟫ := by
  have o : ⟪T a,w⟫ = 0 := by rw [real_inner_comm, orth]
  rw [inner_add_left, inner_add_right, real_inner_smul_right, o, normal b,
    real_inner_smul_left, inner_add_right, orth, real_inner_smul_right,
    inner_add_right, real_inner_smul_right]
  field_simp
  <;> ring

theorem update (z y p w : E) :
    ⟪y,p + (⟪z,w⟫ / ⟪w,w⟫) • w⟫ =
    ⟪y,p⟫ + ⟪z,w⟫ * ⟪y,w⟫ / ⟪w,w⟫ := by
  rw [inner_add_right, real_inner_smul_right]
  ring
#print axioms bound
#print axioms enlarged
#print axioms update
end Audit1464
