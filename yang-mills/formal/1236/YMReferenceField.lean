import YMReferenceTilt
import YMShiftLaw
import Mathlib.MeasureTheory.Integral.Pi

open MeasureTheory TopologicalSpace Function Finset
noncomputable section
namespace YMReference
variable {G : Type} [TopologicalSpace G] [CompactSpace G] [MeasurableSpace G]
  [BorelSpace G]

theorem lawSet (ρ : Measure G) [IsProbabilityMeasure ρ] (b : G → ℝ) (hb : Continuous b)
    (s : Set G) (hs : MeasurableSet s) :
    YMMeasure.law ρ b s = ENNReal.ofReal
      ((∫ x in s, Real.exp (b x) ∂ρ) / (∫ x, Real.exp (b x) ∂ρ)) := by
  rw [YMMeasure.law, withDensity_apply _ hs, ← integral_div]
  exact (ofReal_integral_eq_lintegral_ofReal
    ((YMWeight.weight_integrable ρ b hb).restrict.div_const _)
    (Filter.Eventually.of_forall fun x =>
      div_nonneg (Real.exp_pos _).le (YMWeight.partition_pos ρ b hb).le)).symm

/-- The product of individually tilted laws is exactly the law of their summed field. -/
theorem productLaw {I : Type} [Fintype I] [SecondCountableTopology G]
    (μ : I → Measure G) [∀ i, IsProbabilityMeasure (μ i)]
    (b : I → G → ℝ) (hb : ∀ i, Continuous (b i)) :
    Measure.pi (fun i => YMMeasure.law (μ i) (b i)) =
      YMMeasure.law (Measure.pi μ) (fun x => ∑ i, b i (x i)) := by
  letI : ∀ i, IsProbabilityMeasure (YMMeasure.law (μ i) (b i)) :=
    fun i => YMMeasure.probability _ _ (hb i)
  apply Measure.pi_eq
  intro s hs
  rw [lawSet (Measure.pi μ) (fun x => ∑ i, b i (x i)) (continuous_finsetSum _ fun i _ => (hb i).comp (continuous_apply i))
    _ (MeasurableSet.univ_pi hs)]
  simp only [lawSet _ _ (hb _) _ (hs _), Real.exp_sum, Measure.restrict_pi_pi]
  rw [integral_fintype_prod_eq_prod (μ := fun i => (μ i).restrict (s i))
        (fun i x => Real.exp (b i x)),
      integral_fintype_prod_eq_prod (μ := μ) (fun i x => Real.exp (b i x)),
      ← prod_div_distrib, ENNReal.ofReal_prod_of_nonneg]
  intro i _
  exact div_nonneg (integral_nonneg fun _ => (Real.exp_pos _).le)
    (YMWeight.partition_pos _ _ (hb i)).le

theorem nested (ρ : Measure G) [IsProbabilityMeasure ρ] (b S : G → ℝ) (hb : Continuous b)
    (hs : Continuous S) (f : G → ℝ) :
    (∫ x, f x ∂YMMeasure.law (YMMeasure.law ρ b) S) =
      ∫ x, f x ∂YMMeasure.law ρ (fun x => S x + b x) := by
  letI := YMMeasure.probability ρ b hb
  rw [YMLaw.integral_law _ S hs, YMLaw.integral_law ρ b hb, YMLaw.integral_law ρ b hb,
    div_div_div_cancel_right₀ (YMWeight.partition_pos _ _ hb).ne',
    YMLaw.integral_law ρ (fun x => S x + b x) (hs.add hb)]
  simp only [Real.exp_add, mul_assoc]

variable {n : ℕ} (μ : Fin (n+1) → Measure G) [∀ i, IsProbabilityMeasure (μ i)]
    (b : Fin (n+1) → G → ℝ) (hb : ∀ i, Continuous (b i))
    (S f : (Fin (n+1) → G) → ℝ)

include hb in
theorem predictorField (hs : Continuous S) :
    predictor (fun i => YMMeasure.law (μ i) (b i)) S f =
    predictor μ (fun x => S x + ∑ i, b i (x i)) f := by
  funext i x
  unfold predictor
  rw [nested (μ i) (b i) (fun v => S (update x i v)) (hb i) (hs.comp (continuous_const.update i continuous_id))]
  have e : (fun v => S (update x i v) + ∑ j, b j ((update x i v) j)) =
      fun v => S (update x i v) + b i v + ∑ j ∈ univ.erase i, b j (x j) := by
    funext v
    rw [← add_sum_erase univ _ (mem_univ i), update_self, ← add_assoc]
    exact congrArg (fun z => S (update x i v) + b i v + z) (sum_congr rfl fun j hj => by
      rw [update_of_ne (mem_erase.mp hj).1])
  rw [e, YMShiftLaw.shift _ (fun v => S (update x i v) + b i v)]

include hb in
/-- Arbitrarily strong external one-link fields do not change the comparison constant. -/
theorem fieldFloor [SecondCountableTopology G] [T2Space G] [Nonempty G]
    (hs : Continuous S) (hf : Continuous f) (B : ℝ) (hB : ∀ x, |S x| ≤ B) :
    let A := fun x => S x + ∑ i, b i (x i)
    let ν := YMMeasure.law (Measure.pi μ) A
    let r := fun i x => f x - predictor μ A f i x
    Real.exp (-2*B) * (∫ x, ∑ i, (r i x)^2 ∂ν) ≤
      ∫ x, (∑ i, r i x)^2 ∂ν := by
  letI : ∀ i, IsProbabilityMeasure (YMMeasure.law (μ i) (b i)) :=
    fun i => YMMeasure.probability _ _ (hb i)
  have h := localFloor (fun i => YMMeasure.law (μ i) (b i)) S f hs hf B hB
  dsimp only at h ⊢
  rw [predictorField μ b hb S f hs, productLaw μ b hb] at h
  have cb : Continuous (fun x : Fin (n+1) → G => ∑ i, b i (x i)) :=
    continuous_finsetSum _ fun i _ => (hb i).comp (continuous_apply i)
  rw [nested _ _ _ cb hs, nested _ _ _ cb hs] at h
  exact h
#print axioms lawSet
#print axioms productLaw
#print axioms nested
#print axioms predictorField
#print axioms fieldFloor
end YMReference
