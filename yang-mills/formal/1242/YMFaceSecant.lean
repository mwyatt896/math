import YMFaceData
import YMRightInverse
import YMSwapTouch
import YMSpanEnergy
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

variable [Fintype L] (β : ℝ) (F : Data S)

def primal := ∑ i, ∫ U, F.val i U ^ 2 ∂μ A₀ B₀ C₀ D₀ β
def dual := ∑ i, ∫ U, probe S β F i U ^ 2 ∂μ A₀ B₀ C₀ D₀ β
def pivot := ∑ i, ∫ U, probe S β F i U * F.val i U ∂μ A₀ B₀ C₀ D₀ β

theorem balance (deg : ∀ j, (Finset.univ.filter fun p => j ∈ edges (S p)).card ≤ 6) :
    dual S β F + primal S β F ≤ 2 * Real.cosh (24 * |β|) * pivot S β F := by
  let ν := μ A₀ B₀ C₀ D₀ β
  letI : IsProbabilityMeasure ν := YMMeasure.wilsonProbability A₀ B₀ C₀ D₀ _ (continuous_coord 0) β
  unfold primal dual pivot
  rw [← Finset.sum_add_distrib, Finset.mul_sum]
  refine Finset.sum_le_sum fun i _ => ?_
  have ht := F.cont i
  have hr := continuousProbe S β F i
  have hi : Integrable (fun U => probe S β F i U ^ 2) ν := YMReference.ic ν (hr.pow 2)
  have hj : Integrable (fun U => F.val i U ^ 2) ν := YMReference.ic ν (ht.pow 2)
  have hk : Integrable (fun U => 2 * Real.cosh (24 * |β|) * (probe S β F i U * F.val i U)) ν :=
    YMReference.ic ν (continuous_const.mul (hr.mul ht))
  rw [← integral_add hi hj, ← integral_const_mul]
  refine integral_mono (hi.add hj) hk fun U => ?_
  exact YMRightInverse.secant _ _ _ (YMSwapTouch.bound A₀ B₀ C₀ D₀ β (S i) deg U)

theorem arithmetic {m v z C R D : ℝ} (hm : 0 ≤ m) (hv : 0 ≤ v) (hr : 0 ≤ R)
    (h : m + v ≤ 2*C*z) (test : (4*z)^2 ≤ 96*m*R) (cover : D ≤ 24*v) :
    D ≤ 144*C^2*R := by
  rcases hm.eq_or_lt with he|hp
  · rw [← he] at test h
    have ht : z = 0 := by nlinarith [sq_nonneg z]
    rw [ht] at h
    linarith [mul_nonneg (sq_nonneg C) hr]
  have ha : m * v ≤ C^2 * z^2 := by
    linarith [pow_le_pow_left₀ (add_nonneg hm hv) h 2, sq_nonneg (m-v)]
  apply le_of_mul_le_mul_left _ hp
  linarith [mul_le_mul_of_nonneg_left cover hm, mul_le_mul_of_nonneg_left test (sq_nonneg C)]

open YMSpanEnergy
theorem viaPairing (deg : ∀ j, (Finset.univ.filter fun p => j ∈ edges (S p)).card ≤ 6)
    (h1 : (∫ U, agg S β F U * gen S β (total S F) U ∂μ A₀ B₀ C₀ D₀ β) = 4 * pivot S β F)
    (h2 : (∫ U, agg S β F U ^ 2 ∂μ A₀ B₀ C₀ D₀ β) ≤ 96 * dual S β F)
    (h3 : (∑ j, energy A₀ B₀ C₀ D₀ β j (total S F)) ≤ 24 * primal S β F) :
    (∑ j, energy A₀ B₀ C₀ D₀ β j (total S F)) ≤ 144 * Real.cosh (24*|β|)^2 *
      ∫ U, gen S β (total S F) U ^ 2 ∂μ A₀ B₀ C₀ D₀ β := by
  have h := YMMeasure.wilsonCS A₀ B₀ C₀ D₀ (coord 0) (continuous_coord 0) β
    _ _ (continuousAgg S β F) (continuousGen S β _ (continuousTotal S F))
  change (∫ U, agg S β F U * gen S β (total S F) U ∂μ A₀ B₀ C₀ D₀ β)^2 ≤ _ at h
  rw [h1] at h
  refine arithmetic (Finset.sum_nonneg fun _ _ => integral_nonneg fun _ => sq_nonneg _)
    (Finset.sum_nonneg fun _ _ => integral_nonneg fun _ => sq_nonneg _)
    (integral_nonneg fun _ => sq_nonneg _) (balance S β F deg) ?_ h3
  exact h.trans (mul_le_mul_of_nonneg_right h2 (integral_nonneg fun _ => sq_nonneg _))

#print axioms balance
#print axioms arithmetic
#print axioms viaPairing
end YMFaceData
