import YMFaceData
import YMFaceOrth
import YMSpanEnergy
open YMSpanEnergy
open YMLiftCost YMRotations MeasureTheory Function Finset
noncomputable section
namespace YMFaceData
local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)
variable {L P : Type} [DecidableEq L] [Fintype P] [Fintype L]
variable (S : P → Square L) (β : ℝ) (F : Data S)
local notation "A₀" => (fun p => Square.a (S p))
local notation "B₀" => (fun p => Square.b (S p))
local notation "C₀" => (fun p => Square.c (S p))
local notation "D₀" => (fun p => Square.d (S p))

omit [Fintype L] in
theorem mixed
    (j u : L) (hne : j ≠ u) (far : ∀ p, j ∈ edges (S p) → u ∉ edges (S p))
    (U : L → Q) (x y : Q) :
    total S F (update U u x) - total S F (update (update U u x) j y) =
      total S F U - total S F (update U j y) := by
  unfold total
  rw [← Finset.sum_sub_distrib, ← Finset.sum_sub_distrib]
  apply sum_congr rfl
  intro p _
  by_cases hj : j ∈ edges (S p)
  · rw [update_comm hne.symm,F.blind _ _ (far p hj),F.blind _ _ (far p hj)]
  · rw [F.blind _ _ hj,F.blind _ _ hj,sub_self,sub_self]

omit [Fintype L] in
theorem outsideBlind (j u : L) (hne : j ≠ u) (far : ∀ p, j ∈ edges (S p) → u ∉ edges (S p))
    (U : L → Q) (x : Q) :
    r A₀ B₀ C₀ D₀ β j (total S F) (update U u x) = r A₀ B₀ C₀ D₀ β j (total S F) U := by
  rw [avgDiff _ _ _ _ _ _ _ (continuousTotal S F),
      avgDiff _ _ _ _ _ _ _ (continuousTotal S F), farLink A₀ B₀ C₀ D₀ β j u far]
  simp_rw [mixed S F j u hne far]

theorem onFace (i : P) (j : L) (hj : j ∈ edges (S i)) :
    (∫ U, probe S β F i U * r A₀ B₀ C₀ D₀ β j (total S F) U ∂μ A₀ B₀ C₀ D₀ β) =
      ∫ U, probe S β F i U * total S F U ∂μ A₀ B₀ C₀ D₀ β := by
  letI : IsProbabilityMeasure (μ A₀ B₀ C₀ D₀ β) :=
    YMMeasure.wilsonProbability A₀ B₀ C₀ D₀ _ (continuous_coord 0) β
  have hq := continuousProbe S β F i
  have hf := continuousTotal S F
  have hp := predict_cont A₀ B₀ C₀ D₀ β j _ hf
  have ho := orth S β F i j hj _ hp (predict_blind A₀ B₀ C₀ D₀ β j (total S F))
  simp_rw [r, mul_sub]
  erw [integral_sub (YMReference.ic _ (hq.mul hf)) (YMReference.ic _ (hq.mul hp)),
      ho, sub_zero]
  rfl

theorem onePair (i : P) (far : Separate S) :
    (∫ U, probe S β F i U * gen S β (total S F) U ∂μ A₀ B₀ C₀ D₀ β) =
      4 * (∫ U, probe S β F i U * total S F U ∂μ A₀ B₀ C₀ D₀ β) := by
  letI : IsProbabilityMeasure (μ A₀ B₀ C₀ D₀ β) :=
    YMMeasure.wilsonProbability A₀ B₀ C₀ D₀ _ (continuous_coord 0) β
  have hc := continuousTotal S F
  have hr (j : L) : Continuous (r A₀ B₀ C₀ D₀ β j (total S F)) :=
    hc.sub (predict_cont _ _ _ _ β j _ hc)
  have hi (j : L) : Integrable (fun U => probe S β F i U *
      r A₀ B₀ C₀ D₀ β j (total S F) U) (μ A₀ B₀ C₀ D₀ β) :=
    YMReference.ic _ ((continuousProbe S β F i).mul (hr j))
  have one (j : L) :
      (∫ U, probe S β F i U * r A₀ B₀ C₀ D₀ β j (total S F) U ∂μ A₀ B₀ C₀ D₀ β) =
        if j ∈ edges (S i) then (∫ U, probe S β F i U * total S F U ∂μ A₀ B₀ C₀ D₀ β)
        else 0 := by
    split_ifs with hj
    · exact onFace S β F i j hj
    obtain ⟨u,hu,hn,hf⟩ := far i j hj
    exact orth S β F i u hu _ (hr j) (outsideBlind S β F j u hn hf)
  unfold gen
  simp_rw [Finset.mul_sum]
  rw [integral_finsetSum _ (fun j _ => hi j)]
  simp_rw [one]
  rw [← sum_filter,sum_const]
  simp only [filter_mem_eq_inter,univ_inter,four,nsmul_eq_mul,Nat.cast_ofNat]

theorem diagonal (i : P) (inj : Injective fun i => edges (S i)) :
    (∫ U, probe S β F i U * total S F U ∂μ A₀ B₀ C₀ D₀ β) =
      ∫ U, probe S β F i U * F.val i U ∂μ A₀ B₀ C₀ D₀ β := by
  letI : IsProbabilityMeasure (μ A₀ B₀ C₀ D₀ β) :=
    YMMeasure.wilsonProbability A₀ B₀ C₀ D₀ _ (continuous_coord 0) β
  have hi (j : P) : Integrable (fun U => probe S β F i U * F.val j U) (μ A₀ B₀ C₀ D₀ β) :=
    YMReference.ic _ ((continuousProbe S β F i).mul (F.cont j))
  unfold total
  simp_rw [Finset.mul_sum]
  rw [integral_finsetSum _ (fun j _ => hi j)]
  exact Finset.sum_eq_single_of_mem i (mem_univ i)
    (fun j _ hj => off S β F i j (inj.ne hj.symm))

theorem aggPair (inj : Injective fun i => edges (S i)) (far : Separate S) :
    (∫ U, agg S β F U * gen S β (total S F) U ∂μ A₀ B₀ C₀ D₀ β) =
      4 * ∑ i, ∫ U, probe S β F i U * F.val i U ∂μ A₀ B₀ C₀ D₀ β := by
  letI : IsProbabilityMeasure (μ A₀ B₀ C₀ D₀ β) :=
    YMMeasure.wilsonProbability A₀ B₀ C₀ D₀ _ (continuous_coord 0) β
  have hg := continuousGen S β _ (continuousTotal S F)
  have hi (i : P) : Integrable (fun U => probe S β F i U * gen S β (total S F) U)
      (μ A₀ B₀ C₀ D₀ β) := YMReference.ic _ ((continuousProbe S β F i).mul hg)
  unfold agg
  simp_rw [Finset.sum_mul]
  rw [integral_finsetSum _ (fun j _ => hi j), Finset.mul_sum]
  refine sum_congr rfl fun i _ => ?_
  rw [onePair S β F i far, diagonal S β F i inj]

#print axioms mixed
#print axioms outsideBlind
#print axioms onFace
#print axioms onePair
#print axioms diagonal
#print axioms aggPair
end YMFaceData
