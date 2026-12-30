import YMSector
import Mathlib.Analysis.InnerProductSpace.Adjoint

/-! One-step physical gap criterion adapted to the public complex projection
and diagonal fields of YangMills.EnergyMomentumMeasure in Wightman.lean,
November 4 release. This file states only the laws used in the proof.
The upstream development is not imported. -/
open MeasureTheory
open scoped InnerProductSpace

namespace YMSectorPVM

structure Data (P E : Type*) [MeasurableSpace P] [NormedAddCommGroup E]
    [InnerProductSpace ℂ E] [CompleteSpace E] where
  projection : Set P → E →L[ℂ] E
  empty : projection ∅ = 0
  univ : projection Set.univ = ContinuousLinearMap.id ℂ _
  intersection {left right : Set P} :
    MeasurableSet left → MeasurableSet right →
      (projection left).comp (projection right) = projection (left ∩ right)
  selfAdjoint {region : Set P} :
    MeasurableSet region → (projection region).adjoint = projection region
  diagonal : E → Measure P
  finite (state : E) : IsFiniteMeasure (diagonal state)
  diagonalIdentity {region : Set P} (measurable : MeasurableSet region)
      (state : E) : ((diagonal state).real region : ℂ) = ⟪state,projection region state⟫_ℂ

attribute [instance] Data.finite
variable {P E : Type*} [MeasurableSpace P] [NormedAddCommGroup E]
    [InnerProductSpace ℂ E] [CompleteSpace E] {T : E →L[ℂ] E}

theorem mass (D : Data P E) (x : E) :
    (D.diagonal x).real Set.univ = ‖x‖^2 := by
  have h := congrArg Complex.re (D.diagonalIdentity MeasurableSet.univ x)
  rw [D.univ, ContinuousLinearMap.id_apply, Complex.ofReal_re] at h
  exact h.trans (norm_sq_eq_re_inner (𝕜 := ℂ) x).symm

theorem zeroMass (D : Data P E) {s : Set P} (hs : MeasurableSet s) (x : E) :
    D.diagonal x s = 0 ↔ D.projection s x = 0 := by
  have e : D.projection s (D.projection s x) = D.projection s x := by
    rw [← ContinuousLinearMap.comp_apply, D.intersection hs hs, Set.inter_self]
  have h := D.diagonalIdentity hs x
  have hh : ((D.diagonal x).real s : ℂ) = ⟪D.projection s x, D.projection s x⟫_ℂ := by
    have h1 := (D.projection s).adjoint_inner_left (D.projection s x) x
    rw [D.selfAdjoint hs, e] at h1
    exact h.trans h1.symm
  rw [← measureReal_eq_zero_iff, ← Complex.ofReal_eq_zero, hh, inner_self_eq_zero]

theorem support (D : Data P E) (cone : Set P) (hc : MeasurableSet cone)
    (pos : D.projection coneᶜ = 0) (energy : P → ℝ) (h : ∀ p ∈ cone, 0 ≤ energy p) :
    ∀ x, ∀ᵐ p ∂D.diagonal x, 0 ≤ energy p := by
  intro x
  have z : D.diagonal x coneᶜ = 0 := (zeroMass D hc.compl x).mpr (by rw [pos]; rfl)
  filter_upwards [measure_eq_zero_iff_ae_notMem.mp z] with p hp
  exact h p (by simpa using hp)

theorem localized (D : Data P E) {s : Set P} (hs : MeasurableSet s) (x : E) :
    ∀ᵐ p ∂D.diagonal (D.projection s x), p ∈ s := by
  have z : D.diagonal (D.projection s x) sᶜ = 0 := by
    apply (zeroMass D hs.compl _).mpr
    rw [← ContinuousLinearMap.comp_apply, D.intersection hs.compl hs, Set.compl_inter_self, D.empty]
    rfl
  filter_upwards [measure_eq_zero_iff_ae_notMem.mp z] with p hp
  simpa using hp

theorem laplaceIntegral (D : Data P E) {h : ℝ} (hh : 0 < h)
    (energy : P → ℝ) (he : Measurable energy)
    (hp : ∀ x, ∀ᵐ p ∂D.diagonal x, 0 ≤ energy p) (x : E) :
    Integrable (fun p => Real.exp (-h * energy p)) (D.diagonal x) := by
  apply Integrable.mono' (integrable_const (1:ℝ))
  · exact ((measurable_const.mul he).exp.aestronglyMeasurable)
  · filter_upwards [hp x] with p hp'
    rw [Real.norm_eq_abs, abs_of_pos (Real.exp_pos _)]
    exact Real.exp_le_one_iff.mpr (mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hh.le) hp')

