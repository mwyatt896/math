import YM.Slice.Reflection
import YM.Cells.Interior

/- A single positive interior selector gives a normalized Wilson law with
reflection positivity for the whole chosen half, simultaneously. -/
set_option autoImplicit false
noncomputable section
open YM YM.Lattice YM.Wilson YM.Cells MeasureTheory Filter
open scoped ComplexOrder
namespace Wyatt1248.Phase
variable {G : Gauge} {n : Side} (C : Cut n) (β : ℝ)

structure Selector (G : Gauge) where
  h : Config G n → ℝ
  interior : Interior C.sector (fun x => (h x : ℂ))
  lo : ℝ
  pos : 0 < lo
  below : ∀ x, lo ≤ h x

variable (s : Selector C G)

def w (x : Config G n) := s.h x * s.h (C.pullC G x)
def Z := ∫ x, w C s x ∂law G n β

theorem lower (x : Config G n) : s.lo ^ 2 ≤ w C s x := by
  rw [sq]
  exact mul_le_mul (s.below _) (s.below _) s.pos.le (s.pos.le.trans (s.below _))

theorem measurableW : Measurable (w C s) := by
  have hm : Measurable s.h := by
    simpa only [Function.comp_def,Complex.ofReal_re] using
      Complex.continuous_re.measurable.comp s.interior.borel
  exact hm.mul (hm.comp (continuous_pull _ _).measurable)

theorem iw : Integrable (w C s) (law G n β) := by
  obtain ⟨c,hc⟩ := s.interior.cost
  simp only [Complex.norm_real] at hc
  refine Integrable.of_bound (measurableW C s).aestronglyMeasurable (c*c)
    (Eventually.of_forall fun x => ?_)
  exact (norm_mul_le ..).trans (mul_le_mul (hc _) (hc _) (norm_nonneg _)
    ((norm_nonneg _).trans (hc x)))

theorem Zlower : s.lo^2 ≤ Z C β s := by
  have h := integral_mono (integrable_const (s.lo^2)) (iw C β s) (lower C s)
  simpa [Z] using h

theorem Zpos : 0 < Z C β s := lt_of_lt_of_le (pow_pos s.pos _) (Zlower C β s)

def tilt := (law G n β).withDensity (fun x => ENNReal.ofReal (w C s x / Z C β s))

theorem nn (x : Config G n) : 0 ≤ w C s x / Z C β s :=
  div_nonneg ((sq_nonneg _).trans (lower C s x)) (Zpos C β s).le

instance prob : IsProbabilityMeasure (tilt C β s) where
  measure_univ := by
    rw [tilt, withDensity_apply _ MeasurableSet.univ, setLIntegral_univ,
      ← ofReal_integral_eq_lintegral_ofReal ((iw C β s).div_const _)
        (Eventually.of_forall (nn C β s)), integral_div]
    change ENNReal.ofReal (Z C β s / Z C β s) = 1
    rw [div_self (Zpos C β s).ne', ENNReal.ofReal_one]

theorem tilted (F : Config G n → ℂ) :
    (∫ x, F x * star (F (C.pullC G x)) ∂tilt C β s) =
    (Z C β s : ℂ)⁻¹ * moment β (fun x =>
      ((s.h x : ℂ)*F x) * star ((s.h (C.pullC G x) : ℂ)*F (C.pullC G x))) := by
  unfold tilt moment
  rw [integral_withDensity_eq_integral_toReal_smul ((measurableW C s).div_const _).ennreal_ofReal,
    ← integral_const_mul]
  · apply integral_congr_ae
    filter_upwards with x
    rw [ENNReal.toReal_ofReal (nn C β s x), Complex.real_smul, Complex.ofReal_div,
      div_eq_mul_inv,w,Complex.ofReal_mul,star_mul',Complex.star_def,Complex.conj_ofReal]
    ring
  exact Eventually.of_forall fun _ => ENNReal.ofReal_lt_top

theorem positive (hb : 0 ≤ β) (F : Config G n → ℂ) (hf : Interior C.sector F) :
    0 ≤ ∫ x, F x * star (F (C.pullC G x)) ∂tilt C β s := by
  rw [tilted]
  have hz := Zpos C β s
  exact mul_nonneg (by positivity) (YM.Slice.reflected_positive C β hb _ (s.interior.times hf))

def regularize {h : Config G n → ℝ} (hi : Interior C.sector (fun x => (h x : ℂ)))
    (hn : ∀ x, 0 ≤ h x) {ρ : ℝ} (hr : 0 < ρ) : Selector C G where
  h x := h x + ρ
  interior := by
    simp only [Complex.ofReal_add]
    exact hi.plus (Interior.constant _ (ρ : ℂ))
  lo := ρ
  pos := hr
  below x := le_add_of_nonneg_left (hn x)

theorem pair (hb : 0 ≤ β) {F H : Config G n → ℂ} (hf : Interior C.sector F)
    (hh : Interior C.sector H) (a b : ℂ) :
    0 ≤ ∫ x, (a * F x + b * H x) *
      star (a * F (C.pullC G x) + b * H (C.pullC G x)) ∂tilt C β s :=
  positive C β s hb _ ((hf.scale a).plus (hh.scale b))

/-- Original measure can represent this tilt via the square root weight,
but its image of the tilted vacuum need not be constant. -/
theorem originalLaw (F : Config G n → ℝ) :
    (∫ x, F x ^ 2 ∂tilt C β s) =
      ∫ x, (Real.sqrt (w C s x / Z C β s) * F x) ^ 2 ∂law G n β := by
  unfold tilt
  rw [integral_withDensity_eq_integral_toReal_smul ((measurableW C s).div_const _).ennreal_ofReal]
  · apply integral_congr_ae
    filter_upwards with x
    rw [ENNReal.toReal_ofReal (nn C β s x), smul_eq_mul, mul_pow, Real.sq_sqrt (nn C β s x)]
  exact Eventually.of_forall fun _ => ENNReal.ofReal_lt_top

/-- Relative normalization test for removing a positive additive floor.
d is the increase in normalizer and e the change in the raw observable. -/
theorem relativeError {z d u e M : ℝ} (hz : 0 < z) (hd : 0 ≤ d)
    (hum : |u| ≤ M*z) (hem : |e| ≤ M*d) :
    |(u+e)/(z+d)-u/z| ≤ 2*M*d/(z+d) := by
  have hzd : 0 < z+d := by positivity
  have heq : (u+e)/(z+d)-u/z = (e - u/z*d)/(z+d) := by
    field_simp
    ring
  have hu : |u/z| ≤ M := by
    rw [abs_div, abs_of_pos hz]
    exact (div_le_iff₀ hz).mpr hum
  rw [heq,abs_div,abs_of_pos hzd]
  apply div_le_div_of_nonneg_right _ hzd.le
  apply (abs_sub _ _).trans
  rw [abs_mul,abs_of_nonneg hd]
  linarith [mul_le_mul_of_nonneg_right hu hd]

#print axioms relativeError
#print axioms regularize
#print axioms pair
#print axioms originalLaw
#print axioms lower
#print axioms measurableW
#print axioms iw
#print axioms Zpos
#print axioms nn
#print axioms Zlower
#print axioms prob
#print axioms tilted
#print axioms positive
end Wyatt1248.Phase
