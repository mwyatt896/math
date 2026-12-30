import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace Physical1452

theorem dualTail (y u fisher loss : ℝ) (hy : 0 < y) (hu : 0 ≤ u)
    (h : y^2 ≤ u*fisher) (hs : 2*fisher ≤ loss) (ht : loss ≤ y) :
    2*y ≤ u := by
  apply le_of_mul_le_mul_right _ hy
  nlinarith only [mul_le_mul_of_nonneg_left (le_trans hs ht) hu, h]

theorem shifted (z x y w : ℝ) (hn : 0 ≤ w) (hw : z ≤ x+y-w) :
    z ≤ x+y := by linarith

theorem block (n c x y z err : ℝ)
    (hl : n*y ≤ z) (hu : 2*z ≤ c*x + err) : 2*n*y ≤ c*x+err := by linarith

theorem band (m y z q x err : ℝ) (h : m*y ≤ z)
    (hu : z ≤ q*x + err) (hm : q < m) (hy : 0 ≤ y) (hxy : x = y) :
    (m-q)*y ≤ err := by rw [hxy] at hu; linarith

#print axioms dualTail
#print axioms shifted
#print axioms block
#print axioms band
end Physical1452
