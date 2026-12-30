import YMHaar
import Mathlib.MeasureTheory.Measure.Haar.Unique
open MeasureTheory
namespace YMProduct
variable {G H K : Type}
  [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
  [MeasurableSpace G] [BorelSpace G]
  [Group H] [TopologicalSpace H] [IsTopologicalGroup H] [CompactSpace H]
  [MeasurableSpace H] [BorelSpace H]
  [Group K] [TopologicalSpace K] [IsTopologicalGroup K] [CompactSpace K]
  [MeasurableSpace K] [BorelSpace K] [SecondCountableTopology K]

theorem split (e : G ≃* H × K) (he : Continuous e) :
    MeasurePreserving e (YMHaar.normalized G)
      ((YMHaar.normalized H).prod (YMHaar.normalized K)) :=
  MonoidHom.measurePreserving (f := e.toMonoidHom)
    he e.surjective (by rw [measure_univ, measure_univ])

#print axioms split
end YMProduct
