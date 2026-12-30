import YMSeed
import YMLiftCost
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic

open MeasureTheory YMRotations
noncomputable section
namespace YMSeed.Wilson

local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)

abbrev Axis := Fin 4
abbrev Site (n : ℕ) := Axis → ZMod n
abbrev Edge (n : ℕ) := Site n × Axis
abbrev Directions := {ij : Axis × Axis // ij.1 < ij.2}
abbrev Face (n : ℕ) := Site n × Directions
abbrev Config (n : ℕ) := Edge n → Q

theorem directions : Fintype.card Directions = 6 := by decide

variable (n : ℕ) [NeZero n]

theorem faceCount : Fintype.card (Face n) = 6 * n^4 := by
  rw [Fintype.card_prod, directions, Fintype.card_fun, ZMod.card, Fintype.card_fin, mul_comm]

def a (p : Face n) : Edge n := (p.1,p.2.val.1)
def b (p : Face n) : Edge n := (p.1 + Pi.single p.2.val.1 1,p.2.val.2)
def c (p : Face n) : Edge n := (p.1 + Pi.single p.2.val.2 1,p.2.val.1)
def d (p : Face n) : Edge n := (p.1,p.2.val.2)

def action (U : Config n) := ∑ p : Face n,
  coord 0 (U (a n p) * U (b n p) * (U (c n p))⁻¹ * (U (d n p))⁻¹)

theorem cont : Continuous (action n) :=
  YMAction.continuous_action (a n) (b n) (c n) (d n) (coord 0) (continuous_coord 0)

def logZ (β : ℝ) := pressure (YMHaar.normalized (Config n)) (action n) β

def mean (β : ℝ) :=
  (∫ U, action n U ∂YMMeasure.wilson (a n) (b n) (c n) (d n) (coord 0) β) /
    (Fintype.card (Face n) : ℝ)

theorem meanEq (β : ℝ) :
    mean n β = total (YMHaar.normalized (Config n)) (action n) β / (6 * (n:ℝ)^4) := by
  unfold mean
  rw [faceCount]
  push_cast
  rfl

theorem contMean : Continuous (mean n) := by
  rw [show mean n = (fun β => total (YMHaar.normalized (Config n)) (action n) β /
    (6 * (n:ℝ)^4)) from funext (meanEq n)]
  exact (continuousTotal _ _ (cont n)).div_const _

theorem hasDeriv (β : ℝ) :
    HasDerivAt (logZ n) (6 * (n:ℝ)^4 * mean n β) β := by
  have hn : 0 < n := Nat.pos_of_ne_zero (NeZero.ne n)
  rw [meanEq, mul_div_cancel₀ _ (by positivity : 6 * (n:ℝ)^4 ≠ 0)]
  exact logDerivative _ _ (cont n) β

def delta (β : ℝ) := 16 * logZ n β - logZ (2*n) β

theorem deltaDeriv (β : ℝ) :
    HasDerivAt (delta n) (6 * (2*(n:ℝ))^4 * (mean n β - mean (2*n) β)) β := by
  unfold delta
  convert ((hasDeriv n β).const_mul 16).sub (hasDeriv (2*n) β) using 1
  all_goals first | rfl | (push_cast; ring)

theorem deltaZero : delta n 0 = 0 := by
  simp only [delta,logZ, atZero, mul_zero, sub_zero]

theorem deltaFTC (β : ℝ) :
    delta n β = 6 * (2*(n:ℝ))^4 * ∫ t in (0:ℝ)..β, (mean n t - mean (2*n) t) := by
  let D := fun t => 6 * (2*(n:ℝ))^4 * (mean n t - mean (2*n) t)
  have hc : Continuous D := continuous_const.mul ((contMean n).sub (contMean (2*n)))
  have he := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := (0:ℝ)) (b := β)
    (f := delta n) (f' := D) (fun t _ => deltaDeriv n t) (hc.intervalIntegrable _ _)
  unfold D at he
  rwa [deltaZero,sub_zero,intervalIntegral.integral_const_mul,eq_comm] at he

#print axioms directions
#print axioms faceCount
#print axioms cont
#print axioms meanEq
#print axioms contMean
#print axioms hasDeriv
#print axioms deltaDeriv
#print axioms deltaZero
#print axioms deltaFTC
end YMSeed.Wilson
