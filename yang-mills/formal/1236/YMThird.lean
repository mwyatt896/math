import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Tactic.Linarith

namespace YMThird
open scoped RealInnerProductSpace
abbrev E := EuclideanSpace ℝ (Fin 3)
def seen (x : E) : Prop := x 2 = 0
noncomputable def e : E := EuclideanSpace.single 2 1

/-- The diagonal transfer diag(0,0,1). -/
noncomputable def T : E →ₗ[ℝ] E where
  toFun x := x 2 • e
  map_add' x y := by simp [add_smul]
  map_smul' a x := by simp [mul_smul]

theorem pairing (x y : E) : ⟪x, T y⟫ = x 2 * y 2 := by
  change ⟪x, y 2 • e⟫ = _
  simp [e, inner_smul_right, EuclideanSpace.inner_single_right, mul_comm]

theorem symmetric : T.IsSymmetric := by
  intro x y
  rw [real_inner_comm, pairing, pairing, mul_comm]

theorem positive (x : E) : 0 ≤ ⟪x, T x⟫ := by
  rw [pairing]
  exact mul_self_nonneg _

theorem fixed : T e = e := by
  change e 2 • e = e
  simp [e]

theorem zero_cross (x y : E) (hx : seen x) : ⟪x, T y⟫ = 0 := by
  rw [pairing, show x 2 = 0 from hx, zero_mul]

theorem observed_gap (x : E) (hx : seen x) : ⟪x, x - T x⟫ = ‖x‖^2 := by
  rw [inner_sub_right, zero_cross x x hx, sub_zero, real_inner_self_eq_norm_sq]

theorem no_full_gap : ¬ ∃ g : ℝ, 0 < g ∧ ∀ x : E, g*‖x‖^2 ≤ ⟪x, x - T x⟫ := by
  rintro ⟨g,hg,H⟩
  have h := H e
  rw [fixed, sub_self, inner_zero_right] at h
  simp [e] at h
  exact (not_lt_of_ge h) hg

theorem contraction (x : E) : ‖T x‖ ≤ ‖x‖ := by
  have h : ‖⟪x,e⟫‖ ≤ ‖x‖ * ‖e‖ := norm_inner_le_norm x e
  rw [← fixed] at h
  rw [pairing, fixed] at h
  change ‖x 2 • e‖ ≤ _
  rw [norm_smul]
  simp [e] at h ⊢
  exact h

#print axioms contraction
#print axioms pairing
#print axioms symmetric
#print axioms positive
#print axioms fixed
#print axioms zero_cross
#print axioms observed_gap
#print axioms no_full_gap
end YMThird
