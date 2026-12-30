import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace Frame1464
theorem clipped (energy good cost loss upper cap : ℝ)
    (identity : energy - 2*good + cost = loss)
    (approx : loss ≤ cap) (trial : 2*good-cost ≤ upper) :
    energy-cap ≤ upper := by linarith
theorem budget (energy lower err a c : ℝ)
    (bound : c*a ≤ energy) (small : err ≤ c*a/2)
    (detect : energy-err ≤ lower) : c*a/2 ≤ lower := by linarith
#print axioms clipped
#print axioms budget
end Frame1464
