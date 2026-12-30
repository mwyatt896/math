import YMWitness18Private
import YMWitness18Response
import YMReferenceLink
open YMFlip YMLiftCost YMRotations MeasureTheory Finset Metric
open scoped Quaternion
noncomputable section
namespace YMWitness18
set_option maxHeartbeats 2500000
set_option maxRecDepth 8000
local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)

def degree (j : Link) : ℕ :=
  (neighbors.map fun i => if j ∈ boundary i then (1:ℕ) else 0).sum

theorem chargeNine : ∀ i ∈ neighbors, degree (a i) + degree (b i) + degree (c i) +
    degree (d i) ≤ 9 := by decide +kernel

variable {L P : Type} [DecidableEq L] [Fintype L] [Fintype P]
    (e : E ↪ L) (A B C D : P → L) (β : ℝ)

def active (j : L) := univ.filter fun i : I => j ∈ edges (embedded e i)

omit [Fintype L] in
theorem activeCard (x : E) : (active e (e x)).card = degree x.val := by
  calc
    _ = ∑ _i ∈ active e (e x), (1:ℕ) := by simp
    _ = ∑ i : I, if x.val ∈ boundary i.val then (1:ℕ) else 0 := by
      simp only [active, sum_filter, edgeBoundary]
    _ = degree x.val := by
      change (∑ i ∈ neighbors.toFinset.attach, if x.val ∈ boundary i.val then (1:ℕ) else 0) = _
      rw [Finset.sum_attach (f := fun i => if x.val ∈ boundary i then (1:ℕ) else 0)]
      rw [List.sum_toFinset _ YMFlip.geometry.2.2.1]
      rfl

omit [Fintype L] in
theorem nine (i : I) : (∑ j ∈ edges (embedded e i), (active e j).card) ≤ 9 := by
  obtain ⟨ab,ac,ad,bc,bd,cd⟩ := (embedded e i).diff
  unfold edges
  rw [sum_insert (by simp [ab,ac,ad]),sum_insert (by simp [bc,bd]),
      sum_insert (by simp [cd]), sum_singleton]
  simp only [embedded,activeCard,← Nat.add_assoc]
  exact chargeNine i.val (List.mem_toFinset.mp i.property)

def part (v : I → ℝ) (s : Finset I) (U : L → Q) : ℝ :=
  ∑ i ∈ s, v i * YMLiftCost.trace (embedded e i) U

omit [Fintype L] [DecidableEq L] in
theorem partCont (v : I → ℝ) (s : Finset I) : Continuous (part e v s) :=
  continuous_finsetSum _ fun i _ => continuous_const.mul (trace_cont (embedded e i))

theorem cut (v : I → ℝ) (j : L) :
    energy A B C D β j (combo e v) = energy A B C D β j (part e v (active e j)) := by
  let s := univ.filter fun i : I => j ∉ edges (embedded e i)
  have hadd : combo e v = part e v (active e j) + part e v s := by
    funext U
    exact (sum_filter_add_sum_filter_not _ (fun i => j ∈ edges (embedded e i))
      (fun i => v i * YMLiftCost.trace (embedded e i) U)).symm
  rw [hadd]
  apply energyBlind _ _ _ _ _ j _ _ (partCont _ _ _) (partCont _ _ _)
  intro U u
  apply sum_congr rfl
  intro i hi
  have hj := (mem_filter.mp hi).2
  simp only [edges,mem_insert,mem_singleton,not_or] at hj
  simp only [YMLiftCost.trace,YMProbeGauge.probe,Function.update_of_ne (Ne.symm hj.1),
    Function.update_of_ne (Ne.symm hj.2.1),Function.update_of_ne (Ne.symm hj.2.2.1),
    Function.update_of_ne (Ne.symm hj.2.2.2)]

omit [DecidableEq L] in
theorem partBound (v : I → ℝ) (s : Finset I) :
    (∫ U, part e v s U ^ 2 ∂μ A B C D β) ≤ (s.card : ℝ) *
      ∑ i ∈ s, v i ^ 2 * (∫ U, YMLiftCost.trace (embedded e i) U ^ 2 ∂μ A B C D β) := by
  letI : IsProbabilityMeasure (μ A B C D β) :=
    YMMeasure.wilsonProbability A B C D _ (continuous_coord 0) β
  have hi (i : I) : Integrable (fun U => v i ^ 2 * YMLiftCost.trace (embedded e i) U ^ 2)
      (μ A B C D β) := YMReference.ic _ (continuous_const.mul ((trace_cont _).pow 2))
  calc
    _ ≤ ∫ U, (s.card : ℝ) * ∑ i ∈ s, v i ^ 2 * YMLiftCost.trace (embedded e i) U ^ 2
        ∂μ A B C D β := by
      refine integral_mono (YMReference.ic _ ((partCont e v s).pow 2))
        ((integrable_finsetSum _ (fun i _ => hi i)).const_mul _) ?_
      intro U
      simpa [part,mul_pow] using
        (Finset.sum_mul_sq_le_sq_mul_sq s (fun _ => (1:ℝ))
          (fun i => v i * YMLiftCost.trace (embedded e i) U))
    _ = _ := by
      rw [integral_const_mul,integral_finsetSum _ (fun i _ => hi i)]
      simp_rw [integral_const_mul]

theorem comboUpper (v : I → ℝ) :
    (∑ j, energy A B C D β j (combo e v)) ≤
    9 * ∑ i, v i ^ 2 * (∫ U, YMLiftCost.trace (embedded e i) U ^ 2 ∂μ A B C D β) := by
  let g := fun i => v i ^ 2 * (∫ U, YMLiftCost.trace (embedded e i) U ^ 2 ∂μ A B C D β)
  have hg (i : I) : 0 ≤ g i := mul_nonneg (sq_nonneg _) (integral_nonneg fun _ => sq_nonneg _)
  calc
    _ ≤ ∑ j : L, ∑ i : I,
        if j ∈ edges (embedded e i) then ((active e j).card : ℝ) * g i else 0 := by
      refine sum_le_sum fun j _ => ?_
      rw [← Finset.sum_filter, ← Finset.mul_sum, cut]
      exact (energyUpper _ _ _ _ _ _ _ (partCont _ _ _)).trans
        (partBound e A B C D β v (active e j))
    _ = ∑ i : I, (↑(∑ j ∈ edges (embedded e i), (active e j).card) : ℝ) * g i := by
      rw [Finset.sum_comm]
      refine sum_congr rfl fun i _ => ?_
      rw [← Finset.sum_filter, Nat.cast_sum, Finset.sum_mul]
      simp
    _ ≤ _ := by
      rw [Finset.mul_sum]
      refine sum_le_sum fun i _ => mul_le_mul_of_nonneg_right ?_ (hg i)
      exact_mod_cast nine e i

#print axioms comboUpper
#print axioms chargeNine
#print axioms activeCard
#print axioms nine
#print axioms cut
#print axioms partCont
#print axioms partBound
end YMWitness18
