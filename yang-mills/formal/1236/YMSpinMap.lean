import YMSpin
open YMRotations YMSpin
namespace YMSpinMap
theorem mul (x y : Q) : spin (x*y) = spin x * spin y := by
  ext i j
  all_goals fin_cases i <;> fin_cases j <;>
    apply Complex.ext <;> simp [spin, coord, Matrix.mul_apply, Fin.sum_univ_two] <;> ring
theorem inj : Function.Injective spin := by
  intro x y h
  have a := congrArg (fun M => M 0 0) h
  have b := congrArg (fun M => M 0 1) h
  simp [spin, coord, Complex.ext_iff] at a b
  apply Subtype.ext
  apply Quaternion.ext <;> first | exact a.1 | exact a.2 | exact b.1 | exact b.2
#print axioms mul
#print axioms inj
end YMSpinMap
open scoped Quaternion
open Metric
namespace YMSpinMap
theorem onto (A : Matrix (Fin 2) (Fin 2) ℂ) (hd : A.det = 1)
    (hu : A.conjTranspose = A⁻¹) : ∃ q : Q, spin q = A := by
  rw [Matrix.inv_def, hd, Ring.inverse_one, one_smul, Matrix.adjugate_fin_two] at hu
  have a := congrArg (fun M => M 0 0) hu
  have b := congrArg (fun M => M 1 0) hu
  simp at a b
  let q : ℍ := ⟨(A 0 0).re,(A 0 0).im,(A 0 1).re,(A 0 1).im⟩
  have hq : q ∈ sphere (0 : ℍ) 1 := by
    rw [mem_sphere_zero_iff_norm]
    have hn := Quaternion.normSq_eq_norm_mul_self q
    rw [Quaternion.normSq_def'] at hn
    have hr := congrArg Complex.re hd
    rw [Matrix.det_fin_two, ← a, show A 1 0 = -(starRingEnd ℂ) (A 0 1) by rw [b,neg_neg]] at hr
    simp [q] at hn hr
    nlinarith [norm_nonneg q]
  refine ⟨⟨q,hq⟩, ?_⟩
  ext i j
  all_goals fin_cases i <;> fin_cases j <;> apply Complex.ext <;> simp [spin,coord,q,← a,show A 1 0 = -(starRingEnd ℂ) (A 0 1) by rw [b,neg_neg]]
#print axioms onto
end YMSpinMap
