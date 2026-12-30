import YMRotations
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Analysis.Normed.Algebra.Exponential
import Mathlib.Analysis.SpecialFunctions.Exponential
open MeasureTheory YMRotations
open scoped Quaternion

noncomputable section
namespace YMTraceBox
variable {X I : Type} [TopologicalSpace X] [CompactSpace X] [SecondCountableTopology X]
    [MeasurableSpace X] [BorelSpace X] [Fintype I] (μ : Measure X) [IsFiniteMeasure μ]
    (A : I → X → ℝ) (hc : ∀ i, Continuous (A i))

def gram (z : X × X) := ∑ i, A i z.1 * A i z.2

omit [CompactSpace X] [SecondCountableTopology X] [MeasurableSpace X] [BorelSpace X] in
include hc in
theorem gramCont : Continuous (gram A) :=
  continuous_finsetSum _ (fun i _ => ((hc i).comp continuous_fst).mul ((hc i).comp continuous_snd))

include hc in
theorem gramPower (n : ℕ) (f : X → ℝ) (hf : Continuous f) :
    0 ≤ ∫ z, f z.1 * f z.2 * (gram A z)^n ∂μ.prod μ := by
  induction n generalizing f with
  | zero =>
    simp only [pow_zero, mul_one]
    rw [integral_prod_mul f f]
    exact mul_self_nonneg _
  | succ n ih =>
    let F := fun i (z : X × X) => (f z.1 * A i z.1) * (f z.2 * A i z.2) * (gram A z)^n
    have hi (i : I) : Integrable (F i) (μ.prod μ) := by
      have h := hf.mul (hc i)
      exact (((h.comp continuous_fst).mul (h.comp continuous_snd)).mul
        ((gramCont A hc).pow n)).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
    have he (z : X × X) : f z.1 * f z.2 * (gram A z)^(n+1) = ∑ i, F i z := by
      rw [pow_succ, ← mul_assoc]
      conv_lhs => rhs; unfold gram
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro i _
      unfold F
      ring
    simp_rw [he]
    rw [integral_finsetSum _ (fun i _ => hi i)]
    exact Finset.sum_nonneg (fun i _ => ih (fun x => f x * A i x) (hf.mul (hc i)))

theorem expExpansion (a b : ℝ) :
    HasSum (fun n : ℕ => a * (b^n / n.factorial)) (a * Real.exp b) := by
  rw [Real.exp_eq_exp_ℝ]
  exact (NormedSpace.expSeries_div_hasSum_exp b).mul_left a

include hc in
theorem gramExponential {β : ℝ} (hb : 0 ≤ β) (f : X → ℝ) (hf : Continuous f) :
    0 ≤ ∫ z, f z.1 * f z.2 * Real.exp (β * gram A z) ∂μ.prod μ := by
  let F := fun n : ℕ => fun z : X × X => f z.1 * f z.2 * ((β * gram A z)^n / n.factorial)
  let B := fun n : ℕ => fun z : X × X => |f z.1 * f z.2| * (|β*gram A z|^n / n.factorial)
  have c := (hf.comp (@continuous_fst X X _ _)).mul (hf.comp continuous_snd)
  have d : Continuous (fun z => β * gram A z) := continuous_const.mul (gramCont A hc)
  have hcF (n : ℕ) : Continuous (F n) := c.mul ((d.pow n).div_const _)
  have hB (z : X × X) : HasSum (fun n => B n z) (|f z.1 * f z.2| * Real.exp |β * gram A z|) :=
    expExpansion _ _
  have hInt : Integrable (fun z => ∑' n, B n z) (μ.prod μ) := by
    simp_rw [fun z => (hB z).tsum_eq]
    exact (c.abs.mul d.abs.rexp).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hs : HasSum (fun n => ∫ z, F n z ∂μ.prod μ)
      (∫ z, f z.1 * f z.2 * Real.exp (β * gram A z) ∂μ.prod μ) := by
    refine hasSum_integral_of_dominated_convergence (F := F) B
      (fun n => (hcF n).aestronglyMeasurable) ?_
      (Filter.Eventually.of_forall fun z => (hB z).summable) hInt
      (Filter.Eventually.of_forall fun z => expExpansion _ _)
    intro n
    filter_upwards with z
    simp [F, B, Real.norm_eq_abs, abs_mul]
  refine hs.nonneg (fun n => ?_)
  have he (z : X × X) : F n z = (β^n / n.factorial) * (f z.1 * f z.2 * (gram A z)^n) := by
    unfold F
    rw [mul_pow]
    ring
  simp_rw [he]
  rw [integral_const_mul]
  exact mul_nonneg (by positivity) (gramPower μ A hc n f hf)

theorem linkGram (x y : Q) : coord 0 (x * y⁻¹) = ∑ i, coord i x * coord i y := by
  have hn : ‖y.val‖ = 1 := mem_sphere_zero_iff_norm.mp y.property
  change (x.val * (y.val)⁻¹).re = _
  rw [Quaternion.inv_def, Quaternion.normSq_eq_norm_mul_self, hn]
  simp [Quaternion.re_mul, Fin.sum_univ_succ, coord]
  ring

theorem kinetic {β : ℝ} (hb : 0 ≤ β) (f : X → ℝ) (hf : Continuous f)
    (U : I → X → Q) (hu : ∀ i, Continuous (U i)) :
    0 ≤ ∫ z, f z.1 * f z.2 * Real.exp (β * ∑ i, coord 0 (U i z.1 * (U i z.2)⁻¹)) ∂μ.prod μ := by
  have h := gramExponential μ (fun ie : I × Fin 4 => fun x => coord ie.2 (U ie.1 x))
    (fun ie => (continuous_coord ie.2).comp (hu ie.1)) hb f hf
  simpa only [linkGram, gram, Fintype.sum_prod_type] using h

#print axioms kinetic
#print axioms gramCont
#print axioms gramPower
#print axioms expExpansion
#print axioms gramExponential
#print axioms linkGram
end YMTraceBox

