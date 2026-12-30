import YMJointCount
import YMJointWilson
import YMFaceOrth
import YMGram

/-! Uniform upper bound for the squared sum of nonlinear compensated
single-face observables. Only local incidence is used in counting. -/
open YMLiftCost YMRotations MeasureTheory Function Finset
noncomputable section
namespace YMFaceData
local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)

variable {L P : Type} [DecidableEq L] [Fintype P]

theorem supportSchur (A : P → P → ℝ) (sym : ∀ i j, A i j = A j i)
    (nn : ∀ i, 0 ≤ A i i) (cs : ∀ i j, (A i j)^2 ≤ A i i * A j j)
    (row : ∀ i, (univ.filter fun k => A i k ≠ 0).card ≤ 96) :
    (∑ i, ∑ j, A i j) ≤ 96 * ∑ i, A i i := by
  let pay := fun i j => if A i j ≠ 0 then A i i else 0
  have hr : (∑ i, ∑ j, pay i j) ≤ 96 * ∑ i, A i i := by
    rw [mul_sum]
    refine sum_le_sum fun i _ => ?_
    unfold pay
    rw [← sum_filter,sum_const,nsmul_eq_mul]
    exact mul_le_mul_of_nonneg_right (by exact_mod_cast row i) (nn i)
  have hc : (∑ i, ∑ j, pay j i) ≤ 96 * ∑ i, A i i := by
    rw [sum_comm]
    exact hr
  have he : (∑ i, ∑ j, 2 * A i j) ≤ ∑ i, ∑ j, (pay i j + pay j i) := by
    refine sum_le_sum fun i _ => sum_le_sum fun j _ => ?_
    unfold pay
    rw [sym j i]
    by_cases h : A i j = 0
    · simp [h]
    · simp only [ne_eq,h,not_false_eq_true,if_true]
      exact le_of_sq_le_sq (by nlinarith [cs i j, sq_nonneg (A i i - A j j)])
        (add_nonneg (nn i) (nn j))
  simp only [← mul_sum, sum_add_distrib] at he
  linarith

variable (S : P → Square L)
local notation "A₀" => (fun p => Square.a (S p))
local notation "B₀" => (fun p => Square.b (S p))
local notation "C₀" => (fun p => Square.c (S p))
local notation "D₀" => (fun p => Square.d (S p))
variable (β : ℝ) (F : Data S)

theorem invisible (i k : P)
    (h : ¬∃ p, (S i).a ∈ edges (S p) ∧ ¬Disjoint (edges (S p)) (edges (S k)))
    (U : L → Q) (u : Q) :
    probe S β F k (update U (S i).a u) = probe S β F k U := by
  have hd (p : P) (hp : (S i).a ∈ edges (S p)) : Disjoint (edges (S p)) (edges (S k)) :=
    by_contra fun bad => h ⟨p,hp,bad⟩
  have hi : (S i).a ∈ edges (S i) := by simp [edges]
  have hn : (S i).a ∉ edges (S k) := Finset.disjoint_left.mp (hd i hi) hi
  have ha : score A₀ B₀ C₀ D₀ β (update U (S i).a u) - outside A₀ B₀ C₀ D₀ β (S k) (update U (S i).a u) =
      score A₀ B₀ C₀ D₀ β U - outside A₀ B₀ C₀ D₀ β (S k) U := by
    rw [YMJointWilson.diff, YMJointWilson.diff]
    congr 1
    refine sum_congr rfl fun p hp => ?_
    have hp' : (S i).a ∉ edges (S p) := fun hj => (mem_filter.mp hp).2 (hd p hj)
    simp only [edges,mem_insert,mem_singleton,not_or] at hp'
    simp only [YMProbeGauge.probe,update_of_ne (Ne.symm hp'.1),
      update_of_ne (Ne.symm hp'.2.1), update_of_ne (Ne.symm hp'.2.2.1),
      update_of_ne (Ne.symm hp'.2.2.2)]
  rw [probe, probe, F.blind k (S i).a hn, show
    outside A₀ B₀ C₀ D₀ β (S k) (update U (S i).a u) - score A₀ B₀ C₀ D₀ β (update U (S i).a u) =
      outside A₀ B₀ C₀ D₀ β (S k) U - score A₀ B₀ C₀ D₀ β U by linarith]

variable [Fintype L]

theorem schur96 (degree : ∀ j, (univ.filter fun p => j ∈ edges (S p)).card ≤ 6) :
    (∫ U, (agg S β F U)^2 ∂μ A₀ B₀ C₀ D₀ β) ≤
      96 * ∑ i, ∫ U, (probe S β F i U)^2 ∂μ A₀ B₀ C₀ D₀ β := by
  let M := μ A₀ B₀ C₀ D₀ β
  letI : IsProbabilityMeasure M :=
    YMMeasure.wilsonProbability A₀ B₀ C₀ D₀ _ (continuous_coord 0) β
  let A := fun i k => ∫ U, probe S β F i U * probe S β F k U ∂M
  have sym (i k : P) : A i k = A k i := by
    apply integral_congr_ae
    filter_upwards with U
    exact mul_comm _ _
  have nn (i : P) : 0 ≤ A i i := integral_nonneg fun _ => mul_self_nonneg _
  have cs (i k : P) : (A i k)^2 ≤ A i i * A k k := by
    have h := YMMeasure.wilsonCS A₀ B₀ C₀ D₀ (coord 0) (continuous_coord 0) β _ _
      (continuousProbe S β F i) (continuousProbe S β F k)
    simp only [sq] at h ⊢
    exact h
  have row (i : P) : (univ.filter fun k => A i k ≠ 0).card ≤ 96 := by
    refine le_trans (card_le_card ?_) (YMJointCount.sharp S degree i)
    intro k hk
    refine mem_filter.mpr ⟨mem_univ _, ?_⟩
    by_contra h
    exact (mem_filter.mp hk).2 (orth S β F i (S i).a (by simp [edges]) _
      (continuousProbe S β F k) (invisible S β F i k h))
  have he := YMGram.quadratic M (probe S β F) (continuousProbe S β F) (fun _ => 1)
  simp only [one_mul] at he
  change (∫ U, (∑ i, probe S β F i U)^2 ∂M) ≤ _
  rw [← he]
  refine le_trans (supportSchur A sym nn cs row) ?_
  simp only [sq]
  exact le_rfl

#print axioms supportSchur
#print axioms invisible
#print axioms schur96
end YMFaceData
