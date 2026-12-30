import YMResponse
import YMUnitCov
import YMInterpolate
import YMLink
import YMShiftLaw
import YMIncidence
open MeasureTheory
namespace YMComparison
variable {X : Type} [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X]
  [BorelSpace X] (μ : Measure X) [IsProbabilityMeasure μ]
theorem compareLaw (f S T : X → ℝ) (M B : ℝ) (hf : Continuous f)
    (hs : Continuous S) (ht : Continuous T) (hm : 0 ≤ M) (hb : 0 ≤ B)
    (h : ∀ x, |f x| ≤ M) (diff : ∀ x, |T x - S x| ≤ B) :
    |(∫ x, f x ∂(YMMeasure.law μ T)) - (∫ x, f x ∂(YMMeasure.law μ S))| ≤ M*B := by
  let A := fun x => T x - S x
  have ha : Continuous A := ht.sub hs
  have hd := YMResponse.response μ f S A hf hs ha
  have hbnd := YMInterpolate.endpoint_bound (B := M*B) hd (by
    intro t
    letI := YMMeasure.probability μ (fun y => S y + t * A y)
      (hs.add (continuous_const.mul ha))
    exact YMUnitCov.abs_covariance _ f A M B hf ha hm hb h diff)
  simpa [A] using hbnd
#print axioms compareLaw
variable {P E : Type} [DecidableEq E] [Fintype P]
noncomputable def score (F : P → Finset E) (T : P → (E → X) → ℝ)
    (β : ℝ) (i : E) (U : E → X) (x : X) : ℝ :=
  β * ∑ p ∈ Finset.univ.filter (fun p => i ∈ F p), T p (Function.update U i x)
omit [CompactSpace X] [MeasurableSpace X] [BorelSpace X] in
theorem continuous_score (F : P → Finset E) (T : P → (E → X) → ℝ)
    (ht : ∀ p, Continuous (T p)) (β : ℝ) (i : E) (U : E → X) :
    Continuous (score F T β i U) := by
  unfold score
  apply continuous_const.mul
  apply continuous_finsetSum
  intro p _
  apply (ht p).comp (f := fun x => Function.update U i x)
  apply continuous_pi
  intro j
  by_cases hj : j = i
  · subst j
    simp only [Function.update_self]
    exact continuous_id
  · simp only [Function.update_of_ne hj]
    exact continuous_const
#print axioms continuous_score
variable (F : P → Finset E) (T : P → (E → X) → ℝ)
    (locality : ∀ p U V, (∀ e ∈ F p, U e = V e) → T p U = T p V)
include locality
omit [TopologicalSpace X] [CompactSpace X] [BorelSpace X] [IsProbabilityMeasure μ] in
theorem restrictLaw (β : ℝ) (i : E) (U : E → X) :
    YMMeasure.law μ (fun x => β * ∑ p, T p (Function.update U i x)) =
    YMMeasure.law μ (score F T β i U) := by
  let c := β * ∑ p ∈ Finset.univ.filter (fun p => i ∉ F p), T p U
  rw [← YMShiftLaw.shift μ (score F T β i U) c]
  congr 1
  funext x
  unfold score
  dsimp [c]
  rw [← mul_add, ← Finset.sum_filter_add_sum_filter_not Finset.univ (fun p => i ∈ F p)
    (fun p => T p (Function.update U i x))]
  congr 2
  apply Finset.sum_congr rfl
  intro p hp
  apply locality
  intro e he
  exact Function.update_of_ne (show e ≠ i from fun h => (Finset.mem_filter.mp hp).2 (h ▸ he)) _ _
#print axioms restrictLaw
theorem single (ht : ∀ p, Continuous (T p)) (bound : ∀ p U, |T p U| ≤ 1)
    (β : ℝ) (i j : E) (U V : E → X) (agree : ∀ e, e ≠ j → U e = V e)
    (f : X → ℝ) (hf : Continuous f) (h : ∀ x, |f x| ≤ 1/2) :
    |(∫ x, f x ∂(YMMeasure.law μ (fun y => β * ∑ p, T p (Function.update U i y)))) -
     (∫ x, f x ∂(YMMeasure.law μ (fun y => β * ∑ p, T p (Function.update V i y))))| ≤
     |β| * ((Finset.univ.filter (fun p => i ∈ F p ∧ j ∈ F p)).card : ℝ) := by
  rw [restrictLaw μ F T locality β i U, restrictLaw μ F T locality β i V]
  let N : ℝ := (Finset.univ.filter (fun p => i ∈ F p ∧ j ∈ F p)).card
  apply le_trans (compareLaw μ f _ _ (1/2) (|β| * (2*N)) hf
    (continuous_score F T ht β i V) (continuous_score F T ht β i U)
    (by norm_num) (by unfold N; positivity) h ?_)
  · change 1/2 * (|β| * (2*N)) ≤ |β| * N
    exact le_of_eq (by ring)
  · intro x
    unfold score
    rw [← mul_sub, abs_mul]
    exact mul_le_mul_of_nonneg_left (YMLink.change_bound F T locality bound i j U V x agree)
      (abs_nonneg _)
#print axioms single
end YMComparison
