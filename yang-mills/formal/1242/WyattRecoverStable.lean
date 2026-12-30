import WyattRecoverSharp
open scoped RealInnerProductSpace
open Finset
noncomputable section
namespace WyattRecover
variable {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [NormedAddCommGroup F] [InnerProductSpace ℝ F] [CompleteSpace E] [CompleteSpace F]

/-- Least-squares decoding preserves the full squared-norm coefficient
even when the splitting behind the proof depends on the target vector. -/
theorem leastSquares (R : E →L[ℝ] (Fin 8 → F)) {η : ℝ} (hη : 0 < η)
    (loss : ∀ x, η * ‖x‖^2 ≤ energy (R x)) :
    ∃ D : (Fin 8 → F) →L[ℝ] E, (∀ x, D (R x) = x) ∧
      ∀ x noise, η * ‖D (R x + noise) - x‖^2 ≤ energy noise := by
  let W : Fin 8 → E →L[ℝ] F := fun c => (ContinuousLinearMap.proj c).comp R
  let S := synthesis W
  let A := S.comp R
  let L : E →L[ℝ] E →L[ℝ] ℝ := (innerSL ℝ).comp A
  have form (x : E) : ⟪A x,x⟫ = energy (R x) := by
    change ⟪synthesis W (R x),x⟫ = _
    rw [pairing]
    exact sum_congr rfl fun c _ => real_inner_self_eq_norm_sq (R x c)
  have coerc : IsCoercive L := by
    refine ⟨η,hη,fun x => ?_⟩
    change η * ‖x‖ * ‖x‖ ≤ ⟪A x,x⟫
    rw [form,mul_assoc,← sq]
    exact loss x
  let V := coerc.continuousLinearEquivOfBilin
  have hV (x : E) : A x = V x :=
    coerc.unique_continuousLinearEquivOfBilin (fun _ => rfl)
  let D := V.symm.toContinuousLinearMap.comp S
  have left (x : E) : D (R x) = x := by
    change V.symm (A x) = x
    rw [hV,V.symm_apply_apply]
  refine ⟨D,left,fun x y => ?_⟩
  rw [map_add,left,add_sub_cancel_left]
  have eq : S y = A (D y) := by rw [hV]; exact (V.apply_symm_apply _).symm
  have a : (∑ c, ⟪y c,R (D y) c⟫) = energy (R (D y)) :=
    (pairing W y (D y)).symm.trans ((congrArg (fun u => ⟪u,D y⟫) eq).trans (form _))
  refine (loss _).trans ?_
  have cs := cauchy y (R (D y))
  rw [a,sq] at cs
  rcases (show 0 ≤ energy (R (D y)) from sum_nonneg fun _ _ => sq_nonneg _).eq_or_lt with z | pos
  · exact z.symm.le.trans (sum_nonneg fun _ _ => sq_nonneg _)
  · exact (mul_le_mul_iff_left₀ pos).mp cs

theorem splitRecover (R : E →L[ℝ] (Fin 8 → F))
    (J : E → F) (isometry : ∀ x, ‖J x‖ = ‖x‖)
    (Q : Fin 8 → F → F) (projection : ∀ i y z, ⟪Q i y,Q i z⟫ = ⟪y,Q i z⟫)
    (matchR : ∀ x i, R x i = Q i (J x))
    {p : ℝ} (hp : 0 ≤ p) (small : p < 1/8)
    (pieces : ∀ x, ∃ v : Fin 8 → F, (∑ i, v i) = J x ∧ energy v = ‖J x‖^2 ∧
        ∀ i, ‖v i - Q i (v i)‖^2 ≤ p * ‖v i‖^2) :
    ∃ D : (Fin 8 → F) →L[ℝ] E, (∀ x, D (R x) = x) ∧
      ∀ x noise, gain p * ‖D (R x + noise) - x‖^2 ≤ energy noise := by
  refine leastSquares R (positive hp small) ?_
  intro x
  obtain ⟨v,spl,sz,b⟩ := pieces x
  have pred : energy (fun i => v i - Q i (v i)) ≤ p * ‖J x‖^2 := by
    rw [←sz]
    unfold energy
    rw [mul_sum]
    exact sum_le_sum (fun i _ => b i)
  have bound := own (J x) v Q spl sz projection hp small pred
  rw [isometry,show (fun i => Q i (J x)) = R x from (funext (matchR x)).symm] at bound
  exact bound

#print axioms leastSquares
#print axioms splitRecover
end WyattRecover
