import WyattRecoverAngle
import Mathlib.Analysis.InnerProductSpace.PiL2

open scoped RealInnerProductSpace
open Finset
noncomputable section
namespace WyattRecover

/-- The threshold is sharp with only projector geometry. Each exterior
retains the common sum, although it retains only one eighth of the energy
of its assigned unit vector. This example is not a Yang–Mills model. -/
theorem sharp :
    let H := EuclideanSpace ℝ (Fin 8)
    ∃ (x : H) (v : Fin 8 → H) (Q : Fin 8 → H → H),
      x ≠ 0 ∧ (∑ i, v i) = x ∧ energy v = ‖x‖^2 ∧
      (∀ i y z, ⟪Q i y,Q i z⟫ = ⟪y,Q i z⟫) ∧
      energy (fun i => v i - Q i (v i)) = (1/8:ℝ)*‖x‖^2 ∧
      energy (fun i => Q i x) = 0 := by
  let H := EuclideanSpace ℝ (Fin 8)
  let v := fun i : Fin 8 => EuclideanSpace.single i (1:ℝ)
  let x : H := ∑ i, v i
  let Q := fun (_ : Fin 8) (y : H) => y - (⟪x,y⟫ / 8) • x
  have coord (i : Fin 8) : ⟪x,v i⟫ = 1 := by
    change ⟪∑ j, v j,v i⟫ = 1
    rw [sum_inner]
    simp [v,EuclideanSpace.inner_single_left,PiLp.single_apply]
  have self : ⟪x,x⟫ = 8 := by
    change ⟪x,∑ j, v j⟫ = 8
    rw [inner_sum]
    simp [coord]
  have norm : ‖x‖^2 = 8 := by rw [←real_inner_self_eq_norm_sq,self]
  refine ⟨x,v,Q,?_,rfl,?_,?_,?_,?_⟩
  · intro eq
    rw [eq,inner_zero_left] at self
    norm_num at self
  · rw [norm]
    simp [energy,v]
  · intro i y z
    have hz : ⟪x,Q i z⟫ = 0 := by
      unfold Q
      rw [inner_sub_right,real_inner_smul_right,self]
      ring
    change ⟪y - (⟪x,y⟫ / 8) • x,Q i z⟫ = _
    rw [inner_sub_left,real_inner_smul_left,hz,mul_zero,sub_zero]
  · have one (i : Fin 8) : ‖v i - Q i (v i)‖^2 = (1/8:ℝ) := by
      unfold Q
      rw [sub_sub_cancel,coord,norm_smul,mul_pow,norm]
      norm_num
    rw [norm]
    unfold energy
    simp_rw [one]
    norm_num
  · norm_num [energy,Q,norm]

theorem lessEight {p : ℝ} (hp : 0 ≤ p) (small : p < 1/8) : gain p < 8 := by
  have h : Real.sqrt (7*p) < Real.sqrt (1-p) :=
    Real.sqrt_lt_sqrt (by positivity) (by linarith)
  have h₁ : Real.sqrt (1-p) ≤ 1 := by
    rw [Real.sqrt_le_iff]
    constructor <;> linarith
  exact lt_of_le_of_lt (pow_le_pow_left₀ (sub_nonneg.mpr h.le)
    (sub_le_self _ (Real.sqrt_nonneg _)) 2)
    (lt_of_le_of_lt (pow_le_pow_left₀ (Real.sqrt_nonneg _) h₁ 2) (by norm_num))

#print axioms sharp
#print axioms lessEight
end WyattRecover
