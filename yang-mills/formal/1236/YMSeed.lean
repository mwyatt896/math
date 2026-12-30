import YMResponse
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

open MeasureTheory
noncomputable section
namespace YMSeed
variable {X : Type} [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X]
  [BorelSpace X] (μ : Measure X) [IsProbabilityMeasure μ]

def pressure (A : X → ℝ) (β : ℝ) : ℝ :=
  Real.log (∫ x, Real.exp (β * A x) ∂μ)

def total (A : X → ℝ) (β : ℝ) : ℝ :=
  ∫ x, A x ∂YMMeasure.law μ (fun y => β * A y)

def variance (A : X → ℝ) (β : ℝ) : ℝ :=
  (∫ x, A x * A x ∂YMMeasure.law μ (fun y => β * A y)) - total μ A β * total μ A β

theorem logDerivative (A : X → ℝ) (ha : Continuous A) (β : ℝ) :
    HasDerivAt (pressure μ A) (total μ A β) β := by
  have h := YMIntegral.moment μ (fun _ => 1) (fun _ => 0) A
    continuous_const continuous_const ha β
  simp only [one_mul,zero_add] at h
  have hc : Continuous (fun y => β * A y) := continuous_const.mul ha
  have hh := h.log (YMWeight.partition_pos μ _ hc).ne'
  unfold total pressure
  rw [YMLaw.integral_law _ _ hc]
  simpa only [mul_comm (A _)] using hh

theorem totalDerivative (A : X → ℝ) (ha : Continuous A) (β : ℝ) :
    HasDerivAt (total μ A) (variance μ A β) β := by
  unfold variance total
  simpa only [zero_add] using YMResponse.response μ A (fun _ => 0)
    A ha continuous_const ha β

theorem continuousTotal (A : X → ℝ) (ha : Continuous A) :
    Continuous (total μ A) :=
  continuous_iff_continuousAt.mpr fun β => (totalDerivative μ A ha β).continuousAt

omit [BorelSpace X] [CompactSpace X] [TopologicalSpace X] in
theorem atZero (A : X → ℝ) : pressure μ A 0 = 0 := by
  simp [pressure]

theorem pressureFTC (A : X → ℝ) (ha : Continuous A) (β : ℝ) :
    pressure μ A β = ∫ b in (0:ℝ)..β, total μ A b := by
  have h := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := (0:ℝ)) (b := β)
    (f := pressure μ A) (f' := total μ A) (fun t _ => logDerivative μ A ha t)
    ((continuousTotal μ A ha).intervalIntegrable _ _)
  rwa [atZero, sub_zero, eq_comm] at h

#print axioms logDerivative
#print axioms totalDerivative
#print axioms continuousTotal
#print axioms atZero
#print axioms pressureFTC
end YMSeed
