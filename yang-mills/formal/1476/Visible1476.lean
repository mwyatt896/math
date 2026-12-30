import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace Visible1476
theorem trial (x y a v t g : ℝ) (ha : 0 < a) (hg : 0 < g)
    (cov : 2*t^2 ≤ (x-y)*g) (cert : a*v*g ≤ t^2) :
    2*a*v ≤ x-y := by
  apply le_of_mul_le_mul_right _ hg
  nlinarith only [cov, cert]
theorem robust (a y c err gain G g t : ℝ)
    (ha : 0 ≤ a) (hf : 0 ≤ c*y-err) (hbudget : g ≤ G)
    (hg : 0 ≤ gain) (ht : gain ≤ t) (h : a*(c*y-err)*G ≤ gain^2) :
    a*(c*y-err)*g ≤ t^2 := by
  exact le_trans (mul_le_mul_of_nonneg_left hbudget (mul_nonneg ha hf))
    (le_trans h (by nlinarith))
theorem backward (x y m v : ℝ) (hm : 0 ≤ m) (hstep : v ≤ x)
    (hsum : m*x ≤ y) : m*v ≤ y :=
  le_trans (mul_le_mul_of_nonneg_left hstep hm) hsum
#print axioms trial
#print axioms robust
#print axioms backward
end Visible1476
