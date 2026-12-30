import YMKernelLift
open Function MeasureTheory YMImage
namespace YMExact
variable {I X V : Type} [DecidableEq I] [Fintype I] [Group X] [TopologicalSpace X]
  [IsTopologicalGroup X] [CompactSpace X] [MeasurableSpace X] [BorelSpace X]
  [SecondCountableTopology X]
theorem iff_lift (src dst : I → V) (b : I → X) (K : I → (I → X) → Measure X)
    (prob : ∀ i x, IsProbabilityMeasure (K i x))
    (blind : ∀ i x u, K i (update x i u) = K i x)
    (r : I → Obs I X) (hr : ∀ i, Continuous (r i)) :
    (∃ f : Obs I X, Continuous f ∧ (∀ g x, f (YMGauge.gauge src dst g x) = f x) ∧
      ∀ i x, f x - (∫ u, f (update x i u) ∂K i x) = r i x) ↔
    (∀ i j, reset b i (reset b j (r j)) = reset b j (reset b i (r i))) ∧
    (∀ i x, (∫ u, r i (update x i u) ∂K i x) = 0) ∧
    (∀ (g : V → X) i x u, r i (YMGauge.gauge src dst g (update x i u)) -
      r i (YMGauge.gauge src dst g x) = r i (update x i u) - r i x) := by
  constructor
  · rintro ⟨f,hf,hg,h⟩
    have diff (i : I) x u : r i (update x i u) - r i x = f (update x i u) - f x := by
      rw [← h, ← h, blind]
      simp only [update_idem]
      ring
    have eq (i : I) : reset b i (r i) = reset b i f := by
      ext x
      change r i x - r i (update x i (b i)) = f x - f (update x i (b i))
      linarith [diff i x (b i)]
    refine ⟨fun i j => by rw [eq, eq, commute], ?_, ?_⟩
    · intro i x
      letI := prob i x
      have hc : Continuous (fun u : X => update x i u) := by
        apply continuous_pi
        intro j
        by_cases hj : j = i
        · subst j
          simp only [update_self]
          exact continuous_id
        · simp only [update_of_ne hj]
          exact continuous_const
      have hi : Integrable (fun u => f (update x i u)) (K i x) :=
        (hf.comp hc).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
      simp_rw [← h i, blind, update_idem]
      rw [integral_sub hi (integrable_const _), integral_const, probReal_univ, one_smul, sub_self]
    · intro g i x u
      have hu : YMGauge.gauge src dst g (update x i u) =
          update (YMGauge.gauge src dst g x) i (g (src i)*u*(g (dst i))⁻¹) := by
        funext j
        by_cases hj : j = i <;> simp [YMGauge.gauge,hj]
      rw [hu, diff, ← hu, hg, hg, diff]
  · rintro ⟨a,c,d⟩
    exact YMKernelLift.physical src dst b K prob r hr a c d
#print axioms iff_lift
end YMExact
