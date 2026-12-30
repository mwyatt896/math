import WyattPhaseSign
import WyattGramRecovery
import WyattDensePassage
import WyattEscape
import WyattSurvivorUniform
import WyattTransferCover
import WyattRecoverPhysical
import WyattRecoverStable
import WyattRecoverPairs
import WyattScaleLink
import WyattTraceEnergy
import WyattTraceLattice

/- End-to-end properties of the very same selection. -/
set_option autoImplicit false
noncomputable section
open YangMills MeasureTheory Filter
open scoped InnerProductSpace Topology
namespace WyattYM
variable {g : GaugeGroup}

def selectRun (r : Nonempty (Run g)) (p : ℕ → ℕ) (hp : StrictMono p) : Selection g :=
  ⟨Classical.choice r,p,hp⟩

namespace Selection
variable (A : Selection g)
structure Outcome : Prop where
  axioms : A.T.theory.Axioms
  trace : A.T.TraceTest
  volume : StrictMono A.order
  smear : A.C.Converges A.order (fun v => A.T.correlation none (A.T.project ∘ v))
  phases : ∀ x, ∀ {m : ℕ} (w : Fin m → Wilson.ObservablePhases.SeparatedWord A.C)
    {ε : ℝ}, 0 < ε → A.Readable x w ε
  short : ∀ᶠ r : ℝ in 𝓝[>] 0, 0 < (A.T.traceTwo r).re
  cutoff : ∀ᶠ r : ℝ in 𝓝[>] 0, ∃ hr : 0 < r,
    ∃ δ : ℝ, 0 < δ ∧ ∀ᶠ n in atTop, A.witnessed δ (A.repeated (A.traceWord r hr) n)
  excited : ∃ x : A.T.H.carrier, x ≠ 0 ∧ A.vacuumPerp x ∧
      (∀ᵐ p ∂A.T.theory.energyMomentum.diagonal x, 0 < time p) ∧
      0 < (A.T.theory.energyMomentum.diagonal x).real {p | 0 < time p}
  finite : ∃ S : A.T.H.Operator, S.IsPositive ∧ (∀ x, ‖S x‖ ≤ ‖x‖) ∧ A.Laplace S ∧
      (∀ (V : A.Tests) (p : ℝ), 0 ≤ p → p < 1/8 → A.WordMatches S V →
        A.OwnBudget V p → A.excluded (Real.artanh (WyattRecover.gain p / 8))) ∧
      (∀ (V : A.Spaces) (c D K σ : ℝ), 0 < c-(D+K)/6 → c-(D+K)/6 < 8 →
        A.WordMatches S (A.tests V) → A.Comparison V c D K σ →
          A.excluded (Real.artanh ((c-(D+K)/6)/8)))
  box : ∃ S : A.Family, (∀ x, (S x).IsPositive) ∧
      (∀ x z, ‖S x z‖ ≤ ‖z‖) ∧
      (∀ x z (n : ℕ), (∫ p, Real.exp (-1 * time p)^n ∂(A.measure x).diagonal z) =
          (⟪((S x)^n) z,z⟫_ℂ).re) ∧
      ∀ (R : ℕ+) (D : A.Boxes R),
      (∀ w, A.Identification D S (fun x => A.word w x - S x (A.word w x))) →
        A.excluded (Real.log 2 / (16*R.val))

theorem allResults : A.Outcome :=
  ⟨A.limit.reconstruction.axioms,A.limit.trace,A.strict,A.converges,
    fun x _ w _ he => A.phaseRead x w he,A.tracePositive,
    A.smallWilsonTraceTrain,A.positiveExcitation,by
      obtain ⟨S,sp,contract,lap,lo,hi⟩ := A.certify
      exact ⟨S,sp,contract,lap,fun V p hp hs m => lo V p hp hs (A.extendMatches m),
        fun V c D K σ hp hs m => hi V c D K σ hp hs (A.extendMatches m)⟩,A.singleRun⟩

#print axioms allResults
end Selection

theorem integrate
    (joint : ∀ (G : GaugeGroup), G.IsSimple →
      ∃ (free : Maxwell.Reference G) (run : Wilson.Construction G), run.Realizes free)
    (G : GaugeGroup) (simple : G.IsSimple) (p : ℕ → ℕ) (hp : StrictMono p) :
    (selectRun (fromJoint joint G simple) p hp).Outcome :=
  Selection.allResults _

#print axioms integrate
end WyattYM
