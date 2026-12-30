import WyattRecover

/-! An eight-color projection certificate without cross-color bounds.
For each signal X split it as X = ∑ Vᵢ with ∑ ‖Vᵢ‖² = ‖X‖². Measure how
well the exterior of color i predicts only its OWN piece Vᵢ. A small sum
of these eight costs forces a nontrivial loss on the original X. -/

open scoped RealInnerProductSpace
open Finset
noncomputable section
namespace WyattRecover
variable {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F]

theorem orthogonalEstimate (x : F) (v a : Fin 8 → F)
    (split : ∑ i, v i = x) (size : energy v = ‖x‖^2)
    (proj : ∀ i, ⟪v i,a i⟫ = ‖a i‖^2) :
    ((∑ i, ⟪x,a i⟫) - energy a)^2 ≤
      7 * energy a * (‖x‖^2 - energy a) := by
  by_cases zero : x = 0
  · have v0 (i : Fin 8) : v i = 0 := by
      have h := single_le_sum (s:=univ) (f:=fun i => ‖v i‖^2)
        (fun _ _ => sq_nonneg _) (mem_univ i)
      change ‖v i‖^2 ≤ energy v at h
      rw [size,zero,norm_zero] at h
      exact norm_eq_zero.mp (le_antisymm (le_of_sq_le_sq h le_rfl) (norm_nonneg _))
    have a0 (i : Fin 8) : a i = 0 := by
      have h := proj i
      rw [v0,inner_zero_left] at h
      simpa using h.symm
    simp [a0,energy]
  let u := ‖x‖^2
  let w := energy a
  have xsum : ∑ i, ⟪x,v i⟫ = u := by rw [←inner_sum,split,real_inner_self_eq_norm_sq]
  have pa : (∑ i, ⟪v i,a i⟫) = w := by simp_rw [proj]; rfl
  have av : (∑ i, ⟪a i,v i⟫) = w := by
    simpa only [real_inner_comm] using pa
  have sz : (∑ i, ‖v i‖^2) = u := size
  have sa : (∑ i, ‖a i‖^2) = w := rfl
  have left : energy (fun i => x-v i) = 7*u := by
    unfold energy
    simp_rw [norm_sub_sq_real,sum_add_distrib,sum_sub_distrib,←mul_sum,xsum,sz]
    simp [u]
    ring
  have right : energy (fun i => u • a i - w • v i) = u*w*(u-w) := by
    unfold energy
    simp_rw [norm_sub_sq_real,norm_smul,real_inner_smul_left,real_inner_smul_right,
      mul_pow,Real.norm_eq_abs,sq_abs,sum_add_distrib,sum_sub_distrib,←mul_sum,sa,sz,av]
    ring
  have mixed : (∑ i, ⟪x-v i,u • a i - w • v i⟫) =
      u * ((∑ i, ⟪x,a i⟫) - w) := by
    simp_rw [inner_sub_left,inner_sub_right,real_inner_smul_right,
      real_inner_self_eq_norm_sq,sum_sub_distrib,←mul_sum,xsum,pa,sz]
    ring
  have cs := cauchy (fun i => x-v i) (fun i => u • a i - w • v i)
  rw [mixed,left,right] at cs
  have hu : 0 < u := by unfold u; positivity
  apply (mul_le_mul_iff_right₀ (by positivity : 0 < u^2)).mp
  change u^2 * ((∑ i, ⟪x,a i⟫) - w)^2 ≤ u^2 * (7*w*(u-w))
  linarith only [cs]

def gain (p : ℝ) := (Real.sqrt (1-p) - Real.sqrt (7*p))^2

theorem positive {p : ℝ} (hp : 0 ≤ p) (small : p < 1/8) : 0 < gain p := by
  have h : Real.sqrt (7*p) < Real.sqrt (1-p) :=
    Real.sqrt_lt_sqrt (by positivity) (by linarith)
  exact sq_pos_of_pos (sub_pos.mpr h)

