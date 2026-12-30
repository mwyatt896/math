import Physical1344
import Mathlib.MeasureTheory.Integral.Prod
set_option autoImplicit false
noncomputable section
open YangMills YangMills.Reconstruction MeasureTheory Filter
open scoped Topology InnerProductSpace
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g)

theorem spectralSwap1356 (ν : Measure Spacetime) [IsFiniteMeasure ν]
    (e : Spacetime) (K : ℝ → ℝ) (hK : Integrable K) :
    (∫ s : ℝ, K s • charFun ν (s • e)) =
    ∫ p, (∫ s : ℝ, K s • Complex.exp ((inner ℝ p (s • e) : ℂ) * Complex.I)) ∂ν := by
  simp only [charFun_apply, ← integral_smul]
  apply integral_integral_swap
  have hc : Continuous (fun x : ℝ × Spacetime =>
      Complex.exp ((inner ℝ x.2 (x.1 • e) : ℂ) * Complex.I)) := by fun_prop
  refine (hK.comp_fst ν).mono ((hK.comp_fst ν).aestronglyMeasurable.smul
    hc.aestronglyMeasurable) ?_
  exact Eventually.of_forall fun x => by
    simp [Function.uncurry, Complex.norm_exp]

theorem spectralIntegral1356 (w : A.Word) (e : Spacetime) (K : ℝ → ℝ)
    (hK : Integrable K) :
    Continuous (fun x => ∫ p, (∫ s : ℝ, K s •
      Complex.exp ((inner ℝ p (s • e) : ℂ) * Complex.I))
      ∂(A.measure x).diagonal (A.word w x)) := by
  apply (A.boundaryIntegral1344 w e K hK).congr
  intro x
  letI := (A.measure x).finite (A.word w x)
  exact spectralSwap1356 _ e K hK

#print axioms spectralSwap1356
#print axioms spectralIntegral1356
end WyattYM.Selection
