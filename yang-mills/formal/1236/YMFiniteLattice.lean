import YMSpanEstimate
import YMReferenceLattice
import YMGlobalWilson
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

/-- The volume-independent finite-volume estimate for every continuous observable. -/
theorem smallCoupling (small : |β| < Real.log (6/5) / 2)
    (f : (L → Q) → ℝ) (hf : Continuous f) :
    (6*Real.exp (-2*|β|)-5) * YMTensor.variance (μ A₀ B₀ C₀ D₀ β) f ≤
      ∑ j, energy A₀ B₀ C₀ D₀ β j f :=
  YMGlobalWilson.poincare A₀ B₀ C₀ D₀ β (fun p => (S p).diff)
    (YMReferenceLattice.single S embed geom inj) (degree S embed geom inj) small f hf

/-- The all-coupling estimate only tests linear combinations of plaquette traces. -/
theorem plaquettes (v : P → ℝ) :
    (1 / (144 * Real.cosh (24 * |β|)^2)) *
      (∑ j, energy A₀ B₀ C₀ D₀ β j (loops S v)) ≤
      ∫ U, (gen S β (loops S v) U)^2 ∂μ A₀ B₀ C₀ D₀ β :=
  restricted S β (degree S embed geom inj) inj (separate S embed geom) v

#print axioms smallCoupling
#print axioms plaquettes
end YMFiniteLattice
