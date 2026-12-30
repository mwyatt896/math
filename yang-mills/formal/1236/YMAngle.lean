import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.Linarith

namespace YMAngle
open scoped RealInnerProductSpace
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℝ H]

/-- Split two vectors at a common orthogonal component c.
    Only the lower side of the residual angle estimate is required. -/
theorem pair (x y c : H) (ρ : ℝ) (hr : 0 ≤ ρ)
    (hx : ⟪c, x - c⟫ = 0) (hy : ⟪c, y - c⟫ = 0)
    (angle : -(ρ * ‖x-c‖ * ‖y-c‖) ≤ ⟪x-c, y-c⟫) :
    -ρ / 2 * (‖x‖ ^ 2 + ‖y‖ ^ 2) ≤ ⟪x,y⟫ := by
  have split (z : H) (hz : ⟪c, z-c⟫ = 0) :
      ‖z‖ ^ 2 = ‖z-c‖ ^ 2 + ‖c‖ ^ 2 := by
    rw [inner_sub_right] at hz
    rw [norm_sub_sq_real, real_inner_comm c z, sub_eq_zero.mp hz, real_inner_self_eq_norm_sq]
    ring
  have ex : ⟪x-c, y-c⟫ = ⟪x,y⟫ - ‖c‖ ^ 2 := by
    rw [inner_sub_right] at hx
    rw [inner_sub_left, hy, inner_sub_right, real_inner_comm c x, sub_eq_zero.mp hx,
      real_inner_self_eq_norm_sq, sub_zero]
  rw [ex] at angle
  rw [split x hx, split y hy]
  have h := mul_nonneg hr (sq_nonneg (‖x-c‖ - ‖y-c‖))
  have hc := mul_nonneg hr (sq_nonneg ‖c‖)
  linarith [sq_nonneg ‖c‖]

#print axioms pair
end YMAngle
