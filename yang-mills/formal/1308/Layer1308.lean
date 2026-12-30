import Persist1308
set_option autoImplicit false
open scoped RealInnerProductSpace
namespace Layer1308
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
theorem color {ι : Type} (I : Finset ι) (T : ι → E) (x : E) (b : ι → ℝ)
    {z B : ℝ} (hz : 0 < z) (hB : 0 ≤ B)
    (each : ∀ i ∈ I, z*b i^2 ≤ ⟪b i • T i,x⟫)
    (orth : ∀ i ∈ I, ∀ j ∈ I, i ≠ j → ⟪T i,T j⟫ = 0)
    (cost : ∀ i ∈ I, ‖T i‖^2 ≤ B*z) :
    z*(∑ i ∈ I, b i^2) ≤ B*‖x‖^2 := by
  classical
  let y := ∑ i ∈ I, b i • T i
  have low : z*(∑ i ∈ I, b i^2) ≤ ⟪y,x⟫ := by
    unfold y
    rw [sum_inner,Finset.mul_sum]
    exact Finset.sum_le_sum each
  have up : ‖y‖^2 ≤ B*(z*(∑ i ∈ I, b i^2)) := by
    rw [← real_inner_self_eq_norm_sq, Finset.mul_sum, Finset.mul_sum]
    unfold y
    rw [sum_inner]
    apply Finset.sum_le_sum
    intro i hi
    rw [inner_sum, Finset.sum_eq_single_of_mem i hi,real_inner_self_eq_norm_sq,
      norm_smul,mul_pow,Real.norm_eq_abs,sq_abs]
    · linarith only [mul_le_mul_of_nonneg_left (cost i hi) (sq_nonneg (b i))]
    · intro j hj hji
      rw [real_inner_smul_left, real_inner_smul_right,orth i hi j hj (Ne.symm hji)]
      ring
  have non : 0 ≤ z*(∑ i ∈ I, b i^2) := by positivity
  rcases non.eq_or_lt with he|hp
  · rw [← he]; positivity
  have p := pow_le_pow_left₀ non (low.trans (real_inner_le_norm y x)) 2
  rw [mul_pow ‖y‖ ‖x‖] at p
  apply le_of_mul_le_mul_left _ hp
  linarith only [p, mul_le_mul_of_nonneg_right up (sq_nonneg ‖x‖)]
#print axioms color
end Layer1308
