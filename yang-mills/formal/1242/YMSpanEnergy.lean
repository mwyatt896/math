import YMRightInverse
import YMWitnessSpan
import YMSwapTouch
import YMLiftCostSpan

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

include deg inj in
theorem cost (v : P → ℝ) (i : P) :
    v i ^ 2 * (∫ U, YMLiftCost.trace (S i) U ^ 2 ∂μ A₀ B₀ C₀ D₀ β) ≤
    Real.cosh (24 * |β|)^2 * coeffSq A₀ B₀ C₀ D₀ β (S i) (loops S v) := by
  have h := YMRightInverse.controlAny A₀ B₀ C₀ D₀ β (S i) (24 * |β|)
    (YMSwapTouch.bound A₀ B₀ C₀ D₀ β (S i) deg)
  have hp := dualPos A₀ B₀ C₀ D₀ β (S i)
  have he := (div_eq_iff hp.ne').mp (recover A₀ B₀ C₀ D₀ β S inj v i)
  change _ ≤ _ * (pair A₀ B₀ C₀ D₀ β (S i) (loops S v) ^ 2 / mass A₀ B₀ C₀ D₀ β (S i))
  rw [he, ← mul_div_assoc, le_div_iff₀ (mass_pos _ _ _ _ _ _)]
  linarith [mul_le_mul_of_nonneg_left h (sq_nonneg (v i))]

include deg inj in
theorem upper (v : P → ℝ) :
    (∑ j, energy A₀ B₀ C₀ D₀ β j (loops S v)) ≤ 24 * Real.cosh (24 * |β|)^2 *
      ∑ i, coeffSq A₀ B₀ C₀ D₀ β (S i) (loops S v) := by
  refine le_trans (YMWitnessSpan.comboUpper S A₀ B₀ C₀ D₀ β deg v) ?_
  rw [mul_assoc]
  apply mul_le_mul_of_nonneg_left _ (by norm_num)
  rw [Finset.mul_sum]
  exact sum_le_sum fun i _ => cost S β deg inj v i

def gen (f : (L → Q) → ℝ) (U : L → Q) := ∑ j, r A₀ B₀ C₀ D₀ β j f U

theorem continuousGen (f : (L → Q) → ℝ) (hf : Continuous f) : Continuous (gen S β f) :=
  continuous_finsetSum _ fun j _ => hf.sub (predict_cont _ _ _ _ _ j _ hf)

def Separate (T : P → Square L) : Prop :=
  ∀ i j, j ∉ edges (T i) → ∃ u, u ∈ edges (T i) ∧ j ≠ u ∧ ∀ p,
     j ∈ edges (T p) → u ∉ edges (T p)

theorem sixteen (far : Separate S) (v : P → ℝ) :
    (∑ i, coeffSq A₀ B₀ C₀ D₀ β (S i) (gen S β (loops S v))) =
      16 * (∑ i, coeffSq A₀ B₀ C₀ D₀ β (S i) (loops S v)) := by
  rw [Finset.mul_sum]
  refine sum_congr rfl fun i _ => ?_
  change pair A₀ B₀ C₀ D₀ β (S i) (fun U => ∑ j, r A₀ B₀ C₀ D₀ β j (loops S v) U) ^ 2 /
    mass A₀ B₀ C₀ D₀ β (S i) = 16 * (pair A₀ B₀ C₀ D₀ β (S i) (loops S v)^2 / mass A₀ B₀ C₀ D₀ β (S i))
  rw [spanPair S β v i (far i)]
  ring

#print axioms cost
#print axioms upper
#print axioms continuousGen
#print axioms sixteen
end YMSpanEnergy
