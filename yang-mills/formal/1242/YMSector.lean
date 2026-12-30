import YMPhasePilot
import YMTriangularEndpoint

/-! Physical gap criterion for finite positive spectral measures of arbitrary
states, including states with a vacuum component. The input is the one-step
bound on the fixed-space complement and a compatible Laplace law. -/
open MeasureTheory
open scoped RealInnerProductSpace

namespace YMSector
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    {T : E →L[ℝ] E} {P : Type*} [MeasurableSpace P]

theorem orthogonalOrbit (hT : T.IsPositive) (w : E) (n : ℕ) (y : E) (hy : T y = y) :
    ⟪y, (T^n) (w - T w)⟫ = 0 := by
  induction n with
  | zero =>
    simp only [pow_zero, one_apply_eq_self, inner_sub_right,
      ← hT.inner_left_eq_inner_right, hy, sub_self]
  | succ n ih =>
    rw [pow_succ', mul_apply_eq_comp, ← hT.inner_left_eq_inner_right, hy, ih]

theorem momentBound (hT : T.IsPositive) {q : ℝ} (hq : 0 < q)
    (test : ∀ x : E, (∀ y : E, T y = y → ⟪y,x⟫ = 0) → ⟪T x,x⟫ ≤ q * ‖x‖^2)
    (w : E) (n : ℕ) :
    ⟪(T^n) (w - T w), w - T w⟫ ≤ ‖w - T w‖^2 * q^n := by
  have hb := YMTriangularEndpoint.backward hT hq (w - T w) n (test _ (orthogonalOrbit hT w n))
  exact (le_abs_self _).trans ((abs_real_inner_le_norm _ _).trans
    ((mul_le_mul_of_nonneg_right hb (norm_nonneg _)).trans (by exact le_of_eq (by ring))))

/-- An unbounded sequence of dyadic scales amplifies positive weighted excess. -/
theorem weightedPowers {μ : Measure P} (f : P → ℝ) (a : P → ℝ)
    (hf : ∀ p, 0 ≤ f p) (ha : ∀ p, 0 ≤ a p)
    (hi : ∀ n : ℕ, Integrable (fun p => a p * f p ^ n) μ)
    (A : ℝ) (bound : ∀ k : ℕ, (∫ p, a p * f p ^ (2^k : ℕ) ∂μ) ≤ A) :
    ∀ᵐ p ∂μ, 0 < a p → f p ≤ 1 := by
  let F := fun p => max (a p * f p - a p) 0
  have ia : Integrable a μ := by simpa using hi 0
  have ib : Integrable (fun p => a p * f p) μ := by simpa using hi 1
  have fi : Integrable F μ := (ib.sub ia).pos_part
  have fn : 0 ≤ F := fun _ => le_max_right _ _
  have zero : (∫ p, F p ∂μ) = 0 := by
    refine le_antisymm ?_ (integral_nonneg fn)
    by_contra! h
    obtain ⟨k,hk⟩ := pow_unbounded_of_one_lt (A / ∫ p, F p ∂μ) (by norm_num : (1:ℝ) < 2)
    have low : (∫ p, (2:ℝ)^k * F p ∂μ) ≤ ∫ p, a p * f p ^ (2^k : ℕ) ∂μ := by
      apply integral_mono (fi.const_mul _) (hi _)
      intro p
      have step (j : ℕ) : (a p * f p ^ (2^j : ℕ))^2 = a p * (a p * f p ^ (2^(j+1) : ℕ)) := by
        rw [pow_succ (2:ℕ) j, pow_mul, mul_pow, sq (a p), mul_assoc]
      simpa only [F, pow_zero, pow_one] using YMPhasePilot.amplify (a p)
        (fun j => a p * f p ^ (2^j : ℕ)) (ha p) (fun _ => mul_nonneg (ha p) (pow_nonneg (hf p) _))
        (fun j => (step j).le) k
    rw [integral_const_mul] at low
    exact (not_lt_of_ge (low.trans (bound k))) ((div_lt_iff₀ h).mp hk)
  filter_upwards [(integral_eq_zero_iff_of_nonneg fn fi).mp zero] with p hp
  intro pos
  have le : a p * f p - a p ≤ 0 := (le_max_left _ _).trans hp.le
  exact (mul_le_mul_iff_right₀ pos).mp (by simpa using (sub_nonpos.mp le))

theorem weightedCutoff {μ : Measure P} (r : P → ℝ)
    (hr : ∀ p, 0 ≤ r p) {q : ℝ} (hq : 0 < q)
    (hi : ∀ n : ℕ, Integrable (fun p => (1 - r p)^2 * r p ^ n) μ)
    (A : ℝ) (bound : ∀ k : ℕ, (∫ p, (1 - r p)^2 * r p ^ (2^k : ℕ) ∂μ) ≤ A * q ^ (2^k : ℕ)) :
    ∀ᵐ p ∂μ, r p < 1 → r p ≤ q := by
  have transfer := weightedPowers (μ := μ) (fun p => r p / q) (fun p => (1 - r p)^2)
    (fun p => div_nonneg (hr p) hq.le) (fun p => sq_nonneg _) (by
      intro n
      simp only [div_pow, ← mul_div_assoc]
      exact (hi n).div_const _) A (by
      intro k
      simp only [div_pow, ← mul_div_assoc, integral_div]
      exact (div_le_iff₀ (pow_pos hq _)).mpr (bound k))
  filter_upwards [transfer] with p hp
  intro l
  simpa using (div_le_iff₀ hq).mp (hp (pow_pos (sub_pos.mpr l) 2))

theorem weightedLaw (hT : T.IsPositive) (w : E) {μ : Measure P} (r : P → ℝ)
    (hi : ∀ n : ℕ, Integrable (fun p => r p ^ n) μ)
    (law : ∀ n : ℕ, (∫ p, r p ^ n ∂μ) = ⟪(T^n) w,w⟫) (n : ℕ) :
    Integrable (fun p => (1-r p)^2 * r p ^ n) μ ∧
    (∫ p, (1-r p)^2 * r p ^ n ∂μ) = ⟪(T^n) (w-T w),w-T w⟫ := by
  have eq : (fun p => (1-r p)^2 * r p ^ n) =
      (fun p => r p ^ n - 2 * r p ^ (n+1) + r p ^ (n+2)) := by
    funext p
    ring
  rw [eq]
  have dif : Integrable (fun p => r p ^ n - 2 * r p ^ (n+1)) μ := (hi n).sub ((hi (n+1)).const_mul 2)
  refine ⟨dif.add (hi (n+2)), ?_⟩
  rw [integral_add dif (hi (n+2)), integral_sub (hi n) ((hi _).const_mul 2), integral_const_mul,
    law, law, law, YMPhasePilot.difference hT]

/-- No restriction of the vacuum component of w is required. The energy
measure may be a scalar diagonal of a momentum-space projection measure. -/
theorem exclude (hT : T.IsPositive) {h q : ℝ} (hh : 0 < h) (hq : 0 < q)
    (test : ∀ x : E, (∀ y : E, T y = y → ⟪y,x⟫ = 0) → ⟪T x,x⟫ ≤ q * ‖x‖^2)
    (w : E) (μ : Measure P) [IsFiniteMeasure μ] (energy : P → ℝ) (he : Measurable energy)
    (hp : ∀ᵐ p ∂μ, 0 ≤ energy p)
    (law : ∀ n : ℕ, (∫ p, Real.exp (-h * energy p)^n ∂μ) = ⟪(T^n) w,w⟫) :
    μ {p | energy p ∈ Set.Ioo 0 (-Real.log q / h)} = 0 := by
  let r := fun p => Real.exp (-h * energy p)
  have hr : ∀ p, 0 ≤ r p := fun p => (Real.exp_pos _).le
  have hi (n : ℕ) : Integrable (fun p => r p ^ n) μ := by
    apply Integrable.mono' (integrable_const (1:ℝ))
    · exact (((measurable_const.mul he).exp.pow_const n).aestronglyMeasurable)
    · filter_upwards [hp] with p hp'
      rw [Real.norm_eq_abs, abs_of_nonneg (pow_nonneg (hr p) n)]
      exact pow_le_one₀ (hr p) (Real.exp_le_one_iff.mpr (mul_nonpos_of_nonpos_of_nonneg
        (neg_nonpos.mpr hh.le) hp'))
  have hl := weightedLaw hT w r hi law
  have cut := weightedCutoff r hr hq (fun n => (hl n).1) (‖w - T w‖^2)
    (fun k => ((hl (2^k)).2.le.trans (momentBound hT hq test w _)))
  apply measure_eq_zero_iff_ae_notMem.mpr
  filter_upwards [cut] with p hcut
  intro hmem
  obtain ⟨pos,lt⟩ := hmem
  have lo : r p < 1 := Real.exp_lt_one_iff.mpr (mul_neg_of_neg_of_pos (neg_lt_zero.mpr hh) pos)
  have le := (Real.le_log_iff_exp_le hq).mpr (hcut lo)
  have bad := (lt_div_iff₀ hh).mp lt
  linarith

#print axioms orthogonalOrbit
#print axioms momentBound
#print axioms weightedPowers
#print axioms weightedCutoff
#print axioms weightedLaw
#print axioms exclude
end YMSector
