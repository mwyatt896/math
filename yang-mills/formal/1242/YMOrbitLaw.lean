import YMOrbitMoment
import Mathlib.Topology.ContinuousMap.Weierstrass
open MeasureTheory YMRotations YMOrbit
noncomputable section
namespace YMOrbitLaw
local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)
def W (x : ℝ) := Real.sqrt (1-x^2)
abbrev A := YMRadial.moment 0 0
def L (f : ℝ → ℝ) := (∫ q, f (coord 0 q) ∂μ) * A
def R (f : ℝ → ℝ) := ∫ x in (-1:ℝ)..1, f x * W x

theorem qi {f : ℝ → ℝ} (hf : Continuous f) :
    Integrable (fun q => f (coord 0 q)) μ :=
  (hf.comp (continuous_coord 0)).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)

theorem ri {f : ℝ → ℝ} (hf : Continuous f) :
    IntervalIntegrable (fun x => f x * W x) volume (-1) 1 :=
  (hf.mul (show Continuous W by unfold W; fun_prop)).intervalIntegrable _ _

theorem bounds (q : Q) : coord 0 q ∈ Set.Icc (-1:ℝ) 1 := by
  have h := YMRotations.unit q
  simp [Fin.sum_univ_succ] at h
  constructor <;> nlinarith [sq_nonneg (coord 1 q),sq_nonneg (coord 2 q),sq_nonneg (coord 3 q)]

theorem poly (p : Polynomial ℝ) : L p.eval = R p.eval := by
  induction p using Polynomial.induction_on' with
  | add p q hp hq =>
    unfold L R at *
    simp_rw [Polynomial.eval_add, add_mul]
    rw [integral_add (qi p.continuous) (qi q.continuous),
      intervalIntegral.integral_add (ri p.continuous) (ri q.continuous), add_mul, hp, hq]
  | monomial n a =>
    unfold L R W
    simp_rw [Polynomial.eval_monomial, mul_assoc]
    rw [integral_const_mul, intervalIntegral.integral_const_mul, mul_assoc]
    have h := YMOrbitMoment.equal n
    simp only [YMOrbitMoment.moment, YMRadial.moment, YMRadial.density,
       zero_mul, Real.exp_zero, mul_one] at h
    unfold A YMRadial.moment YMRadial.density
    simp only [zero_mul, Real.exp_zero, mul_one]
    rw [h]

#print axioms qi
#print axioms ri
#print axioms poly
#print axioms bounds
theorem compare (f g : ℝ → ℝ) (hf : Continuous f) (hg : Continuous g)
    (d : ℝ) (h : ∀ x ∈ Set.Icc (-1:ℝ) 1, f x ≤ g x + d) :
    L f ≤ L g + d*A ∧ R f ≤ R g + d*A := by
  constructor
  · unfold L
    rw [← add_mul]
    apply mul_le_mul_of_nonneg_right _ (YMRadial.mass_pos 0).le
    have t := integral_mono (qi hf) ((qi hg).add (integrable_const d)) (fun q => h _ (bounds q))
    simp only [Pi.add_apply] at t
    rw [integral_add (qi hg) (integrable_const d)] at t
    simpa using t
  · have hd : R (fun _ => d) = d*A := by
      unfold R
      rw [intervalIntegral.integral_const_mul]
      simp [A, YMRadial.moment, YMRadial.density, W]
    rw [← hd]
    unfold R
    rw [← intervalIntegral.integral_add (ri hg) (ri (show Continuous (fun _ : ℝ => d) from continuous_const))]
    apply intervalIntegral.integral_mono_on (by norm_num) (ri hf)
      ((ri hg).add (ri (show Continuous (fun _ : ℝ => d) from continuous_const)))
    intro x hx
    simpa [add_mul] using mul_le_mul_of_nonneg_right (h x hx) (show 0 ≤ W x from Real.sqrt_nonneg _)

#print axioms compare

/-- The complete normalized half-trace law, tested on all continuous functions. -/
theorem law (f : ℝ → ℝ) (hf : Continuous f) :
    (∫ q, f (coord 0 q) ∂YMOrbit.μ) * YMRadial.moment 0 0 =
       ∫ x in (-1:ℝ)..1, f x * Real.sqrt (1-x^2) := by
  change L f = R f
  by_contra ne
  have ha : 0 < A := YMRadial.mass_pos 0
  let d := |L f - R f| / 4 / A
  have hd : 0 < d := div_pos (div_pos (abs_pos.mpr (sub_ne_zero.mpr ne)) (by norm_num)) ha
  have he : d * A = |L f - R f| / 4 := div_mul_cancel₀ _ ha.ne'
  obtain ⟨p,hp⟩ := exists_polynomial_near_of_continuousOn (-1) 1 f hf.continuousOn d hd
  have hs := compare f p.eval hf p.continuous d (fun x hx => by linarith [(abs_lt.mp (hp x hx)).1])
  have ht := compare p.eval f p.continuous hf d (fun x hx => by linarith [(abs_lt.mp (hp x hx)).2])
  rcases le_total (L f) (R f) with h|h
  · rw [abs_of_nonpos (sub_nonpos.mpr h)] at he
    linarith [poly p, mul_pos hd ha]
  · rw [abs_of_nonneg (sub_nonneg.mpr h)] at he
    linarith [poly p, mul_pos hd ha]

#print axioms law
end YMOrbitLaw
