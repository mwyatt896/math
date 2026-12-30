import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace Transfer1428
theorem defect (x p q e : ℝ) (hx : 0 ≤ x) (h : x*(1-p) ≤ q)
    (hE : x^2*p ≤ e) : x^2 ≤ q*x + e := by
  nlinarith [mul_le_mul_of_nonneg_left h hx]
theorem certify (x q e t : ℝ) (h : x^2 ≤ q*x+e)
    (ht : 0 ≤ t) (hq : q ≤ t) (he : q*t+e ≤ t^2) :
    x ≤ t := by
  by_contra! hn
  nlinarith [mul_pos (sub_pos.mpr hn) (show 0 < x+t-q by linarith)]
#print axioms defect
#print axioms certify
end Transfer1428
