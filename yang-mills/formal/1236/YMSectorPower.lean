import YMSectorOperator

/-! Multiplicativity of the one-time step on spectral measures. -/
open MeasureTheory
open scoped InnerProductSpace
noncomputable section
namespace YMSectorPower
open YMSectorPVM YMSectorOperator

variable {P E : Type*} [MeasurableSpace P] [NormedAddCommGroup E]
    [InnerProductSpace ℂ E] [CompleteSpace E]

theorem weightedLayer (μ : Measure P) [IsFiniteMeasure μ] (f : P → ℝ)
    (hf : Measurable f) (lo : ∀ p, 0 ≤ f p) (up : ∀ᵐ p ∂μ, f p ≤ 1) (n : ℕ) :
    (∫ t in Set.Ioc (0:ℝ) 1, ∫ p in {p | t ≤ f p}, f p ^ n ∂μ) =
      ∫ p, f p ^ (n+1) ∂μ := by
  let r := fun p => ENNReal.ofReal (f p ^ n)
  let ν := μ.withDensity r
  have mr : Measurable r := (hf.pow_const n).ennreal_ofReal
  have hi : Integrable (fun p => f p ^ n) μ := by
    apply Integrable.mono' (integrable_const (1:ℝ)) (hf.pow_const n).aestronglyMeasurable
    filter_upwards [up] with p l
    rw [Real.norm_eq_abs, abs_of_nonneg (pow_nonneg (lo p) _)]
    exact pow_le_one₀ (lo p) l
  haveI : IsFiniteMeasure ν :=
    isFiniteMeasure_withDensity_ofReal hi.2
  have hv : f ≤ᵐ[ν] fun _ => (1:ℝ) :=
    (withDensity_absolutelyContinuous μ r).ae_le up
  have hf' : Integrable f ν := by
    apply Integrable.mono' (integrable_const (1:ℝ)) hf.aestronglyMeasurable
    filter_upwards [hv] with p l
    rw [Real.norm_eq_abs, abs_of_nonneg (lo p)]
    exact l
  have hset (t : ℝ) : (∫ p in {p | t ≤ f p}, f p ^ n ∂μ) = ν.real {p | t ≤ f p} := by
    unfold ν
    rw [integral_eq_lintegral_of_nonneg_ae (Filter.Eventually.of_forall (fun p => pow_nonneg (lo p) n))
      hi.restrict.1, Measure.real, withDensity_apply r (measurableSet_le measurable_const hf)]
  simp_rw [hset]
  rw [← hf'.integral_eq_integral_Ioc_meas_le (Filter.Eventually.of_forall lo) hv]
  unfold ν
  rw [integral_withDensity_eq_integral_toReal_smul mr
    (Filter.Eventually.of_forall (fun p => ENNReal.ofReal_lt_top))]
  apply integral_congr_ae
  filter_upwards with p
  simp only [r, ENNReal.toReal_ofReal (pow_nonneg (lo p) _), smul_eq_mul, pow_succ]

theorem restricted (D : Data P E) {f : P → ℝ} (hf : Measurable f)
    (lo : ∀ p, 0 ≤ f p) (up : ∀ x, ∀ᵐ p ∂D.diagonal x, f p ≤ 1)
    (x : E) (n : ℕ) {s : Set P} (hs : MeasurableSet s) :
    ⟪((operator D hf)^n) x, D.projection s x⟫_ℂ =
      Complex.ofReal (∫ p in s, f p ^ n ∂D.diagonal x) := by
  induction n generalizing s with
  | zero =>
    simp only [pow_zero, one_apply_eq_self, setIntegral_const, smul_eq_mul, mul_one]
    exact (D.diagonalIdentity hs x).symm
  | succ n ih =>
    have e (t : ℝ) : layer D f ((operator D hf ^ n) x) (D.projection s x) t =
        Complex.ofReal (∫ p in {p | t ≤ f p}, f p ^ n ∂(D.diagonal x).restrict s) := by
      have ht : MeasurableSet {p | t ≤ f p} := measurableSet_le measurable_const hf
      have h := (D.projection {p | t ≤ f p}).adjoint_inner_left
        (D.projection s x) ((operator D hf ^ n) x)
      rw [D.selfAdjoint ht] at h
      unfold layer
      rw [h, ← ContinuousLinearMap.comp_apply, D.intersection ht hs,
        ih (ht.inter hs), Measure.restrict_restrict ht]
    rw [pow_succ', mul_apply_eq_comp, matrix]
    simp_rw [e]
    rw [integral_complex_ofReal, weightedLayer _ _ hf lo (ae_restrict_of_ae (up x))]

theorem power (D : Data P E) {f : P → ℝ} (hf : Measurable f)
    (lo : ∀ p, 0 ≤ f p) (up : ∀ x, ∀ᵐ p ∂D.diagonal x, f p ≤ 1)
    (x : E) (n : ℕ) :
    ⟪((operator D hf)^n) x,x⟫_ℂ = Complex.ofReal (∫ p, f p ^ n ∂D.diagonal x) := by
  have e := restricted D hf lo up x n MeasurableSet.univ
  rw [D.univ, ContinuousLinearMap.id_apply, Measure.restrict_univ] at e
  exact e

theorem times (D : Data P E) {h : ℝ} (hh : 0 < h)
    (energy : P → ℝ) (he : Measurable energy)
    (hp : ∀ x, ∀ᵐ p ∂D.diagonal x, 0 ≤ energy p) :
    ∃ T : E →L[ℂ] E, T.IsPositive ∧ (∀ x, ‖T x‖ ≤ ‖x‖) ∧
      ∀ x (n : ℕ), (∫ p, Real.exp (-h * energy p)^n ∂D.diagonal x) = (⟪(T^n) x,x⟫_ℂ).re := by
  let f := fun p => Real.exp (-h * energy p)
  have hf : Measurable f := (measurable_const.mul he).exp
  have lo : ∀ p, 0 ≤ f p := fun _ => (Real.exp_pos _).le
  have up : ∀ x, ∀ᵐ p ∂D.diagonal x, f p ≤ 1 := by
    intro x
    filter_upwards [hp x] with p hpos
    exact Real.exp_le_one_iff.mpr (mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hh.le) hpos)
  refine ⟨operator D hf, ?_, operatorBound D hf, ?_⟩
  · apply (ContinuousLinearMap.isPositive_iff_complex _).mpr
    intro x
    have e := power D hf lo up x 1
    simp only [pow_one] at e
    rw [e]
    exact ⟨rfl, integral_nonneg lo⟩
  · intro x n
    rw [power D hf lo up]
    rfl

#print axioms weightedLayer
#print axioms restricted
#print axioms power
#print axioms times
end YMSectorPower
