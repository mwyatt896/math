import YMFaceData
import YMWitnessSpan
open YMLiftCost YMRotations MeasureTheory Finset Metric YMFaceData
open scoped Quaternion
noncomputable section
namespace YMFaceUpper
local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)
variable {L P : Type} [DecidableEq L] [Fintype L] [Fintype P]
    (S : P → Square L) (β : ℝ) (F : Data S)
local notation "A₀" => (fun p => Square.a (S p))
local notation "B₀" => (fun p => Square.b (S p))
local notation "C₀" => (fun p => Square.c (S p))
local notation "D₀" => (fun p => Square.d (S p))

def part (s : Finset P) (U : L → Q) : ℝ := ∑ i ∈ s, F.val i U

omit [Fintype L] [Fintype P] in
theorem partCont (s : Finset P) : Continuous (part S F s) :=
  continuous_finsetSum _ fun i _ => F.cont i

theorem cut (j : L) :
    energy A₀ B₀ C₀ D₀ β j (total S F) =
    energy A₀ B₀ C₀ D₀ β j (part S F (YMWitnessSpan.active S j)) := by
  let s := univ.filter fun i : P => j ∉ edges (S i)
  have hadd : total S F = part S F (YMWitnessSpan.active S j) + part S F s := by
    funext U
    exact (sum_filter_add_sum_filter_not _ (fun i => j ∈ edges (S i))
      (fun i => F.val i U)).symm
  rw [hadd]
  apply energyBlind _ _ _ _ _ j _ _ (partCont _ _ _) (partCont _ _ _)
  intro U u
  exact sum_congr rfl fun i hi => F.blind i j (mem_filter.mp hi).2 U u

theorem partBound (s : Finset P) :
    (∫ U, part S F s U ^ 2 ∂μ A₀ B₀ C₀ D₀ β) ≤ (s.card : ℝ) *
      ∑ i ∈ s, (∫ U, F.val i U ^ 2 ∂μ A₀ B₀ C₀ D₀ β) := by
  letI : IsProbabilityMeasure (μ A₀ B₀ C₀ D₀ β) :=
    YMMeasure.wilsonProbability A₀ B₀ C₀ D₀ _ (continuous_coord 0) β
  have hi (i : P) : Integrable (fun U => F.val i U ^ 2)
      (μ A₀ B₀ C₀ D₀ β) := YMReference.ic _ ((F.cont i).pow 2)
  calc
    _ ≤ ∫ U, (s.card : ℝ) * ∑ i ∈ s, F.val i U ^ 2 ∂μ A₀ B₀ C₀ D₀ β := by
      refine integral_mono (YMReference.ic _ ((partCont S F s).pow 2))
        ((integrable_finsetSum _ (fun i _ => hi i)).const_mul _) ?_
      intro U
      simpa [part] using
        (Finset.sum_mul_sq_le_sq_mul_sq s (fun _ => (1:ℝ)) (fun i => F.val i U))
    _ = _ := by rw [integral_const_mul,integral_finsetSum _ (fun i _ => hi i)]

theorem totalUpper (deg : ∀ j : L, (YMWitnessSpan.active S j).card ≤ 6) :
    (∑ j, energy A₀ B₀ C₀ D₀ β j (total S F)) ≤
    24 * ∑ i, (∫ U, F.val i U ^ 2 ∂μ A₀ B₀ C₀ D₀ β) := by
  let g := fun i => ∫ U, F.val i U ^ 2 ∂μ A₀ B₀ C₀ D₀ β
  have hg (i : P) : 0 ≤ g i := integral_nonneg fun _ => sq_nonneg _
  calc
    _ ≤ ∑ j : L, ∑ i : P,
        if j ∈ edges (S i) then ((YMWitnessSpan.active S j).card : ℝ) * g i else 0 := by
      refine sum_le_sum fun j _ => ?_
      rw [← Finset.sum_filter, ← Finset.mul_sum, cut]
      exact (energyUpper _ _ _ _ _ _ _ (partCont _ _ _)).trans
        (partBound S β F (YMWitnessSpan.active S j))
    _ = ∑ i : P, (↑(∑ j ∈ edges (S i), (YMWitnessSpan.active S j).card) : ℝ) * g i := by
      rw [Finset.sum_comm]
      refine sum_congr rfl fun i _ => ?_
      rw [← Finset.sum_filter, Nat.cast_sum, Finset.sum_mul]
      simp
    _ ≤ _ := by
      rw [Finset.mul_sum]
      refine sum_le_sum fun i _ => mul_le_mul_of_nonneg_right ?_ (hg i)
      exact_mod_cast YMWitnessSpan.cap S deg i

#print axioms totalUpper
#print axioms cut
#print axioms partCont
#print axioms partBound
end YMFaceUpper
