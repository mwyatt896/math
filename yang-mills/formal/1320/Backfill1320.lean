import Cost1272
import Layer1308
set_option autoImplicit false
noncomputable section
open MeasureTheory
open scoped RealInnerProductSpace
namespace Backfill1320
variable {X : Type} [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X]
  [BorelSpace X] (μ : Measure X) [IsProbabilityMeasure μ]
def test (S g : X → ℝ) (u : ℝ) (x : X) : ℝ :=
  (∫ y, Real.exp (S y) ∂μ) * (u * g x) / Real.exp (S x)

theorem cancel (S g f : X → ℝ) (hs : Continuous S) (u : ℝ) :
    (∫ x, test μ S g u x * f x ∂YMMeasure.law μ S) = u * ∫ x, g x * f x ∂μ := by
  let Z := ∫ y, Real.exp (S y) ∂μ
  have hz : 0 < Z := YMWeight.partition_pos μ S hs
  rw [YMLaw.integral_law μ S hs,div_eq_iff hz.ne',mul_comm _ Z,
    ← integral_const_mul, ← integral_const_mul]
  apply integral_congr_ae
  filter_upwards with x
  change Z * (u*g x) / Real.exp (S x) * f x * Real.exp (S x) = Z * (u*(g x*f x))
  field_simp

theorem cost (S g : X → ℝ) (hs : Continuous S) (hg : Continuous g)
    {L z t : ℝ} (osc : ∀ x y, S x - S y ≤ L)
    (hz : 0 < z) (ht : z ≤ t) (sig : (∫ x, g x ^ 2 ∂μ) ≤ t) :
    (∫ x, (test μ S g (z/t) x)^2 ∂YMMeasure.law μ S) ≤ Real.exp L*z := by
  let Z := ∫ y, Real.exp (S y) ∂μ
  have hz' : 0 < Z := YMWeight.partition_pos μ S hs
  have ht' := hz.trans_le ht
  have ic (f : X → ℝ) (hf : Continuous f) : Integrable f μ :=
    hf.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have b (x : X) : Z ≤ Real.exp L * Real.exp (S x) := by
    have h : (∫ y, Real.exp (S y) ∂μ) ≤ ∫ _ : X, Real.exp L * Real.exp (S x) ∂μ := by
      apply integral_mono (ic _ (by fun_prop)) (integrable_const _)
      intro y
      change Real.exp (S y) ≤ Real.exp L * Real.exp (S x)
      rw [← Real.exp_add]
      exact Real.exp_le_exp.mpr (by linarith [osc y x])
    simpa [Z] using h
  have ct : Continuous (test μ S g (z/t)) := by
    unfold test
    exact (continuous_const.mul (continuous_const.mul hg)).div hs.rexp (fun x => (Real.exp_pos _).ne')
  rw [YMLaw.integral_law μ S hs, div_le_iff₀ hz']
  calc
    _ ≤ ∫ x, (Real.exp L * Z * (z/t)^2) * g x ^ 2 ∂μ := by
      apply integral_mono (ic _ (by fun_prop)) (ic _ (by fun_prop))
      intro x
      change (Z * (z/t*g x) / Real.exp (S x))^2 * Real.exp (S x) ≤
        Real.exp L * Z * (z/t)^2 * g x^2
      have p := mul_le_mul_of_nonneg_right (b x) (sq_nonneg (g x))
      field_simp
      linarith only [p]
    _ ≤ Real.exp L * Z * (z/t)^2 * t := by
      rw [integral_const_mul]
      exact mul_le_mul_of_nonneg_left sig (by positivity)
    _ ≤ Real.exp L * z * Z := by
      field_simp
      linarith

theorem colors {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    {ι κ : Type} (C : Finset κ) (I : κ → Finset ι) (T : ι → E) (x : E) (b : ι → ℝ)
    {z B : ℝ} (hz : 0 < z) (hB : 0 ≤ B)
    (each : ∀ i, ⟪T i,x⟫ = z*b i)
    (orth : ∀ c ∈ C, ∀ i ∈ I c, ∀ j ∈ I c, i ≠ j → ⟪T i,T j⟫ = 0)
    (cost : ∀ i, ‖T i‖^2 ≤ B*z) :
    z*(∑ c ∈ C, ∑ i ∈ I c, b i^2) ≤ C.card * (B*‖x‖^2) := by
  have lower (i : ι) : z*b i^2 ≤ ⟪b i • T i,x⟫ := by
    rw [real_inner_smul_left, each]
    exact le_of_eq (by ring)
  rw [Finset.mul_sum, ← nsmul_eq_mul, ← Finset.sum_const]
  apply Finset.sum_le_sum
  intro c hc
  exact Layer1308.color (I c) T x b hz hB (fun i _ => lower i) (orth c hc)
    (fun i _ => cost i)

#print axioms colors
#print axioms cancel
#print axioms cost
end Backfill1320
