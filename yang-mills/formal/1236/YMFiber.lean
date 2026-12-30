import YMSplit
import YMProduct
import YMSlice
open MeasureTheory
namespace YMFiber
variable {E G : Type} [DecidableEq E] [Fintype E] [Group G] [TopologicalSpace G]
  [IsTopologicalGroup G] [CompactSpace G] [MeasurableSpace G] [BorelSpace G]
  [SecondCountableTopology G]
theorem splitExpectation (i : E) (S f : (E → G) → ℝ) (hs : Continuous S) (hf : Continuous f) :
    let back := fun z : ({e : E // e ≠ i} → G) × G => (YMSplit.split G i).symm z.swap
    (∫ U, f U ∂YMMeasure.law (YMHaar.normalized (E → G)) S) =
    ∫ z, f (back z) ∂YMMeasure.law
      ((YMHaar.normalized ({e : E // e ≠ i} → G)).prod (YMHaar.normalized G)) (S ∘ back) := by
  intro back
  have hp := Measure.measurePreserving_swap.comp (YMProduct.split (YMSplit.split G i)
    (YMSplit.continuous_split G i))
  have hc : Continuous back := (YMSplit.continuous_split_symm G i).comp continuous_swap
  have eq (g : (E → G) → ℝ) (hg : Continuous g) :
      (∫ z, (g ∘ back) z ∂((YMHaar.normalized ({e : E // e ≠ i} → G)).prod
        (YMHaar.normalized G))) = ∫ U, g U ∂YMHaar.normalized (E → G) := by
    rw [← hp.map_eq, integral_map hp.measurable.aemeasurable (hg.comp hc).aestronglyMeasurable]
    simp [back]
  rw [YMLaw.integral_law _ S hs, YMLaw.integral_law _ _ (hs.comp hc)]
  exact congrArg₂ (· / ·) (eq _ (hf.mul hs.rexp)).symm (eq _ hs.rexp).symm
#print axioms splitExpectation
end YMFiber
