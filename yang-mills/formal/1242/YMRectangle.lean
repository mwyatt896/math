import Mathlib.Logic.Function.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring

namespace YMRectangle
variable {E G : Type*} [DecidableEq E] {i j : E}
open Function

def Blind (i : E) (p : (E → G) → ℝ) : Prop :=
  ∀ U a, p (update U i a) = p U

def diff (i : E) (a : G) (f : (E → G) → ℝ) (U : E → G) : ℝ :=
  f (update U i a) - f U

theorem recover (f p : (E → G) → ℝ) (hp : Blind i p) (a : G) (U : E → G) :
    diff i a (f-p) U = diff i a f U := by
  simp only [diff, Pi.sub_apply, hp U a]
  ring

/-- Coordinate updates commute at distinct links. No assumption on the
    composition of the conditional expectation operators is made. -/
theorem mixed (f p q : (E → G) → ℝ) (hne : i ≠ j)
    (hp : Blind i p) (hq : Blind j q) (a b : G) (U : E → G) :
    diff j b (diff i a (f-p)) U = diff i a (diff j b (f-q)) U := by
  simp only [diff, Pi.sub_apply, hp _ _, hq _ _]
  rw [update_comm hne]
  ring

theorem square (f p q : (E → G) → ℝ) (hne : i ≠ j)
    (hp : Blind i p) (hq : Blind j q) (a b : G) (U : E → G) :
    diff i a (f-p) U + diff j b (f-q) (update U i a) =
      diff j b (f-q) U + diff i a (f-p) (update U j b) := by
  rw [recover f p hp, recover f q hq, recover f q hq, recover f p hp]
  simp only [diff, update_comm hne]
  ring

#print axioms recover
#print axioms mixed
#print axioms square
end YMRectangle
