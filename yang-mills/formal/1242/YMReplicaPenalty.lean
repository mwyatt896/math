import YMReplicaCompression

open scoped RealInnerProductSpace
noncomputable section
namespace YMReplicaPenalty
open YMReplicaResolvent YMReplicaCompression
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    {T B : E →L[ℝ] E} {z s t u m a ρ L : ℝ}

def gain (z t : ℝ) := (z-1)*t/(z-1+t)

/-- Completing a square gives the exact coefficient in §1016. -/
theorem pay (hz : 1 < z) (ht : 0 ≤ t) (x y : E) :
    gain z t * ‖x-y‖^2 ≤ (z-1)*‖y‖^2 + t*‖x‖^2 := by
  have hh := sq_nonneg ‖(z-1) • y + t • x‖
  rw [norm_add_sq_real, real_inner_smul_left, real_inner_smul_right, norm_smul,
      norm_smul, Real.norm_eq_abs, Real.norm_eq_abs, mul_pow, mul_pow, sq_abs, sq_abs,
      real_inner_comm x y] at hh
  unfold gain
  rw [norm_sub_sq_real, div_mul_eq_mul_div]
  apply (div_le_iff₀ (show 0 < z-1+t by linarith)).mpr
  linarith only [hh]

theorem payOperator (hz : 1 < z) (ht : 0 ≤ t) (hB : ‖B‖ ≤ 1) (x y : E) (s : ℝ) :
    gain z t * (s^2 * ‖B y‖^2) ≤ (z-1)*‖x-s • y‖^2 + t*‖B x‖^2 := by
  have e : ‖B x - B (x-s • y)‖^2 = s^2 * ‖B y‖^2 := by
    rw [map_sub, sub_sub_cancel, map_smul, norm_smul, Real.norm_eq_abs, mul_pow, sq_abs]
  have h := pay hz ht (B x) (B (x-s • y))
  rw [e] at h
  have bound (w : E) : ‖B w‖ ≤ ‖w‖ :=
    (B.le_opNorm w).trans (by simpa using mul_le_mul_of_nonneg_right hB (norm_nonneg w))
  exact h.trans (add_le_add_left (mul_le_mul_of_nonneg_left
    (pow_le_pow_left₀ (norm_nonneg _) (bound _) 2) (sub_nonneg.mpr hz.le)) _)

theorem complete (symm : ∀ x y, ⟪T x,y⟫ = ⟪x,T y⟫) (x e y : E)
    (hy : z • y - T y = e) (s : ℝ) :
    z*‖x-s • y‖^2 - ⟪T (x-s • y),x-s • y⟫ =
      z*‖x‖^2 - ⟪T x,x⟫ - 2*s*⟪e,x⟫ + s^2*⟪e,y⟫ := by
  subst e
  simp only [norm_sub_sq_real, norm_smul, Real.norm_eq_abs, mul_pow, sq_abs, map_sub,
    map_smul, inner_sub_left, inner_sub_right, real_inner_smul_left, real_inner_smul_right,
    real_inner_self_eq_norm_sq]
  rw [symm x y, real_inner_comm x (T y), real_inner_comm x y]
  ring

/-- The corrected compressed test implies the full quadratic form bound.
This uses only the unperturbed solve, with no second inverse assumption. -/
theorem fullForm (hT : ‖T‖ ≤ 1) (symm : ∀ x y, ⟪T x,y⟫ = ⟪x,T y⟫)
    (hz : 1 < z) (ht : 0 ≤ t) (hB : ‖B‖ ≤ 1) (x e y : E)
    (hP : ⟪e,x⟫ = ‖e‖^2) (hy : z • y - T y = e)
    (test : s^2 * (⟪e,y⟫ - gain z t * ‖B y‖^2) ≤ s*‖e‖^2) :
    ⟪T x,x⟫ - s * ‖x-e‖^2 - t * ‖B x‖^2 ≤ (z-s)*‖x‖^2 := by
  have payB := payOperator hz ht hB x y s
  have c := complete symm x e y hy s
  rw [hP] at c
  have lower := (abs_le.mp (pairBound hT (x-s • y))).2
  rw [norm_sub_sq_real, real_inner_comm e x, hP]
  linarith only [payB,c,lower,test]

/-- End-to-end Hilbert version of §§1010–1011 and §1016.
For t=0 the B-dependent saving disappears. The lower bound L on the
nonadditive component is an independent input. -/
theorem comparison [CompleteSpace E]
    (hT : ‖T‖ ≤ 1) (symm : ∀ x y, ⟪T x,y⟫ = ⟪x,T y⟫)
    (hz : 1 < z) (hs : 0 ≤ s) (ht : 0 ≤ t) (hu : u ≤ 0)
    (P : E →L[ℝ] E) (hP : ∀ x, ⟪P x,x⟫ = ‖P x‖^2) (hB : ‖B‖ ≤ 1)
    (first : ∀ x, ⟪T (P x),P x⟫ ≤ m * ‖P x‖^2)
    (second : ∀ x, ‖T (P x)‖^2 ≤ a * ‖P x‖^2)
    (rel : a = m*(1+u)-u)
    (loss : ∀ x, ρ * ‖P x‖^2 ≤ cubic T u (P x))
    (saving : ∀ x y, z • y - T y = P x → L * ‖P x‖^2 ≤ ‖B y‖^2)
    (test : s * (cap z u m ρ - gain z t * L) ≤ 1) (x : E) :
    ⟪T x,x⟫ - s * ‖x-P x‖^2 - t * ‖B x‖^2 ≤ (z-s)*‖x‖^2 := by
  obtain ⟨y,hy⟩ := solve hT hz (P x)
  apply fullForm hT symm hz ht hB x (P x) y (hP x) hy
  have hG : 0 ≤ gain z t := div_nonneg
    (mul_nonneg (sub_nonneg.mpr hz.le) ht) (by linarith)
  have a1 := compression hT symm hz hu _ _ hy (first x) (second x) rel (loss x)
  have a2 := mul_le_mul_of_nonneg_left (saving x y hy) hG
  have a3 := mul_le_mul_of_nonneg_right test (mul_nonneg hs (sq_nonneg ‖P x‖))
  linarith only [mul_le_mul_of_nonneg_left a1 (sq_nonneg s),
    mul_le_mul_of_nonneg_left a2 (sq_nonneg s), a3]

#print axioms pay
#print axioms payOperator
#print axioms complete
#print axioms fullForm
#print axioms comparison
end YMReplicaPenalty
