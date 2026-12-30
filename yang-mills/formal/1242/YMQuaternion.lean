import YMHaar
import HaarBackfill
open MeasureTheory
namespace YMQuaternion
variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [CompactSpace G] [MeasurableSpace G] [BorelSpace G]

theorem translated (a : G) (f : G → ℝ) (hf : Continuous f) :
    (∫ x, f (a*x) ∂YMHaar.normalized G) = ∫ x, f x ∂YMHaar.normalized G := by
  have h := measurePreserving_mul_left (YMHaar.normalized G) a
  exact (integral_map h.measurable.aemeasurable hf.aestronglyMeasurable).symm.trans
    (by rw [h.map_eq])

/-- Includes a central involution. Only oddness under translation is needed. -/
theorem odd (a : G) (f : G → ℝ) (hf : Continuous f) (ho : ∀ x, f (a*x) = -f x) :
    (∫ x, f x ∂YMHaar.normalized G) = 0 := by
  have h := translated a f hf
  simp_rw [ho, integral_neg] at h
  linarith

/-- The four unit coordinates are translated copies of coordinate zero
    up to sign. The translation hypothesis is stated after squaring. -/
theorem quarter (q : Fin 4 → G → ℝ) (hc : ∀ i, Continuous (q i))
    (unit : ∀ x, ∑ i, (q i x)^2 = 1)
    (perm : ∀ i, ∃ a : G, ∀ x, (q 0 (a*x))^2 = (q i x)^2) :
    (∫ x, (q 0 x)^2 ∂YMHaar.normalized G) = 1/4 := by
  have hi (i : Fin 4) : Integrable (fun x => (q i x)^2) (YMHaar.normalized G) :=
    ((hc i).pow 2).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have he (i : Fin 4) : (∫ x, (q i x)^2 ∂YMHaar.normalized G) =
      ∫ x, (q 0 x)^2 ∂YMHaar.normalized G := by
    obtain ⟨a, ha⟩ := perm i
    simp_rw [← ha]
    exact translated a _ ((hc 0).pow 2)
  have ht : (∫ x, ∑ i, (q i x)^2 ∂YMHaar.normalized G) = 1 := by
    simp [unit]
  rw [integral_finsetSum _ (fun i _ => hi i)] at ht
  simp_rw [he] at ht
  simp at ht
  linarith

#print axioms translated
#print axioms odd
#print axioms quarter
end YMQuaternion
