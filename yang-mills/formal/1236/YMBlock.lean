import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.Ring

namespace YMBlock
open scoped RealInnerProductSpace
variable {H I : Type} [NormedAddCommGroup H] [InnerProductSpace ℝ H]

/-- A conditional expectation acts as a self-adjoint idempotent on real L². -/
theorem residual (P : H → H) (symm : ∀ x y, ⟪P x, y⟫ = ⟪x, P y⟫)
    (idem : ∀ x, P (P x) = P x) (f : H) :
    ⟪f, f - P f⟫ = ‖f - P f‖ ^ 2 := by
  rw [← real_inner_self_eq_norm_sq, inner_sub_left, inner_sub_right (P f),
    symm f (P f), idem, symm f f, sub_self, sub_zero]

/-- Uniform random block update on a nonempty finite family. -/
theorem dirichlet [Fintype I] [Nonempty I] (P : I → H → H)
    (symm : ∀ i x y, ⟪P i x, y⟫ = ⟪x, P i y⟫)
    (idem : ∀ i x, P i (P i x) = P i x) (f : H) :
    ⟪f, f - (Fintype.card I : ℝ)⁻¹ • (∑ i, P i f)⟫ =
      (∑ i, ‖f - P i f‖ ^ 2) / (Fintype.card I : ℝ) := by
  have hn : (Fintype.card I : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  simp_rw [← fun i => residual (P i) (symm i) (idem i) f, inner_sub_right]
  rw [real_inner_smul_right, inner_sum, Finset.sum_sub_distrib, Finset.sum_const,
    Finset.card_univ, nsmul_eq_mul, sub_div, mul_div_cancel_left₀ _ hn, div_eq_mul_inv, mul_comm _ (_⁻¹)]

#print axioms residual
#print axioms dirichlet
end YMBlock
