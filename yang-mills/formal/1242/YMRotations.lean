import YMQuaternion
import Mathlib.Analysis.Quaternion
import Mathlib.Analysis.Normed.Field.UnitBall
import Mathlib.Tactic.FinCases
open MeasureTheory Metric
open scoped Quaternion
noncomputable section
namespace YMRotations
abbrev Q := ↥(sphere (0 : ℍ) 1)
local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)

def coord (i : Fin 4) (x : Q) : ℝ :=
  ![x.val.re, x.val.imI, x.val.imJ, x.val.imK] i

theorem continuous_coord (i : Fin 4) : Continuous (coord i) := by
  fin_cases i
  · exact Quaternion.continuous_re.comp continuous_subtype_val
  · exact Quaternion.continuous_imI.comp continuous_subtype_val
  · exact Quaternion.continuous_imJ.comp continuous_subtype_val
  · exact Quaternion.continuous_imK.comp continuous_subtype_val

theorem unit (x : Q) : ∑ i, (coord i x)^2 = 1 := by
  have hx : ‖x.val‖ = 1 := mem_sphere_zero_iff_norm.mp x.property
  have h := Quaternion.normSq_eq_norm_mul_self x.val
  rw [hx, Quaternion.normSq_def'] at h
  simp [Fin.sum_univ_succ, coord]
  nlinarith

def basis (i : Fin 4) : Q :=
  ⟨![⟨1,0,0,0⟩,⟨0,1,0,0⟩,⟨0,0,1,0⟩,⟨0,0,0,1⟩] i, by
    apply mem_sphere_zero_iff_norm.mpr
    generalize he : (![⟨1,0,0,0⟩,⟨0,1,0,0⟩,⟨0,0,1,0⟩,⟨0,0,0,1⟩] i : ℍ) = x
    have h := Quaternion.normSq_eq_norm_mul_self x
    have h1 : Quaternion.normSq x = 1 := by
      rw [← he, Quaternion.normSq_def']
      fin_cases i <;> simp
    nlinarith [norm_nonneg x]⟩

theorem perm (i : Fin 4) : ∃ a : Q, ∀ x : Q, (coord 0 (a*x))^2 = (coord i x)^2 := by
  refine ⟨basis i, fun x => ?_⟩
  change ((basis i).val * x.val).re ^ 2 = _
  rw [Quaternion.re_mul]
  fin_cases i <;> simp [basis, coord]

theorem quarter : (∫ x, (coord 0 x)^2 ∂YMHaar.normalized Q) = 1/4 :=
  YMQuaternion.quarter coord continuous_coord unit perm

theorem mean : (∫ x, coord 0 x ∂YMHaar.normalized Q) = 0 := by
  let a : Q := ⟨-1, mem_sphere_zero_iff_norm.mpr (by simp)⟩
  apply YMQuaternion.odd a _ (continuous_coord 0)
  intro x
  change ((-1 : ℍ)*x.val).re = -x.val.re
  simp

#print axioms mean
#print axioms continuous_coord
#print axioms unit
#print axioms perm
#print axioms quarter
end YMRotations
