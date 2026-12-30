import WyattTrace
import Mathlib.Analysis.Distribution.AEEqOfIntegralContDiff

/- A separated smear in the selected sector. No claim of positivity
of the corresponding phase average is used. -/
set_option autoImplicit false
noncomputable section
open YangMills YangMills.Wilson MeasureTheory Filter
open scoped Topology ContDiff
namespace WyattYM.Selection

theorem localSmear {n : ℕ} {f : Points n → ℂ}
    (cf : ContinuousOn f (separated n)) {x : Points n}
    (hx : x ∈ separated n) (nz : f x ≠ 0)
    {U : Set (Points n)} (ho : IsOpen U) (hu : x ∈ U) :
    ∃ test : SeparatedTest n, tsupport test ⊆ U ∧ ∫ y, test y * f y ≠ 0 := by
  let V := U ∩ (separated n : Set (Points n))
  have hv : IsOpen V := ho.inter (separated n).isOpen
  have cv : ContinuousOn f V := cf.mono Set.inter_subset_right
  by_contra! h
  have he : ∀ᵐ y ∂volume, y ∈ V → f y = 0 := by
    refine hv.ae_eq_zero_of_integral_contDiff_smul_eq_zero
      (cv.locallyIntegrableOn hv.measurableSet) ?_
    intro g hdiff hc hs
    let z : Points n → ℂ := fun p => (g p : ℂ)
    have supp : tsupport z ⊆ tsupport g := by
      apply closure_mono
      intro y hy
      exact fun hh => hy (by simp [z,hh])
    have dz : ContDiff ℝ ∞ z := Complex.ofRealCLM.contDiff.comp hdiff
    have cz : HasCompactSupport z := hc.of_isClosed_subset (isClosed_tsupport z) supp
    let test : SeparatedTest n := ⟨z,dz,cz,(supp.trans hs).trans Set.inter_subset_right⟩
    have eq := h test ((supp.trans hs).trans Set.inter_subset_left)
    change ∫ y, (g y : ℂ) * f y = 0 at eq
    simpa only [Complex.real_smul] using eq
  have ae : f =ᵐ[volume.restrict V] fun _ => 0 := (ae_restrict_iff' hv.measurableSet).mpr he
  exact nz (Measure.eqOn_open_of_ae_eq ae hv cv continuousOn_const ⟨hu,hx⟩)

variable {g : GaugeGroup} (A : Selection g)

theorem traceSmear : ∀ᶠ r : ℝ in 𝓝[>] 0, ∀ U : Set (Points 2), IsOpen U →
    Hierarchy.timePair r ∈ U → ∃ t : SeparatedTest 2, tsupport t ⊆ U ∧
      ∫ y, t y * A.T.correlation (some A.T.selected) (fun _ : Fin 2 => A.traceTag) y ≠ 0 := by
  filter_upwards [A.tracePositive,self_mem_nhdsWithin] with r hr hp
  intro U hU hx
  have nz : A.T.traceTwo r ≠ 0 := by intro he; simp [he] at hr
  exact localSmear (A.limit.reconstruction.smooth _ _).continuousOn (pairSeparated hp) nz hU hx

#print axioms localSmear
#print axioms traceSmear
end WyattYM.Selection
