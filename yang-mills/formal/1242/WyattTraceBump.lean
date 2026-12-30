import WyattTraceSites
import Mathlib.Analysis.Calculus.BumpFunction.Normed

/- A local positive reading may be tested with a nonnegative smooth bump
of integral one. The support may shrink with the chosen reading. -/
open YangMills YangMills.Wilson YangMills.Wilson.ObservablePhases MeasureTheory Filter
open scoped Topology ContDiff
set_option autoImplicit false
noncomputable section
namespace WyattYM.Selection

def normalized {n : ℕ} (t : SeparatedTest n) :=
  (∀ y, 0 ≤ (t y).re ∧ (t y).im = 0) ∧ (∫ y, (t y).re) = 1

theorem lowerSmear {n : ℕ} {f : Points n → ℂ}
    (cf : ContinuousOn f (separated n)) {x : Points n}
    (hx : x ∈ separated n) {δ : ℝ} (lower : δ < (f x).re)
    {U : Set (Points n)} (hu : U ∈ 𝓝 x) :
    ∃ t : SeparatedTest n, normalized t ∧ tsupport t ⊆ U ∧
      δ ≤ (∫ y, t y * f y).re := by
  have hs := (separated n).isOpen.mem_nhds hx
  have hc := Complex.continuous_re.continuousAt.comp (cf.continuousAt hs)
  have hlow : {p | δ < (f p).re} ∈ 𝓝 x := hc.eventually (lt_mem_nhds lower)
  obtain ⟨r,hr,inside⟩ := Metric.nhds_basis_closedBall.mem_iff.mp
    (inter_mem hs (inter_mem hu hlow))
  let b : ContDiffBump x := ⟨r/2,r,half_pos hr,half_lt_self hr⟩
  let g : Points n → ℝ := b.normed volume
  have sg : tsupport g ⊆ Metric.closedBall x r := (b.tsupport_normed_eq (μ:=volume)).subset
  let z : Points n → ℂ := fun y => (g y : ℂ)
  have sz : tsupport z ⊆ tsupport g := by
    apply closure_mono
    intro y hy
    exact fun hh => hy (by simp [z,hh])
  have cz : HasCompactSupport z :=
    (b.hasCompactSupport_normed (μ:=volume)).of_isClosed_subset (isClosed_tsupport z) sz
  have dz : ContDiff ℝ ∞ z := Complex.ofRealCLM.contDiff.comp b.contDiff_normed
  have szs : tsupport z ⊆ separated n := fun _ hy => (inside (sg (sz hy))).1
  let t : SeparatedTest n := ⟨z,dz,cz,szs⟩
  have mass : ∫ y, g y = 1 := b.integral_normed
  refine ⟨t,⟨fun y => ⟨b.nonneg_normed y,rfl⟩,mass⟩,
    fun _ hy => (inside (sg (sz hy))).2.1,?_⟩
  have prod : Continuous (z * f) := by
    apply continuous_of_tsupport
    intro y hy
    exact dz.continuous.continuousAt.mul (cf.continuousAt
      ((separated n).isOpen.mem_nhds (szs (tsupport_mul_subset_left hy))))
  have hi : Integrable (fun y => z y * f y) volume :=
    prod.integrable_of_hasCompactSupport cz.mul_right
  have bound : ∀ y, g y * δ ≤ (z y * f y).re := by
    intro y
    simp only [z,Complex.mul_re,Complex.ofReal_re,Complex.ofReal_im,zero_mul,sub_zero]
    by_cases hg : g y = 0
    · simp [hg]
    exact mul_le_mul_of_nonneg_left
      (le_of_lt (inside (sg (subset_tsupport g hg))).2.2) (show 0 ≤ g y from b.nonneg_normed y)
  have hr' : Integrable g volume := b.integrable_normed
  have h := integral_mono (hr'.mul_const δ) hi.re bound
  rw [integral_mul_const,mass,one_mul,integral_re hi] at h
  exact h

#print axioms lowerSmear
end WyattYM.Selection
