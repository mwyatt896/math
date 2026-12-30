import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.Linarith

/-! A conditional test for the cost of realizing several local probes.
The weights are fractional allocations of exterior links to probes.
No pairwise commutativity, closure of a range or spectral gap is assumed. -/
namespace YMSpectatorCost
open scoped RealInnerProductSpace
variable {I J E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- An observable has the same coefficient after either residual projection
if the probe annihilates both conditional predictors. -/
theorem matched (h f p q : E) (hp : ⟪h, p⟫ = 0) (hq : ⟪h, q⟫ = 0) :
    ⟪h, f - p⟫ = ⟪h, f - q⟫ := by
  rw [inner_sub_right, inner_sub_right, hp, hq]

theorem unitBound (h v : E) (hh : ‖h‖ = 1) : ⟪h, v⟫ ^ 2 ≤ ‖v‖ ^ 2 := by
  have ha : |⟪h, v⟫| ≤ ‖v‖ := by
    simpa [hh] using (abs_real_inner_le_norm h v)
  simpa only [sq_abs] using pow_le_pow_left₀ (abs_nonneg _) ha 2

variable [Fintype I] [Fintype J]

/-- A unit probe on a visible link may also test several exterior links.
Each exterior link is charged with total weight at most one. -/
theorem cost (h r : I → E) (s : J → E) (w : I → J → ℝ)
    (unit : ∀ i, ‖h i‖ = 1)
    (pos : ∀ i j, 0 ≤ w i j) (budget : ∀ j, ∑ i, w i j ≤ 1)
    (agree : ∀ i j, 0 < w i j → ⟪h i, r i⟫ = ⟪h i, s j⟫) :
    ∑ i, (∑ j, w i j) * ⟪h i, r i⟫ ^ 2 ≤ ∑ j, ‖s j‖ ^ 2 := by
  simp only [Finset.sum_mul]
  rw [Finset.sum_comm]
  refine Finset.sum_le_sum fun j _ => ?_
  calc
    _ ≤ ∑ i, w i j * ‖s j‖ ^ 2 := by
      refine Finset.sum_le_sum fun i _ => ?_
      rcases (pos i j).eq_or_lt with hz | hw
      · simp [← hz]
      rw [agree i j hw]
      exact mul_le_mul_of_nonneg_left (unitBound _ _ (unit i)) hw.le
    _ ≤ ‖s j‖ ^ 2 := by
      rw [← Finset.sum_mul]
      exact mul_le_of_le_one_left (sq_nonneg _) (budget j)

/-- Specialization to at least two private edges and one shared among
at most six probes per row. The geometric allocation is an input. -/
theorem twoPrivate (h r : I → E) (s : J → E) (w : I → J → ℝ)
    (unit : ∀ i, ‖h i‖ = 1)
    (pos : ∀ i j, 0 ≤ w i j) (budget : ∀ j, ∑ i, w i j ≤ 1)
    (rows : ∀ i, 2 + (1:ℝ)/6 ≤ ∑ j, w i j)
    (agree : ∀ i j, 0 < w i j → ⟪h i, r i⟫ = ⟪h i, s j⟫) :
    (13:ℝ)/6 * (∑ i, ⟪h i, r i⟫ ^ 2) ≤ ∑ j, ‖s j‖ ^ 2 := by
  rw [Finset.mul_sum]
  refine le_trans (Finset.sum_le_sum ?_) (cost h r s w unit pos budget agree)
  intro i _
  exact mul_le_mul_of_nonneg_right (by linarith [rows i]) (sq_nonneg _)

/-- D includes both visible and exterior energies. The probes see at most
6/19 of it. This is independent of the number of edges in the ambient system. -/
theorem fraction (h r : I → E) (s : J → E) (w : I → J → ℝ)
    (unit : ∀ i, ‖h i‖ = 1)
    (pos : ∀ i j, 0 ≤ w i j) (budget : ∀ j, ∑ i, w i j ≤ 1)
    (rows : ∀ i, 2 + (1:ℝ)/6 ≤ ∑ j, w i j)
    (agree : ∀ i j, 0 < w i j → ⟪h i, r i⟫ = ⟪h i, s j⟫)
    (D : ℝ) (total : (∑ i, ‖r i‖ ^ 2) + (∑ j, ‖s j‖ ^ 2) ≤ D) :
    (∑ i, ⟪h i, r i⟫ ^ 2) ≤ 6 / 19 * D := by
  have hv : (∑ i, ⟪h i, r i⟫ ^ 2) ≤ ∑ i, ‖r i‖ ^ 2 :=
    Finset.sum_le_sum fun i _ => unitBound _ _ (unit i)
  linarith [twoPrivate h r s w unit pos budget rows agree]

#print axioms fraction
#print axioms matched
#print axioms unitBound
#print axioms cost
#print axioms twoPrivate
end YMSpectatorCost
