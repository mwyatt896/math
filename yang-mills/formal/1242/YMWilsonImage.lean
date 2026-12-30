import YMExact
import YMColumn
open Function MeasureTheory YMImage
namespace YMExact
variable {I X V : Type} [DecidableEq I] [Fintype I] [Group X] [TopologicalSpace X]
  [IsTopologicalGroup X] [CompactSpace X] [MeasurableSpace X] [BorelSpace X]
  [SecondCountableTopology X]
theorem wilsonImage {P : Type} [Fintype P] (a b c d : P → I)
    (tr : X → ℝ) (ht : Continuous tr) (β : ℝ) (src dst : I → V) (base : I → X)
    (r : I → Obs I X) (hr : ∀ i, Continuous (r i)) :
    (∃ f : Obs I X, Continuous f ∧ (∀ g x, f (YMGauge.gauge src dst g x) = f x) ∧
      ∀ i x, f x - (∫ u, f (update x i u) ∂YMColumn.link a b c d tr β i x) = r i x) ↔
    (∀ i j, reset base i (reset base j (r j)) = reset base j (reset base i (r i))) ∧
    (∀ i x, (∫ u, r i (update x i u) ∂YMColumn.link a b c d tr β i x) = 0) ∧
    (∀ (g : V → X) i x u, r i (YMGauge.gauge src dst g (update x i u)) -
      r i (YMGauge.gauge src dst g x) = r i (update x i u) - r i x) := by
  apply iff_lift src dst base (YMColumn.link a b c d tr β) _ _ r hr
  · intro i x
    apply YMMeasure.probability
    have hc : Continuous (fun u : X => update x i u) := by
      apply continuous_pi
      intro j
      by_cases hj : j = i
      · subst j
        simp only [update_self]
        exact continuous_id
      · simp only [update_of_ne hj]
        exact continuous_const
    exact continuous_const.mul ((YMAction.continuous_action a b c d tr ht).comp hc)
  · intro i x u
    simp only [YMColumn.link, update_idem]
#print axioms wilsonImage
end YMExact
