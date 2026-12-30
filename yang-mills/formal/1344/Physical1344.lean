import Physical1332
import Mathlib.MeasureTheory.Measure.CharacteristicFunction.TaylorExpansion
set_option autoImplicit false
noncomputable section
open YangMills YangMills.Reconstruction MeasureTheory Filter
open scoped Topology InnerProductSpace
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g)

theorem boundaryIntegral1344 (w : A.Word) (e : Spacetime) (K : ℝ → ℝ)
    (hK : Integrable K) :
    Continuous (fun x => ∫ s : ℝ, K s •
      charFun ((A.measure x).diagonal (A.word w x)) (s • e)) := by
  let ν := fun x => (A.measure x).diagonal (A.word w x)
  let m := fun x => (ν x).real Set.univ
  have hm : Continuous m := by
    apply (Complex.continuous_re.comp (A.charCont1332 w 0)).congr
    intro x
    simp [ν,m]
  apply continuous_iff_continuousAt.mpr
  intro x
  refine continuousAt_of_dominated ?_ ?_ (hK.norm.mul_const (m x + 1)) ?_
  · refine Eventually.of_forall fun y => ?_
    letI : IsFiniteMeasure (ν y) := (A.measure y).finite _
    have hc : Continuous (charFun (ν y)) := continuous_charFun
    exact hK.aestronglyMeasurable.smul
      (hc.comp (continuous_id.smul continuous_const)).aestronglyMeasurable
  · filter_upwards [hm.continuousAt.eventually (gt_mem_nhds (show m x < m x + 1 by linarith))] with y hy
    refine Eventually.of_forall fun s => ?_
    rw [norm_smul]
    exact mul_le_mul_of_nonneg_left ((norm_charFun_le (μ := ν y) _).trans
      (le_of_lt (show m y < m x + 1 from hy))) (norm_nonneg _)
  · exact Eventually.of_forall fun s => ((continuous_const (y := K s)).smul
      (A.charCont1332 w (s • e))).continuousAt

#print axioms boundaryIntegral1344
end WyattYM.Selection
