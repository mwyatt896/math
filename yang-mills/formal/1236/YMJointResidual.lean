import YMTriangularSplit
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

/-- Coefficients obtained by matching the generator against every compensated test. -/
def extracted (f : (L → Q) → ℝ) (i : P) :=
  (pair A₀ B₀ C₀ D₀ β (S i) (gen S β f) / 4) /
    pair A₀ B₀ C₀ D₀ β (S i) (YMLiftCost.trace (S i))

include inj in
theorem extraction (far : Separate S) (f : (L → Q) → ℝ) (i : P) :
    pair A₀ B₀ C₀ D₀ β (S i) (gen S β (loops S (extracted S β f))) =
      pair A₀ B₀ C₀ D₀ β (S i) (gen S β f) := by
  have hr := recover A₀ B₀ C₀ D₀ β S inj (extracted S β f) i
  unfold extracted at hr
  have hp := (dualPos A₀ B₀ C₀ D₀ β (S i)).ne'
  have he := (div_left_inj' hp).mp hr
  unfold gen
  rw [spanPair S β _ i (far i)]
  change 4 * _ = pair A₀ B₀ C₀ D₀ β (S i) (gen S β f)
  rw [show pair A₀ B₀ C₀ D₀ β (S i) (loops S (extracted S β f)) =
    pair A₀ B₀ C₀ D₀ β (S i) (gen S β f) / 4 from he]
  ring

include deg inj in
theorem extractionEnergy (far : Separate S) (f : (L → Q) → ℝ) (hf : Continuous f) :
    (∑ j, energy A₀ B₀ C₀ D₀ β j (loops S (extracted S β f))) ≤
    144 * Real.cosh (24 * |β|)^2 * (∫ U, (gen S β f U)^2 ∂μ A₀ B₀ C₀ D₀ β) := by
  let w := extracted S β f
  have he (i : P) : coeffSq A₀ B₀ C₀ D₀ β (S i) (gen S β f) =
      coeffSq A₀ B₀ C₀ D₀ β (S i) (gen S β (loops S w)) := by
    change pair A₀ B₀ C₀ D₀ β (S i) (gen S β f)^2 / mass A₀ B₀ C₀ D₀ β (S i) =
        pair A₀ B₀ C₀ D₀ β (S i) (gen S β (loops S w))^2 / mass A₀ B₀ C₀ D₀ β (S i)
    unfold w
    rw [extraction S β inj far f i]
  have h := YMJointWilson.bessel96 β S deg _ (continuousGen S β f hf)
  simp_rw [he] at h
  rw [sixteen S β far w] at h
  have hu := upper S β deg inj w
  change (∑ j, energy A₀ B₀ C₀ D₀ β j (loops S w)) ≤ _
  linarith [mul_le_mul_of_nonneg_left h (sq_nonneg (Real.cosh (24 * |β|)))]

theorem pairSub (i : P) (f g : (L → Q) → ℝ) (hf : Continuous f) (hg : Continuous g) :
    pair A₀ B₀ C₀ D₀ β (S i) (f - g) = pair A₀ B₀ C₀ D₀ β (S i) f -
      pair A₀ B₀ C₀ D₀ β (S i) g := by
  letI : IsProbabilityMeasure (μ A₀ B₀ C₀ D₀ β) :=
    YMMeasure.wilsonProbability A₀ B₀ C₀ D₀ _ (continuous_coord 0) β
  have ht := test_cont A₀ B₀ C₀ D₀ β (S i)
  simp only [pair, Pi.sub_apply, mul_sub]
  exact integral_sub ((ht.mul hf).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))
    ((ht.mul hg).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))

#print axioms extraction
#print axioms extractionEnergy
#print axioms pairSub

include inj in
theorem erased (far : Separate S) (f : (L → Q) → ℝ) (hf : Continuous f) (i : P) :
    pair A₀ B₀ C₀ D₀ β (S i) (gen S β (f - loops S (extracted S β f))) = 0 := by
  let w := extracted S β f
  have he : gen S β (f - loops S w) = gen S β f - gen S β (loops S w) :=
    YMTriangularSplit.generatorSub A₀ B₀ C₀ D₀ β _ _ hf (loopsContinuous S w)
  unfold w at he
  rw [he,pairSub S β i _ _ (continuousGen S β f hf)
    (continuousGen S β _ (loopsContinuous S _)), extraction S β inj far f i, sub_self]

include deg inj in
theorem residual (far : Separate S) (f : (L → Q) → ℝ) (hf : Continuous f) :
    ∃ v : P → ℝ, (∀ i, pair A₀ B₀ C₀ D₀ β (S i) (gen S β (f - loops S v)) = 0) ∧
      (∑ j, energy A₀ B₀ C₀ D₀ β j (loops S v)) ≤
        144 * Real.cosh (24 * |β|)^2 * (∫ U, (gen S β f U)^2 ∂μ A₀ B₀ C₀ D₀ β) :=
  ⟨extracted S β f, erased S β inj far f hf, extractionEnergy S β deg inj far f hf⟩

#print axioms erased
#print axioms residual
end YMSpanEnergy
