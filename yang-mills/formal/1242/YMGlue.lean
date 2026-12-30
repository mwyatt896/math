import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace YMGlue

/-- Young's inequality with a common strictly positive floor. -/
theorem scalar {a b c g x y : ℝ} (ha : g ≤ a) (hb : g ≤ b)
    (budget : c^2 ≤ (a-g)*(b-g)) :
    g*(x^2+y^2) ≤ a*x^2+b*y^2-2*c*x*y := by
  have h₁ : 0 ≤ (a-g)*x^2 := mul_nonneg (sub_nonneg.mpr ha) (sq_nonneg _)
  have h₂ : 0 ≤ (b-g)*y^2 := mul_nonneg (sub_nonneg.mpr hb) (sq_nonneg _)
  have h₃ := mul_le_mul_of_nonneg_right budget (sq_nonneg (x*y))
  have sq : (2*c*x*y)^2 ≤ ((a-g)*x^2+(b-g)*y^2)^2 := by
    nlinarith [sq_nonneg ((a-g)*x^2-(b-g)*y^2)]
  have h := le_of_sq_le_sq sq (add_nonneg h₁ h₂)
  linarith

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
open scoped RealInnerProductSpace

/-- Apply to H = I - T. The range of P may be a finite block.
The hypotheses only need to hold for the decomposition of each x. -/
theorem coercive (H : E →ₗ[ℝ] E) (P : E → E) {a b c g : ℝ}
    (_hg : 0 < g) (ha : g ≤ a) (hb : g ≤ b)
    (budget : c^2 ≤ (a-g)*(b-g))
    (orth : ∀ x, ⟪P x, x-P x⟫ = 0)
    (block : ∀ x, a*‖P x‖^2 ≤ ⟪P x, H (P x)⟫)
    (tail : ∀ x, b*‖x-P x‖^2 ≤ ⟪x-P x, H (x-P x)⟫)
    (cross : ∀ x, |⟪P x, H (x-P x)⟫| ≤ c*‖P x‖*‖x-P x‖)
    (symm : ∀ y z, ⟪y, H z⟫ = ⟪z, H y⟫) (x : E) :
    g*‖x‖^2 ≤ ⟪x, H x⟫ := by
  have h := scalar (x := ‖P x‖) (y := ‖x-P x‖) ha hb budget
  have cs := (abs_le.mp (cross x)).1
  have add : P x + (x-P x) = x := add_sub_cancel _ _
  have norm := norm_add_sq_real (P x) (x-P x)
  rw [add, orth] at norm
  have split : ⟪x, H x⟫ = ⟪P x, H (P x)⟫ + ⟪x-P x, H (x-P x)⟫ +
      2*⟪P x, H (x-P x)⟫ := by
    calc
      _ = ⟪P x + (x-P x), H (P x + (x-P x))⟫ := by rw [add]
      _ = _ := by rw [map_add, inner_add_left, inner_add_right, inner_add_right,
          symm (x-P x) (P x)]; ring
  rw [split, norm]
  linarith [block x, tail x]

theorem positive_floor {a b c : ℝ} (ha : 0 < a) (hb : 0 < b)
    (small : c^2 < a*b) :
    let g := (a*b-c^2)/(a+b)
    0 < g ∧ g ≤ a ∧ g ≤ b ∧ c^2 ≤ (a-g)*(b-g) := by
  let g := (a*b-c^2)/(a+b)
  have hp := add_pos ha hb
  have eq : g*(a+b) = a*b-c^2 := div_mul_cancel₀ _ hp.ne'
  refine ⟨div_pos (sub_pos.mpr small) hp, (div_le_iff₀ hp).mpr ?_,
    (div_le_iff₀ hp).mpr ?_, ?_⟩
  · nlinarith [sq_nonneg a, sq_nonneg c]
  · nlinarith [sq_nonneg b, sq_nonneg c]
  · change c^2 ≤ (a-g)*(b-g)
    nlinarith [sq_nonneg g]

#print axioms positive_floor
#print axioms scalar
#print axioms coercive
end YMGlue
