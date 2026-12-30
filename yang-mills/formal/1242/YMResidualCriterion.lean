import YMFiniteLattice
import YMLiftCostUpper
import YMTriangularSplit
import YMJointResidual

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
def K (β : ℝ) := 144 * Real.cosh (24*|β|)^2
def loss (β c : ℝ) := 2*K β + 4*c*(1 + 19*K β)

theorem loss_pos {c : ℝ} (hc : 0 ≤ c) : 0 < loss β c := by
  unfold loss K
  have h := Real.cosh_pos (24*|β|)
  positivity

def D (f : (L → Q) → ℝ) := ∑ j, energy A₀ B₀ C₀ D₀ β j f
def R (f : (L → Q) → ℝ) := ∫ U, (gen S β f U)^2 ∂μ A₀ B₀ C₀ D₀ β
def invisible (f : (L → Q) → ℝ) : Prop :=
  ∀ i, pair A₀ B₀ C₀ D₀ β (S i) (gen S β f) = 0

theorem combine {d u w r t s c : ℝ} (hc : 0 ≤ c)
    (hd : d ≤ 2*w + 2*u) (hw : w ≤ c*s) (hs : s ≤ 2*r + 2*t)
    (ht : t ≤ 19*u) (hu : u ≤ K β * r) : d ≤ loss β c * r := by
  have h : s ≤ (2 + 38*K β) * r := by linarith
  unfold loss
  linarith [mul_le_mul_of_nonneg_left h hc]

include geom inj
/-- Uniform estimates on the common kernel suffice for the whole finite lattice. -/
theorem reduce (c : ℝ) (hc : 0 ≤ c)
    (res : ∀ g, Continuous g → invisible S β g → D S β g ≤ c * R S β g)
    (f : (L → Q) → ℝ) (hf : Continuous f) :
    D S β f ≤ loss β c * R S β f := by
  have deg := degree S embed geom inj
  obtain ⟨v,hz,huv⟩ := residual S β deg inj (separate S embed geom) f hf
  let u := loops S v
  have hu : Continuous u := loopsContinuous S v
  exact combine β (u := D S β u) (w := D S β (f-u)) (t := R S β u) (s := R S β (f-u))
    hc (YMTriangularSplit.energySplit A₀ B₀ C₀ D₀ β f u hf hu)
    (res _ (hf.sub hu) hz)
    (YMTriangularSplit.generatorSplit A₀ B₀ C₀ D₀ β f u hf hu)
    (spanUpper S β deg v) huv

theorem fromResidual (c : ℝ) (hc : 0 ≤ c)
    (res : ∀ g, Continuous g → invisible S β g → D S β g ≤ c * R S β g)
    (f : (L → Q) → ℝ) (hf : Continuous f) :
    (1 / loss β c) * YMTensor.variance (μ A₀ B₀ C₀ D₀ β) f ≤ D S β f := by
  refine YMTriangularRange.poincare A₀ B₀ C₀ D₀ β (one_div_pos.mpr (loss_pos β hc)) ?_ f hf
  intro g hg
  rw [div_mul_eq_mul_div, one_mul, div_le_iff₀ (loss_pos β hc), mul_comm]
  exact reduce S β embed geom inj c hc res g hg

#print axioms loss_pos
#print axioms combine
#print axioms reduce
#print axioms fromResidual
end YMFiniteLattice
