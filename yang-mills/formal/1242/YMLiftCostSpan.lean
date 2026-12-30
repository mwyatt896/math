import YMLiftCostRepair
import YMSwapNonnegative
open YMRotations Function MeasureTheory Metric Finset
open scoped Quaternion
noncomputable section
namespace YMLiftCost
local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)
variable {L P : Type} [DecidableEq L] [Fintype P] [Fintype L]

omit [DecidableEq L] [Fintype L] in
theorem loopsContinuous (S : P → Square L) (v : P → ℝ) : Continuous (loops S v) :=
  continuous_finsetSum _ (fun i _ => continuous_const.mul (traceContinuous (S i)))

omit [Fintype L] in
theorem ignores (T : Square L) (j : L) (hj : j ∉ edges T) (U : L → Q) (x : Q) :
    trace T (update U j x) = trace T U := by
  simp only [edges,mem_insert,mem_singleton,not_or] at hj
  simp only [trace,YMProbeGauge.probe,update_of_ne (Ne.symm hj.1),
    update_of_ne (Ne.symm hj.2.1),update_of_ne (Ne.symm hj.2.2.1),
    update_of_ne (Ne.symm hj.2.2.2)]

omit [Fintype L] in
theorem mixedZero (S : P → Square L) (v : P → ℝ)
    (j u : L) (hne : j ≠ u) (far : ∀ p, j ∈ edges (S p) → u ∉ edges (S p))
    (U : L → Q) (x y : Q) :
    loops S v (update U u x) - loops S v (update (update U u x) j y) =
      loops S v U - loops S v (update U j y) := by
  unfold loops
  rw [← Finset.sum_sub_distrib, ← Finset.sum_sub_distrib]
  apply sum_congr rfl
  intro p _
  by_cases hj : j ∈ edges (S p)
  · rw [update_comm hne.symm,ignores _ _ (far p hj),ignores _ _ (far p hj)]
  · rw [ignores _ _ hj,ignores _ _ hj,sub_self,sub_self]

omit [Fintype L] in
theorem avgDiff (A B C D : P → L) (β : ℝ) (j : L) (f : (L → Q) → ℝ)
    (hf : Continuous f) (U : L → Q) :
    r A B C D β j f U =
      ∫ y, f U - f (update U j y) ∂YMColumn.link A B C D (coord 0) β j U := by
  let K := YMColumn.link A B C D (coord 0) β j U
  letI : IsProbabilityMeasure K := YMMeasure.probability (YMHaar.normalized Q)
    (fun v => score A B C D β (update U j v))
    ((score_cont A B C D β).comp (continuous_const.update j continuous_id))
  have hi : Integrable (fun v => f (update U j v)) K :=
    YMReference.ic K (hf.comp (continuous_const.update j continuous_id))
  change _ = ∫ y, f U - f (update U j y) ∂K
  rw [integral_sub (integrable_const _) hi, integral_const,probReal_univ,one_smul]
  rfl

variable (S : P → Square L) (β : ℝ) (v : P → ℝ)
local notation "A₀" => (fun p => Square.a (S p))
local notation "B₀" => (fun p => Square.b (S p))
local notation "C₀" => (fun p => Square.c (S p))
local notation "D₀" => (fun p => Square.d (S p))

omit [Fintype L] in
theorem spanBlind (j u : L) (hne : j ≠ u) (far : ∀ p, j ∈ edges (S p) → u ∉ edges (S p))
    (U : L → Q) (x : Q) :
    r A₀ B₀ C₀ D₀ β j (loops S v) (update U u x) = r A₀ B₀ C₀ D₀ β j (loops S v) U := by
  rw [avgDiff _ _ _ _ _ _ _ (loopsContinuous S v),
      avgDiff _ _ _ _ _ _ _ (loopsContinuous S v), farLink A₀ B₀ C₀ D₀ β j u far]
  simp_rw [mixedZero S v j u hne far]

theorem spanPair (i : P)
    (far : ∀ j : L, j ∉ edges (S i) → ∃ u : L, u ∈ edges (S i) ∧ j ≠ u ∧
      ∀ p, j ∈ edges (S p) → u ∉ edges (S p)) :
    pair A₀ B₀ C₀ D₀ β (S i) (fun U => ∑ j, r A₀ B₀ C₀ D₀ β j (loops S v) U) =
      4 * pair A₀ B₀ C₀ D₀ β (S i) (loops S v) := by
  letI : IsProbabilityMeasure (μ A₀ B₀ C₀ D₀ β) :=
    YMMeasure.wilsonProbability A₀ B₀ C₀ D₀ _ (continuous_coord 0) β
  have hc := loopsContinuous S v
  have hi (j : L) : Integrable (fun U => test A₀ B₀ C₀ D₀ β (S i) U *
      r A₀ B₀ C₀ D₀ β j (loops S v) U) (μ A₀ B₀ C₀ D₀ β) :=
    YMReference.ic _ ((test_cont _ _ _ _ _ (S i)).mul
      (hc.sub (predict_cont _ _ _ _ β j _ hc)))
  have one (j : L) :
      pair A₀ B₀ C₀ D₀ β (S i) (r A₀ B₀ C₀ D₀ β j (loops S v)) =
        if j ∈ edges (S i) then pair A₀ B₀ C₀ D₀ β (S i) (loops S v) else 0 := by
    split_ifs with hj
    · exact matched _ _ _ _ _ _ j hj _ hc
    obtain ⟨u,hu,hn,hf⟩ := far j hj
    exact orthogonal _ _ _ _ _ _ u hu _ (spanBlind S β v j u hn hf)
  unfold pair
  simp_rw [Finset.mul_sum]
  rw [integral_finsetSum _ (fun j _ => hi j)]
  change (∑ j, pair A₀ B₀ C₀ D₀ β (S i) (r A₀ B₀ C₀ D₀ β j (loops S v))) = _
  simp_rw [one]
  rw [← sum_filter,sum_const]
  simp only [filter_mem_eq_inter,univ_inter,four,nsmul_eq_mul,Nat.cast_ofNat]
  rfl

#print axioms loopsContinuous
#print axioms ignores
#print axioms mixedZero
#print axioms avgDiff
#print axioms spanBlind
#print axioms spanPair
end YMLiftCost
