import YMReplicaResolvent

open scoped RealInnerProductSpace
noncomputable section
namespace YMReplicaCompression
open YMReplicaResolvent
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    {T : E →L[ℝ] E} {z u m a ρ : ℝ}

def cubic (T : E →L[ℝ] E) (u : ℝ) (x : E) : ℝ :=
  let r := T x - u • x
  ‖r‖^2 - ⟪T r,r⟫

theorem cubicNonneg (hT : ‖T‖ ≤ 1) (u : ℝ) (x : E) :
    0 ≤ cubic T u x :=
  sub_nonneg.mpr (le_trans (le_abs_self _) (pairBound hT _))

def cap (z u m ρ : ℝ) : ℝ :=
  (z-1-u+m)/((z-1)*(z-u)) - ρ / ((z-u)^2 * (z^2-1))

theorem cleanCap (hz : 1 < z) (hu : u ≤ 0) (m ρ : ℝ) :
    ((z^2-1)*(z-u)^2)*cap z u m ρ = (z+1)*(z-u)*(z-1-u+m)-ρ := by
  have h1 : 0 < z - 1 := by linarith
  have h2 : 0 < z - u := by linarith
  have h3 : 0 < z^2 - 1 := by nlinarith
  unfold cap
  field_simp
  ring

/-- §§1006, 1010 and 1016, compressed quadratic majorant with a retained
lower bound on the cubic defect. No spectral diagonalization is required. -/
theorem compression (hT : ‖T‖ ≤ 1) (symm : ∀ x y, ⟪T x,y⟫ = ⟪x,T y⟫)
    (hz : 1 < z) (hu : u ≤ 0) (x y : E) (hy : z • y - T y = x)
    (first : ⟪T x,x⟫ ≤ m * ‖x‖^2)
    (second : ‖T x‖^2 ≤ a * ‖x‖^2)
    (rel : a = m*(1+u)-u)
    (loss : ρ * ‖x‖^2 ≤ cubic T u x) :
    ⟪x,y⟫ ≤ cap z u m ρ * ‖x‖^2 := by
  have h₀ : 0 < z^2 - 1 := by nlinarith
  have h₁ : 0 < z+1 := by linarith
  have h₂ : 0 < z-u := by linarith
  have e := congrArg (fun v : ℝ => (z^2-1)*v) (expansion symm x y hy u)
  have c := chord hT symm hz _ _ (pullback x y hy u)
  unfold cubic at loss
  dsimp only at e loss
  rw [inner_sub_left, real_inner_smul_left, real_inner_self_eq_norm_sq] at e
  have hr : ‖T x - u • x‖^2 = ‖T x‖^2 - 2*u*⟪T x,x⟫ + u^2 * ‖x‖^2 := by
    rw [norm_sub_sq_real, real_inner_smul_right, norm_smul, Real.norm_eq_abs,
      mul_pow, sq_abs]
    ring
  have hf := mul_le_mul_of_nonneg_left first (show 0 ≤ z^2-1 - 2*u*(z+1) by nlinarith)
  rw [rel] at second
  have hs := mul_le_mul_of_nonneg_left second h₁.le
  have he := congrArg (fun v : ℝ => (z+1)*v) hr
  apply (mul_le_mul_iff_right₀ (mul_pos h₀ (pow_pos h₂ 2))).mp
  rw [← mul_assoc _ (cap z u m ρ), cleanCap hz hu]
  linarith only [e, c, loss, hf, hs, he]

#print axioms cubicNonneg
#print axioms cleanCap
#print axioms compression
end YMReplicaCompression
