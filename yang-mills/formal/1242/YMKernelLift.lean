import YMImage
import YMGaugeLift
open Function MeasureTheory YMImage
namespace YMKernelLift
variable {I X : Type} [DecidableEq I] [Fintype I] [TopologicalSpace X]
theorem lift (b : I → X) (r : I → Obs I X) (hr : ∀ i, Continuous (r i))
    (compat : ∀ i j, reset b i (reset b j (r j)) = reset b j (reset b i (r i))) :
    ∃ f : Obs I X, Continuous f ∧ ∀ i x u,
      f (update x i u) - f x = r i (update x i u) - r i x := by
  have hc (i : I) (g : Obs I X) (hg : Continuous g) : Continuous (reset b i g) := by
    refine hg.sub (hg.comp (f := fun x : I → X => update x i (b i : X)) ?_)
    apply continuous_pi
    intro j
    by_cases h : j = i
    · subst j
      simp only [update_self]
      exact continuous_const
    · simp only [update_of_ne h]
      exact continuous_apply _
  have idem (i : I) (g : Obs I X) : reset b i (reset b i g) = reset b i g := by
    ext x
    simp [reset]
  have aux (s : Finset I) : ∃ f : Obs I X, Continuous f ∧
      ∀ i ∈ s, reset b i f = reset b i (r i) := by
    induction s using Finset.induction_on with
    | empty => exact ⟨0, continuous_const, by simp⟩
    | @insert i s _ ih =>
      obtain ⟨f,hf,h⟩ := ih
      refine ⟨f + (reset b i (r i) - reset b i f), hf.add ((hc i _ (hr i)).sub (hc i _ hf)), ?_⟩
      intro j hj
      rw [map_add, map_sub]
      rcases Finset.mem_insert.mp hj with rfl | hj
      · rw [idem, idem, add_comm, sub_add_cancel]
      · rw [commute b j i f, h j hj, compat j i, sub_self, add_zero]
  obtain ⟨f,hf,h⟩ := aux Finset.univ
  refine ⟨f,hf,?_⟩
  intro i x u
  have a := congrFun (h i (Finset.mem_univ i)) x
  have c := congrFun (h i (Finset.mem_univ i)) (update x i u)
  simp [reset] at a c
  linarith
#print axioms lift
theorem physical {V : Type} [Group X] [IsTopologicalGroup X] [CompactSpace X]
    [MeasurableSpace X] [BorelSpace X] [SecondCountableTopology X]
    (src dst : I → V) (b : I → X) (K : I → (I → X) → Measure X)
    (prob : ∀ i x, IsProbabilityMeasure (K i x))
    (r : I → Obs I X) (hr : ∀ i, Continuous (r i))
    (compat : ∀ i j, reset b i (reset b j (r j)) = reset b j (reset b i (r i)))
    (center : ∀ i x, (∫ u, r i (update x i u) ∂K i x) = 0)
    (gauge : ∀ (g : V → X) i x u, r i (YMGauge.gauge src dst g (update x i u)) -
      r i (YMGauge.gauge src dst g x) = r i (update x i u) - r i x) :
    ∃ f : Obs I X, Continuous f ∧ (∀ g x, f (YMGauge.gauge src dst g x) = f x) ∧
      ∀ i x, f x - (∫ u, f (update x i u) ∂K i x) = r i x := by
  obtain ⟨f,hf,hl⟩ := lift b r hr compat
  refine ⟨f,hf,fun g => YMGaugeLift.gauge f r src dst g hf hl (gauge g),?_⟩
  intro i x
  letI := prob i x
  have eq : (fun u => f (update x i u)) =
      fun u => r i (update x i u) + (f x - r i x) := by
    funext u
    linarith [hl i x u]
  have hc : Continuous (fun u : X => update x i u) := by
    apply continuous_pi
    intro j
    by_cases h : j = i
    · subst j
      simp only [update_self]
      exact continuous_id
    · simp only [update_of_ne h]
      exact continuous_const
  have hi : Integrable (fun u => r i (update x i u)) (K i x) :=
    ((hr i).comp hc).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  rw [eq, integral_add hi (integrable_const _), center, integral_const, probReal_univ, one_smul]
  ring
#print axioms physical
end YMKernelLift
