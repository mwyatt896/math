import WyattCompare
open YangMills MeasureTheory Filter
open scoped Topology InnerProductSpace
noncomputable section
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g)
abbrev Family := ∀ x, A.space x →L[ℂ] A.space x

/-- The same selection, action and physical test family must be used in each
separation test. The hypothesis supplies the actual physical identification. -/
structure Identification {R : ℕ+} (D : A.Boxes R) (S : A.Family)
    (v : ∀ x, A.space x) : Prop where
  normCont : Continuous (fun x => ‖v x‖^2)
  momentCont : ∀ j : ℕ, Continuous (fun x => (⟪((S x)^(2^j : ℕ)) (v x), v x⟫_ℂ).re)
  origin : ∃ U u, A.Probe U u ∧ ∀ j : ℕ, ∃ V W vlim wlim,
    A.Probe V vlim ∧ A.Probe W wlim ∧
    vlim.re = (∫ x, (⟪((S x)^(2^j : ℕ)) (v x), v x⟫_ℂ).re ∂A.T.phaseMeasure) ∧
    ∀ᶠ i in atTop, ∀ᶠ N in atTop,
      let p := A.order i
      A.Match D (2^j) N p (U N p).re (V N p).re ‖W N p‖

theorem decay {R : ℕ+} (D : A.Boxes R) {S : A.Family} {v : ∀ x, A.space x}
    (m : A.Identification D S v) :
    YMReconstruct.WordBounds A.T.phaseMeasure S (YMAnchor.rate 1 R.val) v := by
  letI : IsProbabilityMeasure A.T.phaseMeasure := A.limit.reconstruction.normalized
  refine ⟨m.normCont,m.normCont.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _),
    m.momentCont,fun j => (m.momentCont j).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _),?_⟩
  obtain ⟨U,u,first,all⟩ := m.origin
  refine ⟨u.re,?_⟩
  intro j
  obtain ⟨V,W,vlim,wlim,later,fold,matchLimit,table⟩ := all j
  rw [← matchLimit]
  exact A.compare D first later fold table

def excluded (m : ℝ) : Prop :=
  0 < m ∧ A.T.theory.energyMomentum.projection {p | time p ∈ Set.Ioo 0 m} = 0

/-- Density, full support, phase identification and existence of a positive
time step all follow from the November run. The box and insertion tests
remain mathematical obligations. -/
theorem singleRun :
    ∃ S : A.Family, (∀ x, (S x).IsPositive) ∧
      (∀ x z, ‖S x z‖ ≤ ‖z‖) ∧
      (∀ x z (n : ℕ), (∫ p, Real.exp (-1 * time p)^n ∂(A.measure x).diagonal z) =
          (⟪((S x)^n) z,z⟫_ℂ).re) ∧
      ∀ (R : ℕ+) (D : A.Boxes R),
      (∀ w, A.Identification D S (fun x => A.word w x - S x (A.word w x))) →
        A.excluded (Real.log 2 / (16*R.val)) := by
  obtain ⟨S,hS,contract,law,step⟩ := A.physical (W:=A.Word) (by norm_num : (0:ℝ)<1)
  refine ⟨S,hS,contract,law,?_⟩
  intro R D hs
  have hr : 0 < (R.val:ℝ) := by exact_mod_cast R.property
  obtain ⟨ql,qh,eq⟩ := YMAnchor.rateFacts (by norm_num : (0:ℝ)<1) hr
  obtain ⟨pos,cut⟩ := step _ ql qh A.word (fun w => A.decay D (hs w)) A.T.selected
    (A.dense A.T.selected)
  unfold excluded
  rw [← eq]
  exact ⟨pos,A.toSelected cut⟩
#print axioms decay
#print axioms singleRun
end WyattYM.Selection
