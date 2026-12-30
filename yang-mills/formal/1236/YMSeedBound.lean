import YMSeedLocal
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic

open MeasureTheory Finset Function YMRotations YMLiftCost
noncomputable section
namespace YMSeed.Wilson
local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)
variable (n : ℕ) [NeZero n] (hn : 1 < n)

theorem meanBound (hn : 1 < n) (β : ℝ) : |mean n β - β/4| ≤ 447*β^2 := by
  let S := square n hn
  let ν := YMMeasure.wilson (a n) (b n) (c n) (d n) (coord 0) β
  letI : IsProbabilityMeasure ν := YMMeasure.wilsonProbability _ _ _ _ _ (continuous_coord 0) _
  have ht (p : Face n) : |(∫ U, trace (S p) U ∂ν) - β/4| ≤ 447 * β^2 :=
    Haar.localBound S (squareInj n hn) (degree n hn) p β
  have h := (abs_sum_le_sum_abs
    (fun p => (∫ U, trace (S p) U ∂ν) - β/4) univ).trans (sum_le_sum fun p _ => ht p)
  rw [sum_sub_distrib,sum_const,sum_const,nsmul_eq_mul,nsmul_eq_mul,card_univ] at h
  have hp : 0 < (Fintype.card (Face n):ℝ) := by
    rw [faceCount]
    have hn' : 0 < n := by omega
    positivity
  change |(∫ U, (∑ p, trace (S p) U) ∂ν) / (Fintype.card (Face n):ℝ) - β/4| ≤ _
  rw [integral_finsetSum _ (fun p _ => YMReference.ic _ (traceContinuous (S p))),
    div_sub' hp.ne',abs_div,abs_of_pos hp,div_le_iff₀ hp,mul_comm (447*β^2)]
  exact h

include hn
theorem twoMeanBound (β : ℝ) : |mean n β - mean (2*n) β| ≤ 894*β^2 := by
  rw [← sub_sub_sub_cancel_right (mean n β) (mean (2*n) β) (β/4)]
  exact (abs_sub _ _).trans ((add_le_add (meanBound n hn β)
    (meanBound (2*n) (by omega) β)).trans (by linarith))

theorem cubeBound (β : ℝ) (hβ : 0 ≤ β) :
    |delta n β| ≤ 28608 * (n:ℝ)^4 * β^3 := by
  have hc : Continuous (fun t => |mean n t - mean (2*n) t|) :=
    ((contMean n).sub (contMean (2*n))).abs
  have hd : Continuous (fun t : ℝ => 894 * t^2) := continuous_const.mul (continuous_id.pow _)
  have hi := intervalIntegral.integral_mono_on (μ := volume) hβ (hc.intervalIntegrable _ _)
    (hd.intervalIntegrable _ _) (fun t _ => twoMeanBound n hn t)
  rw [intervalIntegral.integral_const_mul,integral_pow] at hi
  rw [deltaFTC,abs_mul,abs_of_nonneg (by positivity : 0 ≤ 6 * (2*(n:ℝ))^4)]
  refine le_trans (mul_le_mul_of_nonneg_left
    ((intervalIntegral.abs_integral_le_integral_abs hβ).trans hi) (by positivity)) ?_
  norm_num
  linarith

theorem smallSeed (β : ℝ) (hβ : 0 ≤ β)
    (hs : 32040960 * (n:ℝ)^4 * β^3 ≤ 1) :
    delta n β ≤ 1/1120 := by
  linarith only [hs,(le_abs_self _).trans (cubeBound n hn β hβ)]

#print axioms meanBound
#print axioms twoMeanBound
#print axioms cubeBound
#print axioms smallSeed
end YMSeed.Wilson
