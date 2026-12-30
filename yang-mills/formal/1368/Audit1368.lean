import Gain1332
namespace Audit1368
open scoped RealInnerProductSpace
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
theorem replica (g g' p : H) (diag : ‖g'‖^2 = ‖g‖^2)
    (tower : ⟪g,p⟫ = ‖p‖^2) (iid : ⟪g,g'⟫ = ‖p‖^2) :
    ‖g-g'‖^2 = 2 * ‖g-p‖^2 := by
  rw [norm_sub_sq_real, norm_sub_sq_real, diag, tower, iid]
  ring

theorem exit (g g' p one : H) (bit : ⟪g,one⟫ = ‖g‖^2)
    (tower : ⟪g,p⟫ = ‖p‖^2) (iid : ⟪g,g'⟫ = ‖p‖^2) (h : 0 < ⟪g,one⟫) :
    ⟪g,one⟫ * (⟪g,one-g'⟫ / ⟪g,one⟫) = ‖g-p‖^2 := by
  rw [mul_div_cancel₀ _ h.ne', inner_sub_right, norm_sub_sq_real, bit, tower, iid]
  ring

theorem residual (g p q : H) (hp : ⟪g,p⟫ = ‖p‖^2)
    (hq : ⟪g,q⟫ = ‖q‖^2) (ht : ⟪p,q⟫ = ‖q‖^2) :
    ‖g-p‖^2 + ‖p-q‖^2 = ‖g-q‖^2 := by
  simp only [norm_sub_sq_real, hp, hq, ht]
  ring

#print axioms replica
#print axioms exit
#print axioms residual
end Audit1368
