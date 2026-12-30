import YMSpanEnergy
import YMJointBessel
open MeasureTheory YMRotations YMLiftCost Finset
noncomputable section
namespace YMSpanEnergy
local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)
variable {L P : Type} [DecidableEq L] [Fintype L] [Fintype P]
variable (S : P → Square L) (β : ℝ)
local notation "A₀" => (fun p => Square.a (S p))
local notation "B₀" => (fun p => Square.b (S p))
local notation "C₀" => (fun p => Square.c (S p))
local notation "D₀" => (fun p => Square.d (S p))
variable (deg : ∀ j, (univ.filter fun p => j ∈ edges (S p)).card ≤ 6)
    (inj : Function.Injective fun i => edges (S i))

/- The uniform bound is restricted to the span of individual plaquette traces.
The generator need not preserve this subspace. -/
include deg inj in
theorem restricted (far : Separate S) (v : P → ℝ) :
    (1 / (144 * Real.cosh (24 * |β|)^2)) *
      (∑ j, energy A₀ B₀ C₀ D₀ β j (loops S v)) ≤
      ∫ U, (gen S β (loops S v) U)^2 ∂μ A₀ B₀ C₀ D₀ β := by
  have h := YMJointWilson.bessel96 β S deg _ (continuousGen S β _ (loopsContinuous S v))
  rw [sixteen S β far v] at h
  have hq := upper S β deg inj v
  have hp := Real.cosh_pos (24 * |β|)
  rw [div_mul_eq_mul_div, one_mul, div_le_iff₀ (by positivity)]
  linarith [mul_le_mul_of_nonneg_left h (sq_nonneg (Real.cosh (24 * |β|)))]

theorem positive : 0 < 1 / (144 * Real.cosh (24 * |β|)^2) := by
  have h := Real.cosh_pos (24 * |β|)
  positivity

#print axioms restricted
#print axioms positive
end YMSpanEnergy
