import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace Exit1356
theorem floor (h c a D : ℝ) (lo : c*a ≤ h^2) (hi : h^2 ≤ 2*D) :
    c*a/2 ≤ D := by linarith
theorem common (e p q d : ℝ) (hp : p ≤ e) (hq : q ≤ e)
    (he : e^2 ≤ 2*d) (h : 0 ≤ p) (g : 0 ≤ q) :
    p^2 ≤ 2*d ∧ q^2 ≤ 2*d := by
  constructor <;> nlinarith
#print axioms floor
#print axioms common
end Exit1356
