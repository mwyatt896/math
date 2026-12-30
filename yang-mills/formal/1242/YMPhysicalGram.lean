import YMEntries
import YMGram
import YMCov
open MeasureTheory YMEntries
noncomputable section
namespace YMPhysicalGram
theorem realTrace (A : Mat) (hd : A.det = 1) (hu : A.conjTranspose = A⁻¹) :
    A.trace.im = 0 := by
  have h := congrArg (fun B : Mat => B.trace.im) hu
  rw [Matrix.inv_def, hd, Ring.inverse_one, one_smul, Matrix.adjugate_fin_two] at h
  simp [Matrix.trace_fin_two] at h ⊢
  linarith
variable {X I : Type} [Fintype I] [TopologicalSpace X] [CompactSpace X]
  [MeasurableSpace X] [BorelSpace X] (μ : Measure X) [IsProbabilityMeasure μ]
  (U : I → X → Mat)
def gram (i j : I) : ℝ :=
  (∫ x, (reading (U i x * U j x) + reading (U i x * (U j x)⁻¹))/2 ∂μ) -
    (∫ x, reading (U i x) ∂μ)*(∫ x, reading (U j x) ∂μ)
omit [Fintype I] in
theorem centered (hd : ∀ i x, (U i x).det = 1)
    (hu : ∀ i x, (U i x).conjTranspose = (U i x)⁻¹)
    (hc : ∀ i, Continuous (fun x => reading (U i x))) (i j : I) :
    gram μ U i j = ∫ x, YMCov.center μ (fun y => reading (U i y)) x *
      YMCov.center μ (fun y => reading (U j y)) x ∂μ := by
  rw [YMCov.centeredProduct μ _ _ (hc i) (hc j)]
  unfold gram
  congr 1
  apply integral_congr_ae
  filter_upwards with x
  exact (entry _ _ (hd j x) (realTrace _ (hd i x) (hu i x))).symm
theorem psd (hd : ∀ i x, (U i x).det = 1)
    (hu : ∀ i x, (U i x).conjTranspose = (U i x)⁻¹)
    (hc : ∀ i, Continuous (fun x => reading (U i x))) (c : I → ℝ) :
    0 ≤ ∑ i, ∑ j, c i * c j * gram μ U i j := by
  simp_rw [centered μ U hd hu hc]
  exact YMGram.psd μ (fun i => YMCov.center μ (fun y => reading (U i y)))
    (fun i => (hc i).sub continuous_const) c
#print axioms realTrace
#print axioms centered
#print axioms psd
end YMPhysicalGram
