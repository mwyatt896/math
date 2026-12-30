import YMLiftCost

open MeasureTheory Function Finset YMRotations Metric
open scoped Quaternion
noncomputable section
namespace YMLiftCost

local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)

variable {E P : Type} [DecidableEq E] [Fintype P] [Fintype E]
variable (a b c d : P → E) (β : ℝ)

def predict (j : E) (f : (E → Q) → ℝ) (U : E → Q) :=
  ∫ u, f (update U j u) ∂YMColumn.link a b c d (coord 0) β j U
def r (j : E) (f : (E → Q) → ℝ) (U : E → Q) :=
  f U - predict a b c d β j f U

omit [Fintype E] in
theorem predict_blind (j : E) (f : (E → Q) → ℝ) (U : E → Q) (u : Q) :
    predict a b c d β j f (update U j u) = predict a b c d β j f U := by
  simp only [predict, YMColumn.link, update_idem]

theorem predict_cont (j : E) (f : (E → Q) → ℝ) (hf : Continuous f) :
    Continuous (predict a b c d β j f) := by
  let A := fun (U : E → Q) (u : Q) => score a b c d β (update U j u)
  have ha : Continuous A.uncurry := (score_cont a b c d β).comp (continuous_update j)
  have hu (U : E → Q) : Continuous (A U) :=
    (score_cont a b c d β).comp (continuous_const.update j continuous_id)
  have eq (U : E → Q) :
      predict a b c d β j f U =
      (∫ u, f (update U j u) * Real.exp (A U u) ∂YMHaar.normalized Q) /
        (∫ u, Real.exp (A U u) ∂YMHaar.normalized Q) :=
    YMLaw.integral_law _ _ (hu U) _
  rw [funext eq]
  have cont (F : (E → Q) → Q → ℝ) (hF : Continuous F.uncurry) :
      Continuous (fun U => ∫ u, F U u ∂YMHaar.normalized Q) := by
    simpa only [Measure.restrict_univ] using
      (continuous_parametric_integral_of_continuous (μ := YMHaar.normalized Q)
        hF isCompact_univ)
  exact (cont (fun U u => f (update U j u) * Real.exp (A U u))
    ((hf.comp (continuous_update j)).mul ha.rexp)).div
    (cont (fun U u => Real.exp (A U u)) ha.rexp)
    (fun U => (YMWeight.partition_pos _ _ (hu U)).ne')

theorem matched (S : Square E) (j : E) (hj : j ∈ edges S)
    (f : (E → Q) → ℝ) (hf : Continuous f) :
    (∫ U, test a b c d β S U * r a b c d β j f U ∂μ a b c d β) =
      ∫ U, test a b c d β S U * f U ∂μ a b c d β := by
  letI : IsProbabilityMeasure (μ a b c d β) :=
    YMMeasure.wilsonProbability a b c d _ (continuous_coord 0) β
  have hT := test_cont a b c d β S
  have hP := predict_cont a b c d β j f hf
  simp_rw [r, mul_sub]
  have hi : Integrable (fun U => test a b c d β S U * f U) (μ a b c d β) :=
    (hT.mul hf).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hi' : Integrable (fun U => test a b c d β S U * predict a b c d β j f U) (μ a b c d β) :=
    (hT.mul hP).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  rw [integral_sub hi hi',
    orthogonal a b c d β S j hj _ (predict_blind a b c d β j f), sub_zero]

def mass (S : Square E) :=
  ∫ U, test a b c d β S U ^ 2 ∂μ a b c d β

theorem mass_pos (S : Square E) : 0 < mass a b c d β S := by
  change 0 < ∫ U, test a b c d β S U ^ 2
    ∂YMMeasure.law (YMHaar.normalized (E → Q)) (score a b c d β)
  have hs := score_cont a b c d β
  rw [YMLaw.integral_law _ _ hs]
  apply div_pos _ (YMWeight.partition_pos _ _ hs)
  have h := ((test_cont a b c d β S).pow 2).mul hs.rexp
  apply h.integral_pos_of_hasCompactSupport_nonneg_nonzero
    (HasCompactSupport.of_compactSpace _)
    (fun U => mul_nonneg (sq_nonneg _) (Real.exp_pos _).le) (x := 1)
  have h1 : trace S 1 = 1 := by
    simp only [trace, YMProbeGauge.probe, Pi.one_apply, inv_one, mul_one]
    rfl
  exact mul_ne_zero (pow_ne_zero _ (by rw [test, h1, one_mul]; exact Real.exp_ne_zero _))
    (Real.exp_ne_zero _)

def coeffSq (S : Square E) (f : (E → Q) → ℝ) :=
  (∫ U, test a b c d β S U * f U ∂μ a b c d β)^2 / mass a b c d β S
def energy (j : E) (f : (E → Q) → ℝ) :=
  ∫ U, r a b c d β j f U ^ 2 ∂μ a b c d β

theorem coefficientBound (S : Square E) (j : E) (hj : j ∈ edges S)
    (f : (E → Q) → ℝ) (hf : Continuous f) :
    coeffSq a b c d β S f ≤ energy a b c d β j f := by
  unfold coeffSq
  rw [← matched a b c d β S j hj f hf, div_le_iff₀ (mass_pos a b c d β S), mul_comm]
  exact YMMeasure.wilsonCS a b c d (coord 0) (continuous_coord 0) β
    _ _ (test_cont a b c d β S) (hf.sub (predict_cont a b c d β j f hf))

#print axioms predict_blind
#print axioms predict_cont
#print axioms matched
#print axioms mass_pos
#print axioms coefficientBound
end YMLiftCost
