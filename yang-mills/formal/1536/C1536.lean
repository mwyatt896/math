import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace C1536
theorem purity (x y z w : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (hne : y ≤ x) (hz : x+y ≤ z) (hw : w ≤ x*x+y*(z-x)) :
    w*(x+y)^2 ≤ (x*x+y*y)*z^2 := by
  have h1 : y*(x+y) ≤ x*x+y*y := by nlinarith
  have h2 : w*(x+y) ≤ (x*x+y*y)*z := by
    nlinarith [mul_le_mul_of_nonneg_right hw (add_nonneg hx hy),
      mul_le_mul_of_nonneg_right h1 (sub_nonneg.mpr hz)]
  have h3 : 0 ≤ (x*x+y*y)*z :=
    mul_nonneg (by nlinarith) ((add_nonneg hx hy).trans hz)
  nlinarith [mul_le_mul_of_nonneg_right h2 (add_nonneg hx hy),
    mul_le_mul_of_nonneg_left hz h3]
theorem monotone (x y : ℝ) (hx : 0 ≤ x) (hy : y ≤ 1) (h : x ≤ y) :
    (1+y^2)*(1+x)^2 ≤ (1+x^2)*(1+y)^2 := by
  nlinarith [mul_nonneg (sub_nonneg.mpr h)
    (sub_nonneg.mpr (show x*y ≤ 1 by nlinarith [mul_le_mul_of_nonneg_left hy hx]))]
theorem slab (d M u v h : ℝ) (hh : 0 ≤ h) (hs : 14*h < 1)
    (hu : u ≤ M) (hv : v ≤ M) (hd : d = M) (hc : d ≤ h*(12*d+u+v)) : M ≤ 0 := by
  by_contra! hp
  nlinarith [mul_lt_mul_of_pos_right hs hp,
    mul_le_mul_of_nonneg_left hu hh, mul_le_mul_of_nonneg_left hv hh]
#print axioms purity
#print axioms monotone
#print axioms slab
end C1536
