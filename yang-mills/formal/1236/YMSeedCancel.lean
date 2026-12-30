import YMSeedHaar
open MeasureTheory YMRotations
noncomputable section
namespace YMSeed.Wilson
local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)
variable (n : ℕ) [NeZero n] (hn : 1 < n)
local notation "H" => YMHaar.normalized (Config n)
include hn

theorem rawMean : (∫ U, action n U ∂H) = 0 :=
  Haar.first (square n hn) Finset.univ

theorem rawSquare : (∫ U, action n U * action n U ∂H) = 6 * (n:ℝ)^4 / 4 := by
  have hr := Haar.second (square n hn) (squareInj n hn) Finset.univ
  rw [Finset.card_univ, faceCount] at hr
  push_cast at hr
  exact hr

theorem atOrigin : total H (action n) 0 = 0 := by
  unfold total
  rw [YMLaw.integral_law H (fun y => 0 * action n y) (continuous_const.mul (cont n))]
  simp [rawMean n hn]

theorem varianceAtOrigin : variance H (action n) 0 = 6 * (n:ℝ)^4 / 4 := by
  unfold variance
  rw [atOrigin n hn,YMLaw.integral_law H (fun y => 0 * action n y) (continuous_const.mul (cont n))]
  simp [rawSquare n hn]

theorem meanZero : mean n 0 = 0 := by
  rw [meanEq, atOrigin n hn, zero_div]

theorem meanSlope : HasDerivAt (mean n) (1/4) 0 := by
  rw [show mean n = (fun β => total H (action n) β /
    (6 * (n:ℝ)^4)) from funext (meanEq n)]
  have hd := (totalDerivative H _ (cont n) 0).div_const (6 * (n:ℝ)^4)
  rw [varianceAtOrigin n hn] at hd
  have hp : 0 < n := by omega
  convert hd using 1
  all_goals first | rfl | field_simp

theorem firstCancel : HasDerivAt (delta n) 0 0 := by
  simpa only [meanZero n hn, meanZero (2*n) (by omega), sub_self,mul_zero] using deltaDeriv n 0

theorem secondCancel : HasDerivAt (deriv (delta n)) 0 0 := by
  rw [show deriv (delta n) = _ from funext (fun β => (deltaDeriv n β).deriv)]
  have hd := ((meanSlope n hn).sub (meanSlope (2*n) (by omega))).const_mul (6 * (2*(n:ℝ))^4)
  simp only [sub_self,mul_zero] at hd
  exact hd

#print axioms rawMean
#print axioms rawSquare
#print axioms atOrigin
#print axioms varianceAtOrigin
#print axioms meanZero
#print axioms meanSlope
#print axioms firstCancel
#print axioms secondCancel
end YMSeed.Wilson
