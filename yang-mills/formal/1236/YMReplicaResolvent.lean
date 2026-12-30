import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

open scoped RealInnerProductSpace
noncomputable section
namespace YMReplicaResolvent
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    {T : E →L[ℝ] E} {z u m a ρ : ℝ}

/-- Neumann inversion on the actual Hilbert space. -/
theorem solve [CompleteSpace E] (hT : ‖T‖ ≤ 1) (hz : 1 < z) (x : E) :
    ∃ y : E, z • y - T y = x := by
  have hp : 0 < z := by linarith
  have h : ‖z⁻¹ • T‖ < 1 := by
    rw [norm_smul, Real.norm_of_nonneg (inv_nonneg.mpr hp.le), inv_mul_lt_iff₀ hp, mul_one]
    exact hT.trans_lt hz
  let A : E →L[ℝ] E := 1 - z⁻¹ • T
  have hi : IsUnit A := isUnit_one_sub_of_norm_lt_one h
  let y := (Ring.inverse A) (z⁻¹ • x)
  have eq : A y = z⁻¹ • x := by
    unfold y
    rw [← mul_apply_eq_comp, Ring.mul_inverse_cancel A hi, one_apply_eq_self]
  have he := congrArg (fun w : E => z • w) eq
  change z • (y - z⁻¹ • T y) = z • z⁻¹ • x at he
  rw [smul_sub, smul_inv_smul₀ hp.ne', smul_inv_smul₀ hp.ne'] at he
  exact ⟨y,he⟩

theorem pairBound (hT : ‖T‖ ≤ 1) (x : E) :
    |⟪T x,x⟫| ≤ ‖x‖^2 := by
  rw [sq]
  exact (abs_real_inner_le_norm _ _).trans (mul_le_mul_of_nonneg_right
    ((T.le_opNorm x).trans (by simpa using mul_le_mul_of_nonneg_right hT (norm_nonneg x)))
      (norm_nonneg x))

/-- An affine chord majorant for the resolvent. Its defect on w factors
as the sum of (z−1) times the contraction loss and the I+T form on (I−T)w. -/
theorem chord (hT : ‖T‖ ≤ 1) (symm : ∀ x y, ⟪T x,y⟫ = ⟪x,T y⟫)
    (hz : 1 < z) (w r : E) (hw : z • w - T w = r) :
    (z^2 - 1)*⟪r,w⟫ ≤ z*‖r‖^2 + ⟪T r,r⟫ := by
  have hl : ‖T w‖ ≤ ‖w‖ :=
    (T.le_opNorm w).trans (by simpa using mul_le_mul_of_nonneg_right hT (norm_nonneg w))
  have h1 := mul_nonneg (sub_nonneg.mpr hz.le)
    (sub_nonneg.mpr (pow_le_pow_left₀ (norm_nonneg _) hl 2))
  have h2 := (abs_le.mp (pairBound hT (w - T w))).1
  rw [norm_sub_sq_real, map_sub, inner_sub_left, inner_sub_right, inner_sub_right,
    symm (T w) w, real_inner_self_eq_norm_sq] at h2
  subst r
  simp only [← real_inner_self_eq_norm_sq, inner_sub_left, inner_sub_right, map_sub,
    map_smul, real_inner_smul_left, real_inner_smul_right]
  rw [symm (T w) w, symm w w, real_inner_self_eq_norm_sq, real_inner_self_eq_norm_sq]
  rw [symm w w] at h2
  linarith only [h1,h2]

/-- Exact Taylor expansion through one order of the operator resolvent. -/
theorem expansion (symm : ∀ x y, ⟪T x,y⟫ = ⟪x,T y⟫)
    (x y : E) (hy : z • y - T y = x) (u : ℝ) :
    (z-u)^2*⟪x,y⟫ = (z-u)*‖x‖^2 + ⟪T x - u • x,x⟫ +
       ⟪T x - u • x,(z-u) • y - x⟫ := by
  have hm : ⟪T x,y⟫ = z*⟪x,y⟫ - ‖x‖^2 := by
    have e := congrArg (fun w : E => ⟪x,w⟫) hy
    change ⟪x,z • y - T y⟫ = ⟪x,x⟫ at e
    rw [inner_sub_right, real_inner_smul_right, real_inner_self_eq_norm_sq] at e
    rw [symm]
    linarith
  simp only [inner_sub_left, inner_sub_right, real_inner_smul_left, real_inner_smul_right,
    real_inner_self_eq_norm_sq, hm]
  ring

theorem pullback (x y : E) (hy : z • y - T y = x) (u : ℝ) :
    z • ((z-u) • y - x) - T ((z-u) • y - x) = T x - u • x := by
  subst x
  simp only [map_sub, map_smul, sub_smul, smul_sub, smul_comm z u]
  abel

#print axioms solve
#print axioms pairBound
#print axioms chord
#print axioms expansion
#print axioms pullback
end YMReplicaResolvent
