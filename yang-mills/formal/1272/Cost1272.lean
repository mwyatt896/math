import YMLaw
import Mathlib.Tactic.Linarith

open MeasureTheory
namespace Cost1272
variable {X : Type} [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X]
  [BorelSpace X] (μ : Measure X) [IsProbabilityMeasure μ]

theorem integrated (S : X → ℝ) (hs : Continuous S) (T : X → X) (ht : Continuous T)
    (inv : ∀ f : X → ℝ, (∫ x, f (T x) ∂μ) = ∫ x, f x ∂μ)
    (b : ℝ) (h : ∀ x, 2*S (T x) - S x - S (T (T x)) ≤ b) :
    (∫ x, Real.exp (S (T x)-S x)^2 ∂YMMeasure.law μ S) ≤ Real.exp b := by
  have ic (g : X → ℝ) (hg : Continuous g) : Integrable g μ :=
    hg.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  rw [YMLaw.integral_law μ S hs (fun x => Real.exp (S (T x)-S x)^2)]
  apply (div_le_iff₀ (YMWeight.partition_pos μ S hs)).mpr
  have eq : (∫ x, Real.exp (S (T (T x))) ∂μ) = ∫ x, Real.exp (S x) ∂μ :=
    (inv (fun y => Real.exp (S (T y)))).trans (inv (fun y => Real.exp (S y)))
  rw [← eq, ← integral_const_mul]
  apply integral_mono (ic _ (by fun_prop)) (ic _ (by fun_prop))
  intro x
  change Real.exp (S (T x) - S x)^2 * Real.exp (S x) ≤ Real.exp b * Real.exp (S (T (T x)))
  rw [pow_two, ← Real.exp_add, ← Real.exp_add, ← Real.exp_add]
  exact Real.exp_le_exp.mpr (by linarith [h x])

theorem prune {ι : Type*} (I : Finset ι) (r m : ι → ℕ) (k : ℕ)
    (ht : ∑ i ∈ I, m i ≤ k) (large : k < ∑ i ∈ I, r i) :
    ∃ i ∈ I, m i < r i := by
  by_contra! h
  exact (not_le.mpr large) ((Finset.sum_le_sum h).trans ht)

theorem curvature {ι : Type*} (I : Finset ι) (m q : ι → ℝ)
    (s c : ℝ) (hc : 0 ≤ c)
    (touch : ∑ i ∈ I, m i ≤ 6*s)
    (cap : ∀ i ∈ I, 0 ≤ m i ∧ m i ≤ 4)
    (face : ∀ i ∈ I, q i ≤ c*(m i)^2) :
    ∑ i ∈ I, q i ≤ 24*c*s := by
  have h : ∑ i ∈ I, q i ≤ ∑ i ∈ I, (c*4)*m i := by
    apply Finset.sum_le_sum
    intro i hi
    apply (face i hi).trans
    rw [mul_assoc, pow_two]
    exact mul_le_mul_of_nonneg_left
      (mul_le_mul_of_nonneg_right (cap i hi).2 (cap i hi).1) hc
  rw [← Finset.mul_sum] at h
  linarith only [h, mul_le_mul_of_nonneg_left touch hc]

theorem cost {ι : Type*} (I : Finset ι) (d : ι → ℕ)
    (k : ℕ) (mass : ∑ i ∈ I, d i = 4*k) (a b : ℝ) (ha : a^2 = b) :
    ∏ i ∈ I, a^(4*d i) = b^(8*k) := by
  rw [Finset.prod_pow_eq_pow_sum, ← Finset.mul_sum, mass, ← ha, ← pow_mul]
  congr 1
  ring

#print axioms curvature
#print axioms cost
#print axioms integrated
#print axioms prune
end Cost1272
