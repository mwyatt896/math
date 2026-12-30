import YMLiftCostSpan
open YMLiftCost YMRotations MeasureTheory Function
noncomputable section
namespace YMFaceData
local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)
variable {L P : Type} [DecidableEq L] [Fintype P]
variable (S : P → Square L)
local notation "A₀" => (fun p => Square.a (S p))
local notation "B₀" => (fun p => Square.b (S p))
local notation "C₀" => (fun p => Square.c (S p))
local notation "D₀" => (fun p => Square.d (S p))

structure Data where
  val : P → (L → Q) → ℝ
  cont : ∀ i, Continuous (val i)
  blind : ∀ i j, j ∉ edges (S i) → ∀ U v, val i (update U j v) = val i U
  zero : ∀ i j, j ∈ edges (S i) → ∀ U, (∫ v, val i (update U j v) ∂YMHaar.normalized Q) = 0

variable (β : ℝ) (F : Data S)

def total (U : L → Q) := ∑ p, F.val p U
def probe (i : P) (U : L → Q) :=
  F.val i U * Real.exp (outside A₀ B₀ C₀ D₀ β (S i) U - score A₀ B₀ C₀ D₀ β U)
def agg (U : L → Q) := ∑ p, probe S β F p U

theorem continuousTotal : Continuous (total S F) := continuous_finsetSum _ fun p _ => F.cont p
theorem continuousProbe (i : P) : Continuous (probe S β F i) :=
  (F.cont i).mul ((outside_cont A₀ B₀ C₀ D₀ β (S i)).sub (score_cont A₀ B₀ C₀ D₀ β)).rexp
theorem continuousAgg : Continuous (agg S β F) :=
  continuous_finsetSum _ fun p _ => continuousProbe S β F p

#print axioms continuousTotal
#print axioms continuousProbe
#print axioms continuousAgg
end YMFaceData
