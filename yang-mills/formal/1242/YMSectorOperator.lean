import YMSectorPVM
import Mathlib.MeasureTheory.Integral.Layercake
import Mathlib.Analysis.InnerProductSpace.Dual
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap

/-! Construct a positive transfer from the public projection axioms via
layer sets. This operation does not require separability of the state space. -/
open MeasureTheory
open scoped InnerProductSpace
noncomputable section
namespace YMSectorOperator
open YMSectorPVM

variable {P E : Type*} [MeasurableSpace P] [NormedAddCommGroup E]
    [InnerProductSpace ℂ E] [CompleteSpace E]

theorem diag (D : Data P E) {s : Set P} (hs : MeasurableSet s) (x : E) :
    ⟪D.projection s x,x⟫_ℂ = ((D.diagonal x).real s : ℂ) := by
  rw [D.diagonalIdentity hs, ← (D.projection s).adjoint_inner_left x x, D.selfAdjoint hs]

theorem contraction (D : Data P E) {s : Set P} (hs : MeasurableSet s) (x : E) :
    ‖D.projection s x‖ ≤ ‖x‖ := by
  have eps : D.projection s (D.projection s x) = D.projection s x := by
    rw [← ContinuousLinearMap.comp_apply, D.intersection hs hs, Set.inter_self]
  have h := (D.projection s).adjoint_inner_left (D.projection s x) x
  rw [D.selfAdjoint hs, eps, ← D.diagonalIdentity hs x] at h
  have same := congrArg Complex.re h
  rw [Complex.ofReal_re] at same
  have same2 := (norm_sq_eq_re_inner (𝕜 := ℂ) (D.projection s x)).trans same
  have le : (D.diagonal x).real s ≤ (D.diagonal x).real Set.univ :=
    measureReal_mono (Set.subset_univ _)
  rw [← same2, mass] at le
  exact le_of_sq_le_sq le (norm_nonneg _)

def layer (D : Data P E) (f : P → ℝ) (x y : E) (t : ℝ) :=
  ⟪D.projection {p | t ≤ f p} x, y⟫_ℂ

theorem measurableDiag (D : Data P E) {f : P → ℝ} (hf : Measurable f) (x : E) :
    Measurable (layer D f x x) := by
  have hm : Antitone (fun t : ℝ => (D.diagonal x).real {p | t ≤ f p}) := by
    intro t u h
    exact measureReal_mono (fun p hp => h.trans hp)
  have e : layer D f x x = fun t : ℝ => ((D.diagonal x).real {p | t ≤ f p} : ℂ) := by
    funext t
    exact diag D (measurableSet_le measurable_const hf) x
  rw [e]
  exact Complex.continuous_ofReal.measurable.comp hm.measurable

theorem measurableLayer (D : Data P E) {f : P → ℝ} (hf : Measurable f) (x y : E) :
    Measurable (layer D f x y) := by
  have e : layer D f x y = fun t =>
      (layer D f (x+y) (x+y) t - layer D f (x-y) (x-y) t -
      Complex.I * layer D f (x + Complex.I • y) (x + Complex.I • y) t +
      Complex.I * layer D f (x - Complex.I • y) (x - Complex.I • y) t) / 4 := by
    funext t
    exact inner_map_polarization' (D.projection {p | t ≤ f p}).toLinearMap x y
  rw [e]
  exact ((((measurableDiag D hf _).sub (measurableDiag D hf _)).sub
      (measurable_const.mul (measurableDiag D hf _))).add
      (measurable_const.mul (measurableDiag D hf _))).div_const _

theorem layerBound (D : Data P E) {f : P → ℝ} (hf : Measurable f) (x y : E) (t : ℝ) :
    ‖layer D f x y t‖ ≤ ‖x‖ * ‖y‖ :=
  (norm_inner_le_norm _ _).trans
    (mul_le_mul_of_nonneg_right (contraction D (measurableSet_le measurable_const hf) x)
      (norm_nonneg y))

theorem layerInt (D : Data P E) {f : P → ℝ} (hf : Measurable f) (x y : E) :
    IntegrableOn (layer D f x y) (Set.Ioc 0 1) := by
  apply Integrable.mono' (integrableOn_const (C := ‖x‖ * ‖y‖) (by simp : volume (Set.Ioc (0:ℝ) 1) ≠ ⊤))
  · exact (measurableLayer D hf x y).aestronglyMeasurable
  exact Filter.Eventually.of_forall (layerBound D hf x y)

