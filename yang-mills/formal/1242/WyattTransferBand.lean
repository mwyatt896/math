import WyattTransferPrice

/-! Direct spectral tests in narrow overlapping bands. Each band uses
its own scalar predictor and its own price floor. -/
open MeasureTheory YangMills WyattYM
open scoped InnerProductSpace
noncomputable section
namespace WyattTransfer

def band (s : ℝ) := {p : Spacetime | time p ∈ Set.Ioo (s / 4) s}

theorem bandMeasurable (s : ℝ) : MeasurableSet (band s) :=
  timeContinuous.measurable measurableSet_Ioo

theorem tanhFormula (t : ℝ) :
    (1 - Real.exp (-t)^2)/(1 + Real.exp (-t)^2) = Real.tanh t := by
  rw [Real.tanh_eq]
  have hp := Real.exp_pos t
  have hn := Real.exp_pos (-t)
  have he : Real.exp t * Real.exp (-t) = 1 := by rw [← Real.exp_add,add_neg_cancel,Real.exp_zero]
  apply (div_eq_div_iff (by positivity) (by positivity)).mpr
  linarith only [congrArg (fun u => u * Real.exp (-t)) he]

theorem scalarBand {q a b c : ℝ} (hq : 0 < q) (h1 : q < 1)
    (high : q * a < b) (sec : c + q * a ≤ (1+q)*b) :
    let y := q / (1+q^2)
    a - 4 * (y*b) + 2*(y^2*a+y^2*c) < (1-q^2)/(1+q^2)*a := by
  dsimp only
  have hD : 0 < 1 + q^2 := by positivity
  have pos : 0 < 2*q*(2+q^2-q) :=
    mul_pos (by positivity) (by linarith [sq_nonneg q])
  field_simp
  linarith only [mul_lt_mul_of_pos_left high pos, mul_le_mul_of_nonneg_left sec (sq_nonneg q)]

variable {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [NormedAddCommGroup F] [InnerProductSpace ℝ F]
    {T : E →L[ℂ] E}

theorem endpoint (x : E) (y : ℝ) :
    err T x ((y:ℂ) • x) =
      ‖x‖^2 - 4*(y*(⟪T x,x⟫_ℂ).re) + 2*(y^2*‖x‖^2+y^2*‖T x‖^2) := by
  rw [err, inner_smul_right, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
    zero_mul, sub_zero, map_smul, norm_smul, norm_smul, Complex.norm_real,
    Real.norm_eq_abs, mul_pow, mul_pow, sq_abs]

variable [CompleteSpace E]

theorem moments (D : YMSectorPVM.Data Spacetime E)
    (hp : ∀ x, ∀ᵐ p ∂D.diagonal x, 0 ≤ time p) {h s : ℝ} (hh : 0 < h)
    (hT : T.IsPositive)
    (law : ∀ x (n : ℕ), (∫ p, Real.exp (-h*time p)^n ∂D.diagonal x) = (⟪(T^n) x,x⟫_ℂ).re)
    (x : E) (hx : x ≠ 0) (wherein : ∀ᵐ p ∂D.diagonal x, p ∈ band s) :
    let q := Real.exp (-(h*s))
    q*‖x‖^2 < (⟪T x,x⟫_ℂ).re ∧
      ‖T x‖^2 + q*‖x‖^2 ≤ (1+q)*(⟪T x,x⟫_ℂ).re := by
  let q := Real.exp (-(h*s))
  let f := fun p => Real.exp (-h*time p)
  have low : ∀ᵐ p ∂D.diagonal x, q < f p := by
    filter_upwards [wherein] with p hs
    apply Real.exp_lt_exp.mpr
    linarith only [mul_lt_mul_of_pos_left hs.2 hh]
  have high : ∀ᵐ p ∂D.diagonal x, f p ≤ 1 := by
    filter_upwards [hp x] with p hpos
    exact Real.exp_le_one_iff.mpr (mul_nonpos_of_nonpos_of_nonneg (by linarith) hpos)
  have one : (∫ p, f p ∂D.diagonal x) = (⟪T x,x⟫_ℂ).re := by
    simpa only [f,pow_one] using law x 1
  have two : (∫ p, (f p)^2 ∂D.diagonal x) = ‖T x‖^2 := by
    have hl := law x 2
    rw [sq T] at hl
    change _ = (⟪T (T x),x⟫_ℂ).re at hl
    rw [hT.inner_left_eq_inner_right] at hl
    exact hl.trans (norm_sq_eq_re_inner (𝕜:=ℂ) _).symm
  have int : Integrable f (D.diagonal x) :=
    YMSectorPVM.laplaceIntegral D hh time timeContinuous.measurable hp x
  have ci : Integrable (fun _ => q) (D.diagonal x) := integrable_const _
  have si : Integrable (fun p => (f p)^2) (D.diagonal x) := by
    apply Integrable.mono' (integrable_const (1:ℝ)) (int.aestronglyMeasurable.pow 2)
    filter_upwards [high] with p h1
    rw [Real.norm_eq_abs, abs_of_nonneg (sq_nonneg _)]
    exact pow_le_one₀ (Real.exp_pos _).le h1
  have mass : (∫ _ : Spacetime, q ∂D.diagonal x) = q * ‖x‖^2 := by
    rw [integral_const,smul_eq_mul,YMSectorPVM.mass,mul_comm]
  change q*_ < _ ∧ _ + q*_ ≤ (1+q)*_
  constructor
  · by_contra! h
    have le := low.mono (fun _ ht => ht.le)
    have eq := (integral_eq_iff_of_ae_le ci int le).mp
      (le_antisymm (integral_mono_ae ci int le) (by rw [one,mass]; exact h))
    have z : D.diagonal x Set.univ = 0 := by
      apply measure_eq_zero_iff_ae_notMem.mpr
      filter_upwards [low,eq] with p ht he
      exact False.elim (ht.ne he)
    have zx := (YMSectorPVM.zeroMass D MeasurableSet.univ x).mp z
    rw [D.univ, ContinuousLinearMap.id_apply] at zx
    exact hx zx
  · have m := integral_mono_ae (si.add ci) (int.const_mul (1+q)) (by
      filter_upwards [low,high] with p h0 h1
      change (f p)^2 + q ≤ (1+q) * f p
      linarith only [mul_nonneg (sub_nonneg.mpr h0.le) (sub_nonneg.mpr h1)])
    simp only [Pi.add_apply] at m
    rw [integral_add si ci,integral_const_mul,two,mass,one] at m
    exact m

#print axioms bandMeasurable
#print axioms tanhFormula
#print axioms scalarBand
#print axioms endpoint
#print axioms moments
end WyattTransfer
