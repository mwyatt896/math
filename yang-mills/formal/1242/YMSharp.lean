import YMAmplitude
import YMTanh
import YMOverlap
import YMRoot
import YMComparison
open MeasureTheory YMAmplitude
namespace YMSharp
variable {X : Type} [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X]
  [BorelSpace X] (μ : Measure X) [IsProbabilityMeasure μ]
theorem compareLaw (f S T : X → ℝ) (B : ℝ) (hf : Continuous f)
    (hs : Continuous S) (ht : Continuous T) (hb : 0 ≤ B)
    (h : ∀ x, |f x| ≤ 1/2) (diff : ∀ x, |T x - S x| ≤ B) :
    |(∫ x, f x ∂(YMMeasure.law μ T)) - (∫ x, f x ∂(YMMeasure.law μ S))| ≤ Real.tanh (B/2) := by
  have hx := YMRoot.root_bound μ (amp μ S) (amp μ T) f (cont μ S hs)
    (cont μ T ht) hf (norm μ S hs) (norm μ T ht) h
  rw [expect μ S hs, expect μ T ht] at hx
  rw [abs_sub_comm]
  apply YMTanh.abs_le_tanh hx _ (by positivity)
  rw [cross μ S T hs ht, ← mul_div_assoc, le_div_iff₀
    (show 0 < Z μ S * Z μ T from mul_pos (YMWeight.partition_pos μ S hs)
      (YMWeight.partition_pos μ T ht)), one_mul]
  exact YMOverlap.overlap μ S T hs ht B diff
#print axioms compareLaw
open YMComparison
variable {P E : Type} [DecidableEq E] [Fintype P]
variable (F : P → Finset E) (T : P → (E → X) → ℝ)
    (locality : ∀ p U V, (∀ e ∈ F p, U e = V e) → T p U = T p V)
include locality
theorem single (ht : ∀ p, Continuous (T p)) (bound : ∀ p U, |T p U| ≤ 1)
    (β : ℝ) (i j : E) (U V : E → X) (agree : ∀ e, e ≠ j → U e = V e)
    (f : X → ℝ) (hf : Continuous f) (h : ∀ x, |f x| ≤ 1/2) :
    |(∫ x, f x ∂(YMMeasure.law μ (fun y => β * ∑ p, T p (Function.update U i y)))) -
     (∫ x, f x ∂(YMMeasure.law μ (fun y => β * ∑ p, T p (Function.update V i y))))| ≤
     Real.tanh |β| * ((Finset.univ.filter (fun p => i ∈ F p ∧ j ∈ F p)).card : ℝ) := by
  rw [restrictLaw μ F T locality β i U, restrictLaw μ F T locality β i V]
  let N : ℝ := (Finset.univ.filter (fun p => i ∈ F p ∧ j ∈ F p)).card
  apply le_trans (compareLaw μ f _ _ (|β| * (2*N)) hf
    (continuous_score F T ht β i V) (continuous_score F T ht β i U)
    (by unfold N; positivity) h ?_)
  · rw [show |β| * (2*N) / 2 = N * |β| by ring, mul_comm (Real.tanh _)]
    exact YMTanh.tanh_nat_mul _ (abs_nonneg β)
  · intro x
    unfold score
    rw [← mul_sub, abs_mul]
    exact mul_le_mul_of_nonneg_left (YMLink.change_bound F T locality bound i j U V x agree)
      (abs_nonneg _)
#print axioms single
end YMSharp