def form (D : Data P E) {f : P → ℝ} (hf : Measurable f) : E →ₗ⋆[ℂ] E →ₗ[ℂ] ℂ :=
  LinearMap.mk₂'ₛₗ (starRingEnd ℂ) (RingHom.id ℂ)
    (fun x y => ∫ t in Set.Ioc 0 1, layer D f x y t)
    (fun x z y => by
      simp only [layer, map_add, inner_add_left]
      exact integral_add (layerInt D hf x y) (layerInt D hf z y))
    (fun c x y => by
      simp only [layer, map_smul, inner_smul_left, smul_eq_mul, integral_const_mul])
    (fun x y z => by
      simp only [layer, inner_add_right]
      exact integral_add (layerInt D hf x y) (layerInt D hf x z))
    (fun c x y => by
      simp only [layer, inner_smul_right, smul_eq_mul, integral_const_mul, RingHom.id_apply])

theorem formBound (D : Data P E) {f : P → ℝ} (hf : Measurable f) (x y : E) :
    ‖form D hf x y‖ ≤ 1 * ‖x‖ * ‖y‖ := by
  have h := norm_setIntegral_le_of_norm_le_const
    (μ := volume) (s := Set.Ioc (0:ℝ) 1) (f := layer D f x y)
    (by simp) (fun t _ => layerBound D hf x y t)
  simpa [form, Measure.real] using! h

def operator (D : Data P E) {f : P → ℝ} (hf : Measurable f) : E →L[ℂ] E :=
  InnerProductSpace.continuousLinearMapOfBilin
    ((form D hf).mkContinuous₂ 1 (formBound D hf))

theorem matrix (D : Data P E) {f : P → ℝ} (hf : Measurable f) (x y : E) :
    ⟪operator D hf x,y⟫_ℂ = ∫ t in Set.Ioc 0 1, layer D f x y t := by
  rw [operator, InnerProductSpace.continuousLinearMapOfBilin_apply]
  rfl

theorem operatorBound (D : Data P E) {f : P → ℝ} (hf : Measurable f) (x : E) :
    ‖operator D hf x‖ ≤ ‖x‖ := by
  have b : ‖⟪operator D hf x, operator D hf x⟫_ℂ‖ ≤ 1 * ‖x‖ * ‖operator D hf x‖ := by
    rw [matrix]
    exact formBound D hf x _
  rw [inner_self_eq_norm_sq_to_K, norm_pow, RCLike.norm_ofReal, abs_of_nonneg (norm_nonneg _),
      one_mul] at b
  nlinarith [norm_nonneg x]

theorem operatorLaw (D : Data P E) {f : P → ℝ} (hf : Measurable f)
    (hi : ∀ x, Integrable f (D.diagonal x)) (lo : ∀ x, 0 ≤ᵐ[D.diagonal x] f)
    (up : ∀ x, f ≤ᵐ[D.diagonal x] fun _ => (1:ℝ)) (x : E) :
    ⟪operator D hf x,x⟫_ℂ = Complex.ofReal (∫ p, f p ∂D.diagonal x) := by
  have equal : layer D f x x = fun t : ℝ => ((D.diagonal x).real {p | t ≤ f p} : ℂ) := by
    funext t
    exact diag D (measurableSet_le measurable_const hf) x
  rw [matrix, equal, (hi x).integral_eq_integral_Ioc_meas_le (lo x) (up x), integral_complex_ofReal]

theorem times (D : Data P E) {h : ℝ} (hh : 0 < h)
    (energy : P → ℝ) (he : Measurable energy)
    (hp : ∀ x, ∀ᵐ p ∂D.diagonal x, 0 ≤ energy p) :
    ∃ T : E →L[ℂ] E, T.IsPositive ∧ (∀ x, ‖T x‖ ≤ ‖x‖) ∧
      ∀ x, (∫ p, Real.exp (-h * energy p) ∂D.diagonal x) = (⟪T x,x⟫_ℂ).re := by
  let f := fun p => Real.exp (-h * energy p)
  have hf : Measurable f := (measurable_const.mul he).exp
  have lo : ∀ x, 0 ≤ᵐ[D.diagonal x] f :=
    fun _ => Filter.Eventually.of_forall (fun p => (Real.exp_pos _).le)
  have up : ∀ x, f ≤ᵐ[D.diagonal x] fun _ => (1:ℝ) := by
    intro x
    filter_upwards [hp x] with p hpos
    exact Real.exp_le_one_iff.mpr (mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hh.le) hpos)
  have eq := operatorLaw D hf (laplaceIntegral D hh energy he hp) lo up
  refine ⟨operator D hf, ?_, operatorBound D hf, ?_⟩
  · apply (ContinuousLinearMap.isPositive_iff_complex _).mpr
    intro x
    rw [eq]
    exact ⟨rfl, integral_nonneg_of_ae (lo x)⟩
  · intro x
    rw [eq]
    rfl

#print axioms diag
#print axioms contraction
#print axioms measurableDiag
#print axioms measurableLayer
#print axioms layerBound
#print axioms layerInt
#print axioms formBound
#print axioms matrix
#print axioms operatorBound
#print axioms operatorLaw
#print axioms times
end YMSectorOperator
