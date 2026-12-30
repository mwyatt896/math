import WyattRun
import YMContinuumGap

open YangMills MeasureTheory
open scoped InnerProductSpace
noncomputable section
namespace WyattYM

def resolution {H : YangMills.HilbertSpace} (D : EnergyMomentumMeasure H) :
    YMSectorPVM.Data Spacetime H.carrier where
  projection := D.projection
  empty := D.empty
  univ := D.univ
  intersection := D.intersection
  selfAdjoint := D.selfAdjoint
  diagonal := D.diagonal
  finite := D.finite
  diagonalIdentity := D.diagonalIdentity

theorem timeContinuous : Continuous YangMills.time := by
  unfold YangMills.time
  fun_prop

theorem coneMeasurable : MeasurableSet forwardCone := by
  have cont : Continuous spatial := by unfold spatial; fun_prop
  exact (isClosed_le cont.norm timeContinuous).measurableSet

theorem nonneg (p : Spacetime) (h : p ∈ forwardCone) : 0 ≤ time p :=
  (norm_nonneg (spatial p)).trans h

namespace Selection
variable {g : GaugeGroup} (A : Selection g)
abbrev space (x : A.T.Character) := (A.sectors.phaseTheory x).1.carrier
abbrev measure (x : A.T.Character) := (A.sectors.phaseTheory x).2.energyMomentum

theorem physical {W : Type*} {h : ℝ} (hh : 0 < h) :
    ∃ S : ∀ x, A.space x →L[ℂ] A.space x, (∀ x, (S x).IsPositive) ∧
      (∀ x z, ‖S x z‖ ≤ ‖z‖) ∧
      (∀ x z (n : ℕ), (∫ p, Real.exp (-h * time p)^n ∂(A.measure x).diagonal z) =
          (⟪((S x)^n) z,z⟫_ℂ).re) ∧
      ∀ q : ℝ, 0 < q → q < 1 → ∀ word : W → ∀ x, A.space x,
      (∀ w, YMReconstruct.WordBounds A.T.phaseMeasure S q (fun y => word w y - S y (word w y))) →
      ∀ x, Dense (Submodule.span ℂ (Set.range (fun w => word w x)) : Set (A.space x)) →
       0 < -Real.log q / h ∧
         (A.measure x).projection {p | time p ∈ Set.Ioo 0 (-Real.log q / h)} = 0 := by
  letI : A.T.phaseMeasure.IsOpenPosMeasure := A.limit.reconstruction.fullSupport
  exact YMContinuumGap.criterion (W:=W) (H:=A.space) A.T.phaseMeasure
    (fun x => resolution (A.measure x)) forwardCone coneMeasurable
    (fun x => (A.sectorAxioms x).w0.positiveEnergy) time timeContinuous.measurable nonneg hh

theorem toSelected {U : Set Spacetime}
    (h : (A.measure A.T.selected).projection U = 0) :
    A.T.theory.energyMomentum.projection U = 0 := by
  let P := fun B : Σ H : YangMills.HilbertSpace, WightmanTheory H A.T.labels =>
    B.2.energyMomentum.projection U = 0
  exact Eq.mp (congrArg P A.selected) h

#print axioms physical
#print axioms toSelected
end Selection
#print axioms resolution
#print axioms timeContinuous
#print axioms coneMeasurable
#print axioms nonneg
end WyattYM
