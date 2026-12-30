import YMSpanEnergy
import YMGlobal
open YMRotations MeasureTheory Metric Finset YMSpanEnergy
open scoped Quaternion
noncomputable section
namespace YMLiftCost
local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)
variable {L P : Type} [DecidableEq L] [Fintype P] [Fintype L]

/-- Bound the matrix sum on ordered pairs of distinct links by the
cofacial degree. Multiple cofacial occurrences are permitted. -/
theorem crossUpper (F : P → Finset L) (sz : ∀ p, (F p).card ≤ 4)
    (deg : ∀ j, (univ.filter fun p => j ∈ F p).card ≤ 6)
    (u : L → ℝ) (C : L → L → ℝ) (hu : ∀ i, 0 ≤ u i)
    (cs : ∀ i j, (C i j)^2 ≤ u i * u j)
    (far : ∀ i j, i ≠ j → (∀ p, i ∈ F p → j ∉ F p) → C i j = 0) :
    (∑ i, ∑ j ∈ univ.erase i, C i j) ≤ 18 * ∑ i, u i := by
  let m := fun i j => ((univ.filter fun p => i ∈ F p ∧ j ∈ F p).card : ℝ)
  have hs (i j : L) : m i j = m j i := by simp only [m, and_comm]
  have bound (i j : L) (hn : i ≠ j) : 2 * C i j ≤ m j i * u i + m i j * u j := by
    rw [hs j i,← mul_add]
    have h0 := add_nonneg (hu i) (hu j)
    by_cases h : ∃ p, i ∈ F p ∧ j ∈ F p
    · obtain ⟨p,hp⟩ := h
      have hp' : 0 < (univ.filter fun p => i ∈ F p ∧ j ∈ F p).card :=
        card_pos.mpr ⟨p,mem_filter.mpr ⟨mem_univ _, hp⟩⟩
      have h1 : 1 ≤ m i j := by
        unfold m
        exact_mod_cast Nat.succ_le_iff.mpr hp'
      refine le_trans ?_ (le_mul_of_one_le_left h0 h1)
      apply le_of_sq_le_sq _ h0
      nlinarith [cs i j, sq_nonneg (u i - u j)]
    · rw [far i j hn (fun p hi hj => h ⟨p, hi, hj⟩),mul_zero]
      exact mul_nonneg (Nat.cast_nonneg _) h0
  let t := fun i j => m j i * u i
  have row : (∑ i, ∑ j ∈ univ.erase i, t i j) ≤ 18 * ∑ i, u i := by
    rw [mul_sum]
    refine sum_le_sum fun i _ => ?_
    unfold t
    rw [← sum_mul]
    exact mul_le_mul_of_nonneg_right (YMIncidence.column F sz deg i) (hu i)
  have swap : (∑ i, ∑ j ∈ univ.erase i, t j i) = ∑ i, ∑ j ∈ univ.erase i, t i j := by
    have erased (g : L → ℝ) (i : L) : (∑ j ∈ univ.erase i, g j) =
        (∑ j, g j) - g i := eq_sub_of_add_eq (sum_erase_add _ g (mem_univ i))
    simp_rw [erased]
    rw [sum_sub_distrib, sum_sub_distrib, sum_comm]
  have h : 2 * (∑ i, ∑ j ∈ univ.erase i, C i j) ≤
      ∑ i, ∑ j ∈ univ.erase i, (t i j + t j i) := by
    rw [mul_sum]
    refine sum_le_sum fun i _ => ?_
    rw [mul_sum]
    exact sum_le_sum fun j hj => bound i j (mem_erase.mp hj).1.symm
  simp only [sum_add_distrib] at h
  rw [swap] at h
  linarith

variable (S : P → Square L) (β : ℝ)
local notation "A₀" => (fun p => Square.a (S p))
local notation "B₀" => (fun p => Square.b (S p))
local notation "C₀" => (fun p => Square.c (S p))
local notation "D₀" => (fun p => Square.d (S p))

/-- The upper estimate on the full linear span of action plaquettes
does not require separation or distinctness of supports. -/
theorem spanUpper (deg : ∀ j, (univ.filter fun p => j ∈ edges (S p)).card ≤ 6)
    (v : P → ℝ) :
    (∫ U, gen S β (loops S v) U ^ 2 ∂μ A₀ B₀ C₀ D₀ β) ≤
      19 * ∑ j, energy A₀ B₀ C₀ D₀ β j (loops S v) := by
  let M := μ A₀ B₀ C₀ D₀ β
  letI : IsProbabilityMeasure M :=
    YMMeasure.wilsonProbability A₀ B₀ C₀ D₀ _ (continuous_coord 0) β
  let f := loops S v
  let R := fun j => r A₀ B₀ C₀ D₀ β j f
  let u := fun j => energy A₀ B₀ C₀ D₀ β j f
  let C := fun i j => ∫ U, R i U * R j U ∂M
  have hf := loopsContinuous S v
  have hr (j : L) : Continuous (R j) := hf.sub (predict_cont _ _ _ _ _ j f hf)
  have h : (∑ i, ∑ j ∈ univ.erase i, C i j) ≤ 18 * ∑ i, u i := by
    refine crossUpper (fun p => edges (S p)) (fun p => (four _).le) deg u C
      (fun i => energy_nonneg _ _ _ _ _ i f) ?_ ?_
    · exact fun i j => YMMeasure.wilsonCS A₀ B₀ C₀ D₀ _ (continuous_coord 0) β
        (R i) (R j) (hr i) (hr j)
    · intro i j hn far
      exact linkOrth A₀ B₀ C₀ D₀ β j f (R i) hf (hr i) (spanBlind S β v i j hn far)
  change (∫ U, (∑ j, R j U)^2 ∂M) ≤ 19 * ∑ i, u i
  rw [YMGlobal.expansion M R hr univ]
  change (∑ i, u i) + (∑ i, ∑ j ∈ univ.erase i, C i j) ≤ 19 * ∑ i, u i
  linarith

#print axioms crossUpper
#print axioms spanUpper
end YMLiftCost
