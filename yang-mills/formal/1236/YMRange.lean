import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Tactic.Linarith

namespace YMRange
open scoped RealInnerProductSpace
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- Positivity on the test vector x - g f is the quadratic-form
Cauchy inequality at the prescribed scale g. -/
theorem form_bound (L : E →ₗ[ℝ] E) (symm : L.IsSymmetric)
    (pos : ∀ f, 0 ≤ ⟪L f,f⟫) (x f : E) (g : ℝ) :
    2*g*⟪L f,x⟫ ≤ ⟪L x,x⟫ + g^2*⟪L f,f⟫ := by
  have p := pos (x - g • f)
  rw [map_sub, map_smul, inner_sub_left, inner_sub_right, inner_sub_right,
      real_inner_smul_left, real_inner_smul_left, real_inner_smul_right,
      real_inner_smul_right, symm x f, real_inner_comm (L f) x] at p
  linarith

theorem range_gap (L : E →ₗ[ℝ] E) {g : ℝ} (hg : 0 < g)
    (symm : L.IsSymmetric) (pos : ∀ f, 0 ≤ ⟪L f,f⟫)
    (bound : ∀ f, g*⟪L f,f⟫ ≤ ‖L f‖^2)
    {x : E} (hx : x ∈ LinearMap.range L) :
    g*‖x‖^2 ≤ ⟪L x,x⟫ := by
  obtain ⟨f, rfl⟩ := hx
  have h := form_bound L symm pos (L f) f g
  rw [real_inner_self_eq_norm_sq] at h
  have p := mul_le_mul_of_nonneg_left (bound f) hg.le
  linarith

#print axioms form_bound
#print axioms range_gap
end YMRange
