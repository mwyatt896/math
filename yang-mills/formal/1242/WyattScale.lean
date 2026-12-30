import WyattRun
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/- Eight spatial colors on the actual November cutoff sequence. Periods
are taken along the same refinement as every smeared correlation. -/
set_option autoImplicit false
noncomputable section
open YangMills YangMills.Wilson
namespace WyattYM.Scale
variable {g : GaugeGroup} (A : Selection g)

def width (N : ℕ) : ℕ := (A.C.denominator N).val
def periods (j : ℕ) : ℕ := (A.C.period (A.order j)).val
def side (N j : ℕ) : ℕ+ := A.C.period (A.order j) * A.C.denominator N
def factor (N : ℕ) := wilsonBlock A.C N

theorem positive (N : ℕ) : 0 < width A N := (A.C.denominator N).property
theorem periodPositive (j : ℕ) : 0 < periods A j := (A.C.period (A.order j)).property
theorem step (N : ℕ) : width A (N+1) = width A N * factor A N :=
  (Nat.mul_div_cancel' (A.trajectory.divides N)).symm

theorem oddFactor (N : ℕ) : Odd (factor A N) := A.trajectory.blockOdd N

theorem largeFactor (N : ℕ) : 3 ≤ factor A N := A.trajectory.blockLarge N

theorem growth (N : ℕ) : 3 * width A N ≤ width A (N+1) := by
  rw [step, mul_comm (width A N)]
  exact Nat.mul_le_mul_right _ (largeFactor A N)

theorem geometric (N : ℕ) : 3^N ≤ width A N := by
  induction N with
  | zero => exact positive A 0
  | succ N ih =>
    rw [pow_succ']
    exact (Nat.mul_le_mul_left 3 ih).trans (growth A N)

theorem widthLarge (N : ℕ) (hN : 0 < N) : 3 ≤ width A N := by
  obtain ⟨m,rfl⟩ := Nat.exists_eq_succ_of_ne_zero hN.ne'
  have h := positive A m
  exact (show 3 ≤ 3 * width A m by omega).trans (growth A m)

theorem oddWidth (N : ℕ) : Odd (width A N) := by
  induction N with
  | zero =>
    have hw : width A 0 = 1 := A.trajectory.denominatorZero
    rw [hw]; exact odd_one
  | succ N ih =>
    rw [step]
    exact ih.mul (oddFactor A N)

theorem spacing (N : ℕ) : A.C.mesh N * (width A N : ℝ) = 1 := by
  have h : 0 < (width A N : ℝ) := by exact_mod_cast positive A N
  exact inv_mul_cancel₀ h.ne'

theorem periodFour (j : ℕ) : 4 ∣ periods A j := A.trajectory.periodFour (A.order j)
theorem periodStrict : StrictMono (periods A) := A.C.periodStrict.comp A.strict

theorem dimensions (N j : ℕ) :
    (side A N j).val = periods A j * width A N := rfl

theorem fits (N j : ℕ) : 4*width A N ≤ (side A N j).val ∧
    2*width A N ∣ (side A N j).val := by
  rw [dimensions]
  exact ⟨Nat.mul_le_mul_right _ (Nat.le_of_dvd (periodPositive A j) (periodFour A j)),
    mul_dvd_mul (dvd_trans (by decide : 2 ∣ 4) (periodFour A j)) (dvd_refl _)⟩

theorem sideStep (N j : ℕ) :
    (side A (N+1) j).val = (side A N j).val * factor A N := by
  rw [dimensions,dimensions,step,mul_assoc]

theorem sidePhysical (N j : ℕ) :
    A.C.mesh N * ((side A N j).val : ℝ) = periods A j := by
  rw [dimensions, Nat.cast_mul, mul_left_comm, spacing, mul_one]

theorem refine (N M : ℕ) (h : N ≤ M) :
    ∃ r : ℕ, Odd r ∧ width A M = width A N * r := by
  induction M, h using Nat.le_induction with
  | base => exact ⟨1,odd_one,(mul_one _).symm⟩
  | succ m _ ih =>
    obtain ⟨r,hr,eq⟩ := ih
    exact ⟨r * factor A m,hr.mul (oddFactor A m),by rw [step,eq,mul_assoc]⟩

#print axioms positive
#print axioms periodPositive
#print axioms step
#print axioms oddFactor
#print axioms largeFactor
#print axioms growth
#print axioms geometric
#print axioms widthLarge
#print axioms oddWidth
#print axioms spacing
#print axioms periodFour
#print axioms periodStrict
#print axioms dimensions
#print axioms fits
#print axioms sideStep
#print axioms sidePhysical
#print axioms refine
end WyattYM.Scale
