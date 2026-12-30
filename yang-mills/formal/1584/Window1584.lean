import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace Window1584
theorem localize (g cost d : ℝ) (h : d ≤ g+cost) (he : 2*cost ≤ d) :
    d/2 ≤ g := by linarith
theorem shell (g b s : ℝ) (h : (1-b)*s ≤ g)
    (hs : 0 ≤ s) (hc : b ≤ 1/2) : s/2 ≤ g := by
  nlinarith
#print axioms localize
#print axioms shell
end Window1584
