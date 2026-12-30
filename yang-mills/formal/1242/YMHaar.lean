import Mathlib.MeasureTheory.Measure.Haar.Basic
open MeasureTheory TopologicalSpace
noncomputable section
namespace YMHaar
variable (G : Type) [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [T2Space G] [CompactSpace G] [MeasurableSpace G] [BorelSpace G]

def whole : PositiveCompacts G :=
  ⟨⟨Set.univ, isCompact_univ⟩, by simp⟩

def normalized : Measure G := Measure.haarMeasure (whole G)

instance probability : IsProbabilityMeasure (normalized G) :=
  ⟨Measure.haarMeasure_self (K₀ := whole G)⟩

instance haar : Measure.IsHaarMeasure (normalized G) := by
  unfold normalized
  infer_instance

#print axioms probability
#print axioms haar
end YMHaar