/-- The sharp scalar angular estimate. -/
theorem angle {u a l r p : ℝ} (hu : 0 < u) (hr : 0 ≤ r)
    (hp : 0 ≤ p) (small : p < 1/8) (budget : (1-p)*u ≤ a)
    (cross : (l-a)^2 ≤ 7*a*(u-a)) (pair : l^2 ≤ r*a) :
    gain p * u ≤ r := by
  have h : 0 < 1-p := by linarith
  have h' : 0 < a := lt_of_lt_of_le (mul_pos h hu) budget
  have top : l ≤ Real.sqrt r * Real.sqrt a := by
    apply le_of_sq_le_sq _ (by positivity)
    rwa [mul_pow,Real.sq_sqrt hr,Real.sq_sqrt h'.le]
  have add : a-l ≤ Real.sqrt (7*p*u) * Real.sqrt a := by
    apply le_of_sq_le_sq _ (by positivity)
    rw [mul_pow,Real.sq_sqrt (by positivity),Real.sq_sqrt h'.le,sub_sq_comm]
    have b : u-a ≤ p*u := by linarith
    linarith only [cross,mul_le_mul_of_nonneg_left b (by positivity : 0 ≤ 7*a)]
  have lower : Real.sqrt a ≤ Real.sqrt r + Real.sqrt (7*p*u) := by
    apply (mul_le_mul_iff_left₀ (by positivity : 0 < Real.sqrt a)).mp
    rw [←sq,Real.sq_sqrt h'.le]
    linarith only [add,top]
  have full := (Real.sqrt_le_sqrt budget).trans lower
  rw [Real.sqrt_mul h.le,Real.sqrt_mul (by positivity : 0 ≤ 7*p)] at full
  unfold gain
  rw [←Real.sq_sqrt hu.le,←mul_pow,←Real.sq_sqrt hr]
  apply pow_le_pow_left₀ _ _ 2
  · exact mul_nonneg (sub_nonneg.mpr (Real.sqrt_le_sqrt (by linarith))) (by positivity)
  · linarith only [full]

/-- No cross-color estimates, operator bounds on the whole space, or all-signal
hypothesis enter this test. It only uses the prediction of each individual
piece from the exterior of its own color. The split may depend on the signal. -/
theorem own (x : F) (v : Fin 8 → F) (Q : Fin 8 → F → F)
    (split : ∑ i, v i = x) (size : energy v = ‖x‖^2)
    (projection : ∀ i y z, ⟪Q i y,Q i z⟫ = ⟪y,Q i z⟫)
    {p : ℝ} (hp : 0 ≤ p) (small : p < 1/8)
    (prediction : energy (fun i => v i - Q i (v i)) ≤ p * ‖x‖^2) :
    gain p * ‖x‖^2 ≤ energy (fun i => Q i x) := by
  have hr : 0 ≤ energy (fun i => Q i x) := sum_nonneg fun _ _ => sq_nonneg _
  by_cases hx : x = 0
  · simpa only [hx,norm_zero,zero_pow (by decide : 2 ≠ 0),mul_zero] using hr
  let a := fun i => Q i (v i)
  have proj (i : Fin 8) : ⟪v i,a i⟫ = ‖a i‖^2 := by
    unfold a
    rw [←projection,real_inner_self_eq_norm_sq]
  have id (i : Fin 8) : ‖v i - Q i (v i)‖^2 = ‖v i‖^2 - ‖a i‖^2 := by
    change ‖v i - a i‖^2 = _
    rw [norm_sub_sq_real,proj]
    ring
  have h : energy v - energy a ≤ p * ‖x‖^2 := by
    unfold energy at prediction ⊢
    simp_rw [id,sum_sub_distrib] at prediction
    exact prediction
  have cs := cauchy (fun i => Q i x) a
  change (∑ i, ⟪Q i x,Q i (v i)⟫)^2 ≤ _ at cs
  simp_rw [projection] at cs
  exact angle (by positivity) hr hp small (by linarith only [size,h])
    (orthogonalEstimate x v a split size proj) cs

#print axioms own
#print axioms orthogonalEstimate
#print axioms positive
#print axioms angle
end WyattRecover
