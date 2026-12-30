import YMWitness18Response
import YMLiftCostRepair
import Mathlib.Analysis.Complex.Trigonometric
open MeasureTheory YMRotations YMWitness18 YMLiftCost
noncomputable section
namespace YMRightInverse
local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)

theorem secant (x y K : ℝ) (h : |y| ≤ K) :
    (x * Real.exp y)^2 + x^2 ≤ 2*Real.cosh K * ((x * Real.exp y) * x) := by
  have hl := Real.exp_le_exp.mpr (abs_le.mp h).1
  have hu := Real.exp_le_exp.mpr (abs_le.mp h).2
  have hp := mul_nonneg (sub_nonneg.mpr hl) (sub_nonneg.mpr hu)
  have he : Real.exp (-K) * Real.exp K = 1 := by rw [← Real.exp_add, neg_add_cancel, Real.exp_zero]
  rw [Real.cosh_eq]
  have hr : Real.exp y ^ 2 + 1 ≤ (Real.exp K + Real.exp (-K)) * Real.exp y := by
    linarith
  linarith [mul_le_mul_of_nonneg_left hr (sq_nonneg x)]

variable {L P : Type} [DecidableEq L] [Fintype L] [Fintype P]
    (e : E ↪ L) (A B C D : P → L) (β : ℝ)

def weightSq (i : I) :=
  ∫ U, YMLiftCost.trace (embedded e i) U ^ 2 ∂YMLiftCost.μ A B C D β

theorem controlAny (S : Square L) (K : ℝ)
    (h : ∀ U, |YMLiftCost.outside A B C D β S U -
        YMLiftCost.score A B C D β U| ≤ K) :
    mass A B C D β S * (∫ U, YMLiftCost.trace S U ^ 2 ∂YMLiftCost.μ A B C D β) ≤
      Real.cosh K ^ 2 * pair A B C D β S (YMLiftCost.trace S) ^ 2 := by
  let ν := YMLiftCost.μ A B C D β
  letI : IsProbabilityMeasure ν := YMMeasure.wilsonProbability A B C D _ (continuous_coord 0) β
  let T := YMLiftCost.trace S
  let R := test A B C D β S
  have ht : Continuous T := YMWitness18.trace_cont _
  have hr : Continuous R := test_cont _ _ _ _ _ _
  have ig (f : (L → Q) → ℝ) (cf : Continuous f) : Integrable f ν :=
    cf.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have q : (∫ U, R U ^ 2 + T U ^ 2 ∂ν) ≤
      ∫ U, 2 * Real.cosh K * (R U * T U) ∂ν := by
    refine integral_mono (ig _ ((hr.pow 2).add (ht.pow 2)))
      (ig _ (continuous_const.mul (hr.mul ht))) (fun U => ?_)
    exact secant (T U) _ K (h U)
  rw [integral_add (ig (fun U => R U ^ 2) (hr.pow 2)) (ig (fun U => T U ^ 2) (ht.pow 2)), integral_const_mul] at q
  let m := mass A B C D β S
  let v := (∫ U, YMLiftCost.trace S U ^ 2 ∂YMLiftCost.μ A B C D β)
  let l := pair A B C D β S (YMLiftCost.trace S)
  change m + v ≤ 2 * Real.cosh K * l at q
  have hm : 0 < m := mass_pos _ _ _ _ _ _
  have hv : 0 ≤ v := integral_nonneg fun _ => sq_nonneg _
  change m * v ≤ Real.cosh K ^ 2 * l ^ 2
  linarith [pow_le_pow_left₀ (add_nonneg hm.le hv) q 2, sq_nonneg (m-v)]

theorem control (i : I) (K : ℝ)
    (h : ∀ U, |YMLiftCost.outside A B C D β (embedded e i) U -
        YMLiftCost.score A B C D β U| ≤ K) :
    mass A B C D β (embedded e i) * weightSq e A B C D β i ≤
      Real.cosh K ^ 2 * lead e A B C D β i ^ 2 := by
  exact controlAny A B C D β (embedded e i) K h

def scale (q : I → ℝ) (i : I) :=
  q i * Real.sqrt (mass A B C D β (embedded e i)) / lead e A B C D β i

theorem scaled (q : I → ℝ) (i : I) (K : ℝ)
    (h : ∀ U, |YMLiftCost.outside A B C D β (embedded e i) U -
        YMLiftCost.score A B C D β U| ≤ K) :
    (scale e A B C D β q i)^2 * weightSq e A B C D β i ≤
      Real.cosh K ^ 2 * q i ^ 2 := by
  rw [scale, div_pow, mul_pow, Real.sq_sqrt (mass_pos _ _ _ _ _ _).le,
    div_mul_eq_mul_div, div_le_iff₀ (sq_pos_of_pos (lead_pos _ _ _ _ _ _ _))]
  linarith [mul_le_mul_of_nonneg_left (control e A B C D β i K h) (sq_nonneg (q i))]

#print axioms secant
#print axioms controlAny
#print axioms control
#print axioms scaled
end YMRightInverse
