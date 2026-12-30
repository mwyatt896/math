import Mathlib.Tactic.LinearCombination
import YMOrbit
import YMRadial
open MeasureTheory YMRotations YMOrbit
noncomputable section
namespace YMOrbitMoment
local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)
def moment (k : ℕ) := ∫ q, coord 0 q ^ k ∂μ
theorem sum3 (k : ℕ) (q : Q) :
    (∑ i : Fin 3, dF i (k+1) 0 q) =
    ((k:ℝ)+4) * coord 0 q ^ (k+2) - ((k:ℝ)+1) * coord 0 q ^ k := by
  have h := YMRotations.unit q
  simp [Fin.sum_univ_succ] at h
  simp [Fin.sum_univ_succ, dF, X, V, pow_succ]
  linear_combination -((k:ℝ)+1) * (coord 0 q)^k * h

theorem recurrence (k : ℕ) :
    ((k:ℝ)+4) * moment (k+2) = ((k:ℝ)+1) * moment k := by
  have hi (i : Fin 3) : Integrable (dF i (k+1) 0) μ :=
    ((continuousD i (k+1)).comp (show Continuous (fun q : Q => ((0:ℝ),q))
      from continuous_const.prodMk continuous_id)).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)
  have h : (∫ q, ∑ i : Fin 3, dF i (k+1) 0 q ∂μ) = 0 := by
    rw [integral_finsetSum _ (fun i _ => hi i)]
    simp [vanishes]
  have hp (n : ℕ) : Integrable (fun q => coord 0 q ^ n) μ :=
    ((continuous_coord 0).pow n).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  simp_rw [sum3] at h
  rw [integral_sub ((hp _).const_mul _) ((hp _).const_mul _),
      integral_const_mul, integral_const_mul] at h
  exact sub_eq_zero.mp h

theorem equal (n : ℕ) : moment n * YMRadial.moment 0 0 = YMRadial.moment 0 n := by
  induction n using Nat.twoStepInduction with
  | zero => simp [moment]
  | one =>
    have r := YMRadial.recurrence 0 0
    simp [moment, YMRotations.mean]
    norm_num at r
    linarith
  | more k ih _ =>
    have r := YMRadial.recurrence 0 (k+1)
    simp only [zero_mul, zero_add, Nat.cast_add, Nat.cast_one, Nat.add_sub_cancel] at r
    apply mul_left_cancel₀ (show (k:ℝ)+4 ≠ 0 by positivity)
    rw [← mul_assoc, recurrence, mul_assoc, ih]
    convert r using 1
    ring

#print axioms sum3
#print axioms recurrence
#print axioms equal
end YMOrbitMoment
