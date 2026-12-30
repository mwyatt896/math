import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.MeasureTheory.Function.LocallyIntegrable
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

open MeasureTheory Filter Set
namespace YMIntegral
variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X]
  [BorelSpace X] (μ : Measure X) [IsFiniteMeasure μ]

theorem moment (F S A : X → ℝ) (hF : Continuous F) (hS : Continuous S)
    (hA : Continuous A) (t : ℝ) :
    HasDerivAt (fun u : ℝ => ∫ x, F x * Real.exp (S x + u * A x) ∂μ)
      (∫ x, F x * Real.exp (S x + t * A x) * A x ∂μ) t := by
  let f := fun (u : ℝ) (x : X) => F x * Real.exp (S x + u * A x)
  let g := fun (u : ℝ) (x : X) => f u x * A x
  have hf (u : ℝ) : Continuous (f u) :=
    hF.mul (hS.add (continuous_const.mul hA)).rexp
  have hg : Continuous (fun p : ℝ × X => g p.1 p.2) := by
    unfold g f
    fun_prop
  obtain ⟨C,hC⟩ := (isCompact_Icc (a := t-1) (b := t+1) |>.prod
    (isCompact_univ (X := X))).exists_bound_of_continuousOn hg.continuousOn
  refine (hasDerivAt_integral_of_dominated_loc_of_deriv_le
    (F := f) (F' := g) (bound := fun _ => C)
    (Icc_mem_nhds (sub_lt_self t zero_lt_one) (lt_add_one t))
    (Eventually.of_forall fun u => (hf u).aestronglyMeasurable)
    ((hf t).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))
    ((hf t).mul hA).aestronglyMeasurable
    (ae_of_all μ fun x u hu => hC (u,x) ⟨hu,mem_univ _⟩)
    (integrable_const C) (ae_of_all μ ?_)).2
  intro x u _
  simpa [f, g, mul_assoc] using
    ((((hasDerivAt_id' u).mul_const (A x)).const_add (S x)).exp.const_mul (F x))

#print axioms moment
end YMIntegral
