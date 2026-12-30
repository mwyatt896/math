import HaarBackfill
import Mathlib.Tactic.Ring
open MeasureTheory
namespace YMGram
variable {X ι : Type*} [Fintype ι] [TopologicalSpace X] [CompactSpace X]
  [MeasurableSpace X] [BorelSpace X] (μ : Measure X) [IsProbabilityMeasure μ]
  (F : ι → X → ℝ) (hF : ∀ i, Continuous (F i)) (c : ι → ℝ)

include hF in
theorem quadratic :
    (∑ i, ∑ j, c i * c j * (∫ x, F i x * F j x ∂μ)) =
      ∫ x, (∑ i, c i * F i x)^2 ∂μ := by
  let A := fun i j x => c i * c j * (F i x * F j x)
  have hi (i j : ι) : Integrable (A i j) μ :=
    (continuous_const.mul ((hF i).mul (hF j))).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)
  have hex (x : X) : (∑ i, c i * F i x)^2 = ∑ i, ∑ j, A i j x := by
    rw [sq, Finset.sum_mul]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    unfold A
    ring
  simp_rw [hex]
  rw [integral_finsetSum _ (fun i _ => integrable_finsetSum _ (fun j _ => hi i j))]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [integral_finsetSum _ (fun j _ => hi i j)]
  refine Finset.sum_congr rfl fun j _ => ?_
  exact (integral_const_mul _ _).symm

include hF in
theorem psd :
    0 ≤ ∑ i, ∑ j, c i * c j * (∫ x, F i x * F j x ∂μ) := by
  rw [quadratic μ F hF c]
  exact integral_nonneg fun _ => sq_nonneg _

#print axioms quadratic
#print axioms psd
end YMGram
