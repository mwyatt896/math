import Physical1284
set_option autoImplicit false
noncomputable section
open YangMills MeasureTheory
open scoped InnerProductSpace
namespace Survival1296

def gain (q : ℝ) := (1-q)^2 * (1-q^2)
def weight (n : ℕ) (t : ℝ) := (1-t)^2 * t^n
def defect (m : ℕ → ℝ) (k : ℕ) := m k - 2*m (k+1) + m (k+2)

theorem point {q t : ℝ} (hq : 0 < q) (hu : q < 1) (ht : 0 ≤ t) (hl : t ≤ 1)
    (n : ℕ) :
    weight (n+2) t - q^2 * weight n t ≤
      (if q < t ∧ t < 1 then gain q else 0) := by
  have e : weight (n+2) t - q^2 * weight n t = (1-t)^2 * t^n * (t^2-q^2) := by
    unfold weight
    rw [pow_add]
    ring
  rw [e]
  split
  · next h =>
      have a : (1-t)^2*t^n ≤ (1-q)^2 := by
        calc
          _ ≤ (1-t)^2*1 := mul_le_mul_of_nonneg_left (pow_le_one₀ ht hl) (sq_nonneg _)
          _ ≤ _ := by rw [mul_one]; nlinarith [h.1]
      unfold gain
      exact mul_le_mul a (by nlinarith) (by nlinarith [h.1]) (sq_nonneg _)
  · next h =>
      by_cases h1 : t = 1
      · simp [h1]
      have a : t ≤ q := le_of_not_gt (fun l => h ⟨l,lt_of_le_of_ne hl h1⟩)
      exact mul_nonpos_of_nonneg_of_nonpos (by positivity) (by nlinarith)

variable {P : Type*} [MeasurableSpace P] (μ : Measure P) [IsFiniteMeasure μ]
variable (r : P → ℝ) (hr : Measurable r) (hp : ∀ᵐ p ∂μ, r p ∈ Set.Icc (0:ℝ) 1)
include hr hp
theorem powers (n : ℕ) : Integrable (fun p => r p ^ n) μ := by
  apply Integrable.mono' (integrable_const (1:ℝ))
  · exact (hr.pow_const n).aestronglyMeasurable
  filter_upwards [hp] with p h
  rw [Real.norm_eq_abs, abs_of_nonneg (pow_nonneg h.1 _)]
  exact pow_le_one₀ h.1 h.2

theorem stencil (n : ℕ) :
    Integrable (fun p => weight n (r p)) μ ∧
    (∫ p, weight n (r p) ∂μ) = defect (fun k => ∫ p, r p ^ k ∂μ) n := by
  have i := powers μ r hr hp
  have e : (fun p => weight n (r p)) =
      (fun p => r p ^ n - 2*r p ^ (n+1) + r p ^ (n+2)) := by
    funext p
    unfold weight
    rw [pow_add, pow_add]
    ring
  rw [e]
  refine ⟨((i n).sub ((i (n+1)).const_mul 2)).add (i (n+2)),?_⟩
  have jj : Integrable (fun p => r p ^ n - 2*r p ^ (n+1)) μ := (i n).sub ((i (n+1)).const_mul 2)
  rw [integral_add jj (i (n+2)),
      integral_sub (i n) ((i (n+1)).const_mul 2),integral_const_mul]
  rfl

theorem spectral {q : ℝ} (hq : 0 < q) (hu : q < 1) (n : ℕ) :
    let m := fun k : ℕ => ∫ p, r p ^ k ∂μ
    defect m (n+2) - q^2*defect m n ≤ μ.real {p | r p ∈ Set.Ioo q 1} * gain q := by
  dsimp only
  obtain ⟨ia,ea⟩ := stencil μ r hr hp (n+2)
  obtain ⟨ib,eb⟩ := stencil μ r hr hp n
  let s := {p | r p ∈ Set.Ioo q 1}
  have hs : MeasurableSet s := hr measurableSet_Ioo
  have h : (∫ p, weight (n+2) (r p) - q^2 * weight n (r p) ∂μ) ≤
      ∫ p, s.indicator (fun _ => gain q) p ∂μ := by
    apply integral_mono_ae (ia.sub (ib.const_mul (q^2)))
      ((integrable_const (gain q)).indicator hs)
    filter_upwards [hp] with p h
    simpa only [Pi.sub_apply, Set.indicator, s, Set.mem_setOf_eq, Set.mem_Ioo] using point hq hu h.1 h.2 n
  rw [integral_sub ia (ib.const_mul (q^2)),integral_const_mul,ea,eb,
      integral_indicator hs, setIntegral_const, smul_eq_mul] at h
  exact h

omit hr hp in
theorem physical {g : GaugeGroup} (A : WyattYM.Selection g) (x : A.T.Character)
    (w : A.space x) {q : ℝ} (hq : 0 < q) (hu : q < 1) (n : ℕ) :
    let ν := (A.measure x).diagonal w
    let m := fun k : ℕ => ∫ p, Real.exp (-1 * time p)^k ∂ν
    defect m (n+2) - q^2 * defect m n ≤
      ν.real {p | time p ∈ Set.Ioo 0 (-Real.log q)} * gain q := by
  dsimp only
  let D := WyattYM.resolution (A.measure x)
  let u := fun p => Real.exp (-1 * time p)
  have hi := YMSectorPVM.support D forwardCone WyattYM.coneMeasurable
    (A.sectorAxioms x).w0.positiveEnergy time WyattYM.nonneg w
  have hr' : Measurable u := (measurable_const.mul WyattYM.timeContinuous.measurable).exp
  have hp' : ∀ᵐ p ∂D.diagonal w, u p ∈ Set.Icc (0:ℝ) 1 := by
    filter_upwards [hi] with p h
    exact ⟨(Real.exp_pos _).le, Real.exp_le_one_iff.mpr (by linarith)⟩
  have e : {p | u p ∈ Set.Ioo q 1} = {p | time p ∈ Set.Ioo 0 (-Real.log q)} := by
    ext p
    simp only [Set.mem_setOf_eq, Set.mem_Ioo, u, ← Real.log_lt_iff_lt_exp hq,
      Real.exp_lt_one_iff]
    constructor <;> rintro ⟨a,b⟩ <;> constructor <;> linarith
  have t := spectral (D.diagonal w) u hr' hp' hq hu n
  dsimp only at t
  rw [e] at t
  exact t

#print axioms point
#print axioms powers
#print axioms stencil
#print axioms spectral
#print axioms physical
end Survival1296
