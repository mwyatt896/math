import YMSectorPower
import YMReconstructSpan
open scoped InnerProductSpace
open MeasureTheory
noncomputable section
namespace YMContinuumGap
variable {X W P : Type*} [TopologicalSpace X] [MeasurableSpace X] [MeasurableSpace P]
    (μ : Measure X) [Measure.IsOpenPosMeasure μ]
    {H : X → Type*} [∀ x, NormedAddCommGroup (H x)] [∀ x, InnerProductSpace ℂ (H x)]
    [∀ x, CompleteSpace (H x)]

/-- Link averaged dyadic tests of individual differences to exclusion for a
specified spectral resolution. Existence and identification are hypotheses. -/
theorem criterion (D : ∀ x, YMSectorPVM.Data P (H x))
    (cone : Set P) (hc : MeasurableSet cone) (pos : ∀ x, (D x).projection coneᶜ = 0)
    (energy : P → ℝ) (he : Measurable energy) (hp : ∀ p ∈ cone, 0 ≤ energy p)
    {h : ℝ} (hh : 0 < h) :
    ∃ S : ∀ x, H x →L[ℂ] H x, (∀ x, (S x).IsPositive) ∧
      (∀ x z, ‖S x z‖ ≤ ‖z‖) ∧
      (∀ x z (n : ℕ), (∫ p, Real.exp (-h * energy p)^n ∂(D x).diagonal z) =
          (⟪((S x)^n) z,z⟫_ℂ).re) ∧
      ∀ q : ℝ, 0 < q → q < 1 → ∀ word : W → ∀ x, H x,
      (∀ w, YMReconstruct.WordBounds μ S q (fun y => word w y - S y (word w y))) →
      ∀ x, Dense (Submodule.span ℂ (Set.range (fun w => word w x)) : Set (H x)) →
       0 < -Real.log q / h ∧
         (D x).projection {p | energy p ∈ Set.Ioo 0 (-Real.log q / h)} = 0 := by
  have hn := fun x => YMSectorPVM.support (D x) cone hc (pos x) energy hp
  choose S spos contr law using fun x => YMSectorPower.times (D x) hh energy he (hn x)
  refine ⟨S, spos, contr, law, ?_⟩
  intro q hq bound word tests x span
  refine ⟨div_pos (neg_pos.mpr (Real.log_neg hq bound)) hh, ?_⟩
  apply YMSectorPVM.exclusion (D x) hh hq
    (YMReconstruct.generators S spos hq word tests x span) energy he (hn x)
  intro z
  simpa only [pow_one] using law x z 1

#print axioms criterion
end YMContinuumGap
