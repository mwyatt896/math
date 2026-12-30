import Cover1356
namespace Bit1368
theorem strip (v w e r : ℝ) (pyth : v = w+e) (proj : w ≤ r*v) :
    (1-r)*v ≤ e := by nlinarith

theorem split (v x y r : ℝ) (hv : 0 ≤ v) (hp : 0 ≤ x+y) (hr : 0 ≤ r)
    (cs : (x+y)^2 ≤ v*((x+y)+r*(x+y))) :
    (1-r)*v ≤ (v-x)+(v-y) :=
  Cover1356.pairBound v x y r hv hp hr cs

theorem join (a b v x y s t : ℝ) (ha : 0 ≤ a)
    (cut : b*v ≤ x+y) (left : a*x ≤ s) (right : a*y ≤ t) :
    (a*b)*v ≤ s+t := by
  rw [mul_assoc]
  exact (mul_le_mul_of_nonneg_left cut ha).trans (by linarith)

theorem dichotomy (p v x y d a : ℝ) (ha : 0 ≤ a)
    (cut : p*v ≤ x+y) (small : 2*d < a*p*v) :
    d < a*x ∨ d < a*y := by
  by_contra! h
  exact (not_le.mpr small) ((join a p v x y d d ha cut h.1 h.2).trans (by linarith))
#print axioms strip
#print axioms split
#print axioms join
#print axioms dichotomy
end Bit1368
