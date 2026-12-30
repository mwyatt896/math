import Recur1416
set_option autoImplicit false
open scoped RealInnerProductSpace
namespace Mode1428
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
theorem exterior (x p y : E) (ho : ⟪x-p,p-y⟫ = 0) :
    ‖x-p‖^2 ≤ ‖x-y‖^2 := by
  have h : x-y = x-p+(p-y) := by abel
  rw [h, norm_add_sq_real, ho]
  nlinarith [sq_nonneg ‖p-y‖]
theorem deficiency (a b d θ n : ℝ) (ha : (1-θ)*a ≤ b) (hb : b ≤ d)
    (hn : 0 < n) (hd : n*d ≤ 1) (ht : θ < 1) :
    a ≤ 1/((1-θ)*n) := by
  apply (le_div_iff₀ (mul_pos (sub_pos.mpr ht) hn)).mpr
  nlinarith [mul_le_mul_of_nonneg_left (ha.trans hb) hn.le]
theorem signWidth (a r : ℝ) (ha : 0 < a) (hr : 1 ≤ r) :
    a*r/(1+a*r) + r/(a+r) ≤ 2*r/(1+r) := by
  have hp : 0 < r := by linarith
  field_simp
  nlinarith [mul_nonneg (sq_nonneg (a-1)) (sub_nonneg.mpr hr)]
theorem rankCap {ι : Type*} (s : Finset ι) (u w k : ι → ℝ)
    (hw : ∀ i ∈ s, 0 ≤ w i) (hk : ∀ i ∈ s, 0 ≤ k i)
    (hu : ∀ i ∈ s, k i ≤ u i) :
    ∑ i ∈ s, w i * k i ^ 2 ≤ ∑ i ∈ s, u i * (w i * k i) := by
  apply Finset.sum_le_sum
  intro i hi
  nlinarith only [mul_le_mul_of_nonneg_right (hu i hi) (mul_nonneg (hw i hi) (hk i hi))]
#print axioms exterior
#print axioms deficiency
#print axioms signWidth
#print axioms rankCap
end Mode1428
