import YMHaarShift
import YMMeasure
import YMGauge
open MeasureTheory TopologicalSpace
namespace YMGaugeLaw
theorem tilted {X : Type} [MeasurableSpace X] (μ : Measure X) (T : X → X)
    (h : MeasurePreserving T μ μ) (S : X → ℝ) (hs : Measurable S)
    (hi : ∀ x, S (T x) = S x) :
    MeasurePreserving T (YMMeasure.law μ S) (YMMeasure.law μ S) := by
  refine ⟨h.measurable, ?_⟩
  let w := fun x => ENNReal.ofReal (Real.exp (S x) / (∫ y, Real.exp (S y) ∂μ))
  have hw : Measurable w := (hs.exp.div_const _).ennreal_ofReal
  ext s hS
  rw [Measure.map_apply h.measurable hS, YMMeasure.law,
    withDensity_apply _ (h.measurable hS), withDensity_apply _ hS]
  have he := lintegral_map (hw.indicator hS) h.measurable (μ := μ)
  rw [h.map_eq, lintegral_indicator hS] at he
  rw [he, ← lintegral_indicator (h.measurable hS)]
  apply lintegral_congr
  intro x
  simp [Set.indicator, w, hi]
  rfl
#print axioms tilted
variable {V E P G : Type} [Fintype E] [Fintype P] [Group G] [TopologicalSpace G]
  [IsTopologicalGroup G] [CompactSpace G] [MeasurableSpace G] [BorelSpace G]
  [SecondCountableTopology G]
theorem wilson (src dst : E → V) (g : V → G) (a b c d : P → E)
    (face : ∀ p, YMGauge.Face src dst (a p) (b p) (c p) (d p))
    (tr : G → ℝ) (ht : Continuous tr) (hc : ∀ x y, tr (x*y*x⁻¹) = tr y) (β : ℝ) :
    MeasurePreserving (YMGauge.gauge src dst g) (YMMeasure.wilson a b c d tr β)
      (YMMeasure.wilson a b c d tr β) := by
  apply tilted
  · exact YMHaarShift.shift (fun e => g (src e)) (fun e => (g (dst e))⁻¹)
  · exact (continuous_const.mul (YMAction.continuous_action a b c d tr ht)).measurable
  · intro U
    exact congrArg (fun z => β * z) (YMGauge.action_invariant a b c d face g U tr hc)
#print axioms wilson
end YMGaugeLaw
