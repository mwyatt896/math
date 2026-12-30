import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.Linarith

namespace YMPenalty
open scoped RealInnerProductSpace
variable {D E F : Type*} [AddCommGroup D] [Module ℝ D]
    [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [NormedAddCommGroup F] [InnerProductSpace ℝ F]
    (A : D →ₗ[ℝ] E) (M : E →ₗ[ℝ] E) (C : E →ₗ[ℝ] F) (W : F →ₗ[ℝ] F)
    (g : ℝ)

/-- Quadratic form of M + C* W C, restricted to attainable vectors. -/
theorem onRange
    (cert : ∀ x, g * ‖x‖^2 ≤ ⟪M x,x⟫ + ⟪W (C x),C x⟫)
    (constraint : ∀ f, C (A f) = 0) {x : E} (hx : x ∈ LinearMap.range A) :
    g * ‖x‖^2 ≤ ⟪M x,x⟫ := by
  obtain ⟨f,rfl⟩ := hx
  simpa [constraint f] using cert (A f)

/-- A relative constraint error ε costs at most b ε² in coercivity. -/
theorem approximate (b ε : ℝ)
    (cert : ∀ x, g * ‖x‖^2 ≤ ⟪M x,x⟫ + ⟪W (C x),C x⟫)
    (hb : 0 ≤ b) (bound : ∀ y, ⟪W y,y⟫ ≤ b * ‖y‖^2)
    (defect : ∀ f, ‖C (A f)‖ ≤ ε * ‖A f‖)
    {x : E} (hx : x ∈ LinearMap.range A) :
    (g - b * ε^2) * ‖x‖^2 ≤ ⟪M x,x⟫ := by
  obtain ⟨f,rfl⟩ := hx
  have h := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (norm_nonneg _) (defect f) 2) hb
  linarith [cert (A f), bound (C (A f))]

#print axioms onRange
#print axioms approximate
end YMPenalty
