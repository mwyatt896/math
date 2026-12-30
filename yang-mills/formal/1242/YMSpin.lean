import YMRotations
import Mathlib.LinearAlgebra.UnitaryGroup
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Data.Complex.Basic
import Mathlib.Tactic.Ring
open YMRotations
noncomputable section
namespace YMSpin

def spin (q : Q) : Matrix (Fin 2) (Fin 2) ℂ :=
  !![⟨coord 0 q, coord 1 q⟩, ⟨coord 2 q, coord 3 q⟩;
     ⟨-coord 2 q, coord 3 q⟩, ⟨coord 0 q, -coord 1 q⟩]

theorem det (q : Q) : (spin q).det = 1 := by
  have h := YMRotations.unit q
  simp [Fin.sum_univ_succ] at h
  rw [Matrix.det_fin_two]
  apply Complex.ext <;> simp [spin] <;> nlinarith

theorem trace (q : Q) : (spin q).trace = 2 * (coord 0 q : ℂ) := by
  apply Complex.ext <;> simp [Matrix.trace, Fin.sum_univ_succ, spin]
  ring

theorem halfTrace (q : Q) : (spin q).trace / 2 = (coord 0 q : ℂ) := by
  rw [trace]
  ring

theorem special (q : Q) : spin q ∈ Matrix.specialUnitaryGroup (Fin 2) ℂ := by
  refine Matrix.mem_specialUnitaryGroup_iff.mpr ⟨Matrix.mem_unitaryGroup_iff.mpr ?_, det q⟩
  have h := YMRotations.unit q
  simp [Fin.sum_univ_succ] at h
  rw [Matrix.star_eq_conjTranspose]
  ext i j
  apply Complex.ext
  all_goals fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply,
      Fin.sum_univ_succ, spin] <;> nlinarith

#print axioms det
#print axioms trace
#print axioms halfTrace
#print axioms special
end YMSpin
