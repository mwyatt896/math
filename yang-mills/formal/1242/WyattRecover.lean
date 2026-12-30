import Mathlib.Analysis.InnerProductSpace.LaxMilgram
import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! Reconstruction of a centered physical Hilbert subspace from color residuals.
The synthesized vector need not be in the physical subspace of the measurement
space. Its adjoint takes measurements back to the physical source. -/
open scoped RealInnerProductSpace
open Finset
noncomputable section
namespace WyattRecover
variable {E F C : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [NormedAddCommGroup F] [InnerProductSpace ℝ F] [Fintype C]

def energy (y : C → F) : ℝ := ∑ c, ‖y c‖^2

theorem cauchy (y z : C → F) :
    (∑ c, ⟪y c,z c⟫)^2 ≤ energy y * energy z := by
  have h : |∑ c, ⟪y c,z c⟫| ≤ ∑ c, ‖y c‖ * ‖z c‖ :=
    (abs_sum_le_sum_abs _ _).trans (sum_le_sum (fun c _ => abs_real_inner_le_norm _ _))
  have q := pow_le_pow_left₀ (abs_nonneg _) h 2
  rw [sq_abs] at q
  exact q.trans (sum_mul_sq_le_sq_mul_sq _ (fun c => ‖y c‖) (fun c => ‖z c‖))

omit [InnerProductSpace ℝ E] in
theorem cost {x : E} {y z : C → F} {m B : ℝ} (hm : 0 < m) (hB : 0 ≤ B)
    (response : m * ‖x‖^2 ≤ ∑ c, ⟪y c,z c⟫)
    (gram : energy z ≤ B * ‖x‖^2) :
    m^2 * ‖x‖^2 ≤ B * energy y := by
  have top := (pow_le_pow_left₀ (by positivity) response 2).trans
    ((cauchy y z).trans (mul_le_mul_of_nonneg_left gram
      (show 0 ≤ energy y from sum_nonneg fun _ _ => sq_nonneg _)))
  by_cases hx : x = 0
  · simp [hx]
    exact mul_nonneg (by assumption) (sum_nonneg fun _ _ => sq_nonneg _)
  apply (mul_le_mul_iff_left₀ (show 0 < ‖x‖^2 by positivity)).mp
  linarith only [top]

variable [CompleteSpace E] [CompleteSpace F]

def synthesis (W : C → E →L[ℝ] F) : (C → F) →L[ℝ] E :=
  ∑ c, (W c).adjoint.comp (ContinuousLinearMap.proj c)

theorem pairing (W : C → E →L[ℝ] F) (y : C → F) (x : E) :
    ⟪synthesis W y,x⟫ = ∑ c, ⟪y c,W c x⟫ := by
  unfold synthesis
  rw [_root_.sum_apply, sum_inner]
  exact sum_congr rfl fun c _ => (W c).adjoint_inner_left x (y c)

/-- The decoder is linear on all tuples including inconsistent measurements.
The estimate for arbitrary data also bounds the error under additive noise. -/
theorem decoder (R : E →L[ℝ] (C → F)) (W : C → E →L[ℝ] F)
    {m B : ℝ} (hm : 0 < m) (hB : 0 ≤ B)
    (response : ∀ x, m * ‖x‖^2 ≤ ∑ c, ⟪R x c,W c x⟫)
    (gram : ∀ x, energy (fun c => W c x) ≤ B * ‖x‖^2) :
    ∃ D : (C → F) →L[ℝ] E, (∀ x, D (R x) = x) ∧
      ∀ y, m^2 * ‖D y‖^2 ≤ B * energy y := by
  let S := synthesis W
  let A := S.comp R
  let L : E →L[ℝ] E →L[ℝ] ℝ := (innerSL ℝ).comp A
  have coerc : IsCoercive L := by
    refine ⟨m,hm,fun x => ?_⟩
    change m * ‖x‖ * ‖x‖ ≤ ⟪synthesis W (R x),x⟫
    rw [pairing,mul_assoc,← sq]
    exact response x
  let V := coerc.continuousLinearEquivOfBilin
  have hV (x : E) : A x = V x :=
    coerc.unique_continuousLinearEquivOfBilin (fun _ => rfl)
  let D := V.symm.toContinuousLinearMap.comp S
  refine ⟨D,?_,?_⟩
  · intro x
    change V.symm (A x) = x
    rw [hV,V.symm_apply_apply]
  · intro y
    have h : S y = A (D y) := by rw [hV]; exact (V.apply_symm_apply _).symm
    have b := response (D y)
    rw [← pairing] at b
    change m * ‖D y‖^2 ≤ ⟪A (D y),D y⟫ at b
    rw [← h] at b
    exact cost hm hB (b.trans_eq (pairing W y (D y))) (gram (D y))

#print axioms cauchy
#print axioms cost
#print axioms pairing
#print axioms decoder
end WyattRecover