theorem fixedSupport (D : Data P E) {h : ℝ} (hh : 0 < h)
    (energy : P → ℝ) (he : Measurable energy)
    (hp : ∀ x, ∀ᵐ p ∂D.diagonal x, 0 ≤ energy p)
    (law : ∀ x, (∫ p, Real.exp (-h * energy p) ∂D.diagonal x) = (⟪T x,x⟫_ℂ).re)
    (y : E) (hy : T y = y) : ∀ᵐ p ∂D.diagonal y, energy p = 0 := by
  have le : (fun p => Real.exp (-h * energy p)) ≤ᵐ[D.diagonal y] fun _ => (1:ℝ) := by
    filter_upwards [hp y] with p hp'
    exact Real.exp_le_one_iff.mpr (mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hh.le) hp')
  have eq := (integral_eq_iff_of_ae_le (laplaceIntegral D hh energy he hp y)
      (integrable_const (1:ℝ)) le).mp (by
        rw [law, hy, integral_const, smul_eq_mul, mass, mul_one]
        exact (norm_sq_eq_re_inner (𝕜 := ℂ) y).symm)
  filter_upwards [eq] with p hp'
  have h0 : Real.exp (-h * energy p) = Real.exp 0 := hp'.trans Real.exp_zero.symm
  exact (mul_eq_zero.mp (Real.exp_injective h0)).resolve_left (neg_ne_zero.mpr hh.ne')

/-- Only a single physical time is needed for the spectral identification.
The orthogonality condition concerns all fixed vectors. -/
theorem exclusion (D : Data P E) {h q : ℝ} (hh : 0 < h) (hq : 0 < q)
    (test : ∀ x : E, (∀ y : E, T y = y → ⟪y,x⟫_ℂ = 0) → (⟪T x,x⟫_ℂ).re ≤ q * ‖x‖^2)
    (energy : P → ℝ) (he : Measurable energy)
    (hp : ∀ x, ∀ᵐ p ∂D.diagonal x, 0 ≤ energy p)
    (law : ∀ x, (∫ p, Real.exp (-h * energy p) ∂D.diagonal x) = (⟪T x,x⟫_ℂ).re) :
    D.projection {p | energy p ∈ Set.Ioo 0 (-Real.log q / h)} = 0 := by
  let s := {p | energy p ∈ Set.Ioo 0 (-Real.log q / h)}
  have hs : MeasurableSet s := he measurableSet_Ioo
  ext w
  let x := D.projection s w
  have orth : ∀ y : E, T y = y → ⟪y,x⟫_ℂ = 0 := by
    intro y hy
    have z : D.diagonal y s = 0 := by
      apply measure_eq_zero_iff_ae_notMem.mpr
      filter_upwards [fixedSupport D hh energy he hp law y hy] with p hp'
      intro hmem
      exact hmem.1.ne hp'.symm
    have zy := (zeroMass D hs y).mp z
    unfold x
    rw [← (D.projection s).adjoint_inner_left w y, D.selfAdjoint hs, zy, inner_zero_left]
  have strict : ∀ᵐ p ∂D.diagonal x, q < Real.exp (-h * energy p) := by
    filter_upwards [localized D hs w] with p hp'
    have l := (lt_div_iff₀ hh).mp hp'.2
    exact (Real.log_lt_iff_lt_exp hq).mp (by linarith)
  have le : (fun _ => q) ≤ᵐ[D.diagonal x] fun p => Real.exp (-h * energy p) :=
    strict.mono (fun _ h => h.le)
  have ci : Integrable (fun _ => q) (D.diagonal x) := integrable_const q
  have li := laplaceIntegral D hh energy he hp x
  have equality := (integral_eq_iff_of_ae_le ci li le).mp (le_antisymm
      (integral_mono_ae ci li le) (by
        rw [law, integral_const, smul_eq_mul, mass, mul_comm]
        exact test x orth))
  have z : D.diagonal x Set.univ = 0 := by
    apply measure_eq_zero_iff_ae_notMem.mpr
    filter_upwards [strict, equality] with p hp' eq
    exact False.elim (hp'.ne eq)
  have zx := (zeroMass D MeasurableSet.univ x).mp z
  rw [D.univ, ContinuousLinearMap.id_apply] at zx
  exact zx

#print axioms mass
#print axioms zeroMass
#print axioms support
#print axioms localized
#print axioms laplaceIntegral
#print axioms fixedSupport
#print axioms exclusion
end YMSectorPVM
