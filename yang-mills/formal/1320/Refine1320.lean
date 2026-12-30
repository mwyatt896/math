import Persist1308
import Join1284
set_option autoImplicit false
open scoped RealInnerProductSpace
noncomputable section
namespace Refine1320
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- A unit vector in the residual space witnessing angle against h. -/
theorem angle (F h r : E) {c s L : ℝ}
    (hr : ‖r‖ = 1) (hh : ‖h‖ = 1)
    (hc : 0 ≤ c) (hs : 0 ≤ s) (unit : c^2+s^2=1)
    (over : c ≤ ⟪r,h⟫) (pos : 0 ≤ ⟪h,F⟫) (cap : ⟪r,F⟫ ≤ L) :
    c * ⟪h,F⟫ - s * ‖F - ⟪h,F⟫ • h‖ ≤ L := by
  have bd : ‖r - c • h‖ ≤ s := by
    have b := norm_sub_sq_real r (c • h)
    rw [hr, norm_smul,Real.norm_eq_abs,abs_of_nonneg hc,hh,real_inner_smul_right] at b
    nlinarith only [b,unit,mul_le_mul_of_nonneg_left over hc,hs]
  let u := F - ⟪h,F⟫ • h
  have ho : ⟪h,u⟫ = 0 := by
    unfold u
    rw [inner_sub_right,real_inner_smul_right,real_inner_self_eq_norm_sq,hh]
    ring
  have t := (abs_le.mp (abs_real_inner_le_norm (r - c • h) u)).1
  rw [inner_sub_left,real_inner_smul_left,ho] at t
  have b := mul_le_mul_of_nonneg_right bd (norm_nonneg u)
  have eq : ⟪r,u⟫ = ⟪r,F⟫ - ⟪h,F⟫ * ⟪r,h⟫ := by
    unfold u
    rw [inner_sub_right,real_inner_smul_right]
  change c * ⟪h,F⟫ - s * ‖u‖ ≤ L
  linarith only [eq,cap,t,b,mul_le_mul_of_nonneg_left over pos]

/-- Orthogonalizing a one-dimensional approximation can only decrease error. -/
theorem bestLine (F h : E) (hh : ‖h‖ = 1) (a : ℝ) :
    ‖F - ⟪h,F⟫ • h‖^2 + (a-⟪h,F⟫)^2 = ‖F-a • h‖^2 := by
  simp only [norm_sub_sq_real, norm_smul, hh, mul_one, Real.norm_eq_abs, sq_abs,
    real_inner_smul_right, real_inner_comm F h]
  ring

/-- A weaker but scale-free loss fraction using the angle margin c-e. -/
theorem margin {c e s p : ℝ} (hc : 0 ≤ c) (he : 0 ≤ e) (hs : 0 ≤ s)
    (hp : 0 ≤ p) (h : e ≤ c) (u : c^2+s^2=1) (v : p^2+e^2=1) :
    c-e ≤ c*p-s*e := by
  have hp' : p ≤ 1 := by nlinarith
  have hs' : s ≤ 1 := by nlinarith
  have heq : (c*p-s*e)*(c*p+s*e) = (c-e)*(c+e) := by
    linarith only [congrArg (fun a : ℝ => a*e^2) u,
      congrArg (fun a : ℝ => c^2*a) v]
  rcases (show 0 ≤ c*p+s*e by positivity).eq_or_lt with z|z
  · rw [← z,mul_zero] at heq
    have b : c=e := by nlinarith
    nlinarith [mul_nonneg hc hp,mul_nonneg hs he]
  apply le_of_mul_le_mul_right _ z
  rw [heq]
  exact mul_le_mul_of_nonneg_left (by nlinarith) (sub_nonneg.mpr h)
#print axioms angle
#print axioms bestLine
#print axioms margin

theorem accumulate (z c e L : ℕ → ℝ) (n : ℕ)
    (lo : ∀ i < n, 0 ≤ z i)
    (risk : ∀ i < n, L i ^2 * z i ≤ z i - z (i+1))
    (angleGain : ∀ i < n, max 0 (c i - e i) ≤ L i) :
    z n ≤ Real.exp (-(∑ i ∈ Finset.range n, (max 0 (c i-e i))^2)) * z 0 := by
  apply Join1284.variableLoss z (fun i => (max 0 (c i-e i))^2) n lo
  intro i hi
  exact (mul_le_mul_of_nonneg_right
    (pow_le_pow_left₀ (le_max_left _ _) (angleGain i hi) 2) (lo i hi)).trans (risk i hi)
#print axioms accumulate
end Refine1320
