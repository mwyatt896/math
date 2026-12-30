import YMSeedCompensate

open MeasureTheory Finset Function YMRotations YMLiftCost
noncomputable section
namespace YMSeed.Haar
local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)

theorem scalar (x : ℝ) (h : -1 ≤ x) :
    |1 - (1+x) * Real.exp (-x)| ≤ x^2 := by
  have lo : (1+x) * Real.exp (-x) ≤ 1 := by
    have hh : 1 + x ≤ Real.exp x := by linarith [Real.add_one_le_exp x]
    refine le_trans (mul_le_mul_of_nonneg_right hh (Real.exp_pos _).le) ?_
    rw [← Real.exp_add,add_neg_cancel,Real.exp_zero]
  have he : 1-x ≤ Real.exp (-x) := by linarith [Real.add_one_le_exp (-x)]
  have hm := mul_le_mul_of_nonneg_left he (by linarith : 0 ≤ 1+x)
  rw [abs_of_nonneg (sub_nonneg.mpr lo)]
  nlinarith

theorem error (u t β : ℝ) (hu : |u| ≤ 1) (ht : |t| ≤ 21) (hb : |β| ≤ 1/21) :
    |(u - β/4) - (u - β/4) * (1 + β*t) * Real.exp (-(β*t))| ≤ 447*β^2 := by
  have hw : |β*t| ≤ 1 := by
    rw [abs_mul]
    exact (mul_le_mul hb ht (abs_nonneg _) (by norm_num)).trans (by norm_num)
  have h₁ : |u - β/4| ≤ 85/84 := by
    refine (abs_sub _ _).trans ?_
    rw [abs_div,abs_of_pos (by norm_num : (0:ℝ)<4)]
    linarith
  have h₂ := scalar (β*t) (abs_le.mp hw).1
  have h₃ : t^2 ≤ 441 := by
    have h := pow_le_pow_left₀ (abs_nonneg t) ht 2
    rwa [sq_abs,show (21:ℝ)^2 = 441 by norm_num] at h
  rw [mul_assoc (u - β/4), ← mul_one (u - β/4)] -- both terms
  have he : (u - β / 4) * 1 - (u - β / 4) * 1 * ((1 + β * t) * Real.exp (-(β * t))) =
      (u - β / 4) * (1 - (1 + β * t) * Real.exp (-(β*t))) := by ring
  rw [he,abs_mul]
  refine (mul_le_mul h₁ h₂ (abs_nonneg _) (by norm_num)).trans ?_
  rw [mul_pow]
  nlinarith [mul_le_mul_of_nonneg_left h₃ (sq_nonneg β),sq_nonneg β]

theorem absExpectation {X : Type} [MeasurableSpace X] (ν : Measure X)
    [IsProbabilityMeasure ν] (f : X → ℝ) (C : ℝ) (hf : ∀ x, |f x| ≤ C) :
    |∫ x, f x ∂ν| ≤ C := by
  have hh : ∀ᵐ x ∂ν, ‖f x‖ ≤ C := ae_of_all ν (fun x => by simpa using hf x)
  simpa using norm_integral_le_of_norm_le_const hh

variable {L P : Type} [DecidableEq L] [Fintype L] [Fintype P]
  (S : P → Square L) (inj : Injective (fun i => edges (S i)))
  (deg : ∀ e, (univ.filter (fun p => e ∈ edges (S p))).card ≤ 6)
local notation "H" => YMHaar.normalized (L → Q)
local notation "A" => energy S univ

omit [Fintype L] in
include deg in
theorem halo (i : P) (U : L → Q) : |energy S (active S i) U| ≤ 21 := by
  refine (abs_sum_le_sum_abs _ _).trans
    ((sum_le_sum (s := active S i) fun p _ => traceBound S p U).trans ?_)
  simpa using (show ((active S i).card:ℝ) ≤ 21 from by exact_mod_cast count S deg i)

omit [Fintype L] in
theorem contCorrection (i : P) (β : ℝ) : Continuous (correction S i β) := by
  have h := contEnergy S (active S i)
  exact (((traceContinuous (S i)).sub continuous_const).mul
    (continuous_const.add (continuous_const.mul h))).mul (continuous_const.mul h).neg.rexp

include inj deg in
theorem localBound (i : P) (β : ℝ) :
    |(∫ U, trace (S i) U ∂YMMeasure.law H (fun U => β * A U)) - β/4| ≤ 447*β^2 := by
  let ν := YMMeasure.law H (fun U => β * A U)
  letI : IsProbabilityMeasure ν := YMMeasure.probability H _ (continuous_const.mul (contEnergy S _))
  by_cases hb : |β| ≤ 1/21
  · have he := absExpectation ν (fun U => (trace (S i) U - β/4) - correction S i β U)
      (447*β^2) (fun U => error _ _ _ (traceBound S i U) (halo S deg i U) hb)
    have hi : Integrable (trace (S i)) ν := YMReference.ic ν (traceContinuous (S i))
    have hi' : Integrable (correction S i β) ν := YMReference.ic ν (contCorrection S i β)
    have hz : (∫ U, correction S i β U ∂ν) = 0 := exactCorrection S inj i β
    erw [integral_sub (hi.sub (integrable_const _)) hi',hz,sub_zero,
      integral_sub hi (integrable_const _),integral_const,probReal_univ,one_smul] at he
    exact he
  · have h := absExpectation ν _ 1 (traceBound S i)
    change |(∫ U, trace (S i) U ∂ν) - β/4| ≤ 447*β^2
    refine (abs_sub _ _).trans ?_
    rw [abs_div,abs_of_pos (by norm_num : (0:ℝ)<4)]
    nlinarith [sq_nonneg (|β|-1/21),sq_abs β]

#print axioms scalar
#print axioms error
#print axioms absExpectation
#print axioms halo
#print axioms contCorrection
#print axioms localBound
end YMSeed.Haar
