import YMHaar
open MeasureTheory
namespace YMHaarShift
variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [CompactSpace G] [MeasurableSpace G] [BorelSpace G]
  [SecondCountableTopology G]

theorem right (b : G) :
    MeasurePreserving (fun x => x*b) (YMHaar.normalized G) (YMHaar.normalized G) := by
  refine ⟨measurable_mul_const b, ?_⟩
  symm
  apply (Measure.haarMeasure_eq_iff (YMHaar.whole G) _).mpr
  change (Measure.map (fun x => x*b) (YMHaar.normalized G)) Set.univ = 1
  rw [Measure.map_apply (measurable_mul_const b) MeasurableSet.univ,
    Set.preimage_univ, measure_univ]

theorem shift {E : Type} [Fintype E] (a b : E → G) :
    MeasurePreserving (fun U : E → G => fun e => a e * U e * b e)
      (YMHaar.normalized (E → G)) (YMHaar.normalized (E → G)) :=
  (right b).comp (measurePreserving_mul_left (YMHaar.normalized (E → G)) a)

#print axioms right
#print axioms shift
end YMHaarShift
