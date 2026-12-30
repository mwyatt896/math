import YMFacePair
import YMFaceSecant
import YMFaceSchur
import YMFaceRead
import YMFaceUpper
import YMResidualCriterion

open MeasureTheory YMRotations YMLiftCost Finset
noncomputable section
namespace YMFiniteLattice
open YMSpanEnergy YMReferenceLattice
local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)
variable {L P : Type} [DecidableEq L] [Fintype L] [Fintype P]
variable (S : P → Square L) (β : ℝ)
local notation "A₀" => (fun p => Square.a (S p))
local notation "B₀" => (fun p => Square.b (S p))
local notation "C₀" => (fun p => Square.c (S p))
local notation "D₀" => (fun p => Square.d (S p))
variable (embed : L ↪ YMFlip.Link) (geom : Geometry S embed)
    (inj : Function.Injective fun i => edges (S i))
include geom inj

open YMFaceData

/-- Additive observations with one centered local function per face. -/
theorem centeredFaces (F : Data S) :
    D S β (total S F) ≤ K β * R S β (total S F) := by
  have hd := degree S embed geom inj
  exact viaPairing S β F hd (aggPair S β F inj (separate S embed geom))
    (schur96 S β F hd) (YMFaceUpper.totalUpper S β F hd)

/-- Every individual plaquette holonomy can carry an arbitrary continuous
reading. There is no restriction on polynomial degree or on the number
of distinct faces. Products across faces are not included. -/
theorem nonlinear (φ : P → Q → ℝ) (hc : ∀ i, Continuous (φ i)) :
    (1 / (144 * Real.cosh (24 * |β|)^2)) *
        (∑ j, energy A₀ B₀ C₀ D₀ β j (YMFaceRead.raw S φ)) ≤
      ∫ U, (gen S β (YMFaceRead.raw S φ) U)^2 ∂μ A₀ B₀ C₀ D₀ β := by
  have h := centeredFaces S β embed geom inj (YMFaceRead.data S φ hc)
  unfold D R gen K at h
  simp_rw [YMFaceRead.energyEq S φ hc β, YMFaceRead.residual S φ hc β] at h
  have hp := Real.cosh_pos (24 * |β|)
  rw [div_mul_eq_mul_div, one_mul, div_le_iff₀ (by positivity), mul_comm]
  exact h

#print axioms centeredFaces
#print axioms nonlinear
end YMFiniteLattice
