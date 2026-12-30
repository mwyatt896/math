import Std
open Lean.Grind
namespace WilsonSpectral
variable {R : Type} [Field R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]

theorem cross (a x y v : R) (hv : 0 < v) (ha : 0 < a)
    (ht : 2*v ≤ a*x) (h : x ≤ y) :
    0 < a*x-v ∧ 0 < a*y-v ∧ x^2*(a*y-v) ≤ y^2*(a*x-v) := by
  have hx : 0 ≤ x := by
    by_cases bad : x ≤ 0
    · have hh := OrderedRing.mul_le_mul_of_nonneg_left bad (show 0 ≤ a by grind)
      grind
    grind
  have h1 := OrderedRing.mul_nonneg (show 0 ≤ a*x-v by grind) (OrderedRing.sq_nonneg (a:=y-x))
  have h2 := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hx (show 0 ≤ a*x-2*v by grind))
    (show 0 ≤ y-x by grind)
  have h3 := OrderedRing.mul_le_mul_of_nonneg_left h (show 0 ≤ a by grind)
  grind

theorem frac (x y p q : R) (hp : 0 < p) (hq : 0 < q) (h : x*q ≤ y*p) :
    x/p ≤ y/q := by
  have h1 : x/p*p = x := by grind
  have h2 : y/q*q = y := by grind
  by_cases bad : 0 < x/p-y/q
  · have hh := OrderedRing.mul_pos bad (OrderedRing.mul_pos hp hq)
    have e : (x/p-y/q)*(p*q) = x/p*p*q - y/q*q*p := by grind
    rw [e,h1,h2] at hh
    grind
  grind

theorem spectral (Z r v D : R) (hv : 0 < v) (hz : 1 < Z)
    (ht : 2 ≤ (Z+1)*(1-r)) (hd : (1-r)*v ≤ D) :
    (1-r)*v/(Z-r/(1-r)) ≤ D^2/((Z+1)*D-v) := by
  have hm := OrderedRing.mul_le_mul_of_nonneg_right ht (show 0 ≤ v by grind)
  rw [Semiring.mul_assoc] at hm
  obtain ⟨hp,hq,h⟩ := cross (Z+1) ((1-r)*v) D v hv (by grind) hm hd
  have e : (1-r)*v/(Z-r/(1-r)) = ((1-r)*v)^2/((Z+1)*((1-r)*v)-v) := by
    grind
  rw [e]
  exact frac _ _ _ _ hp hq h

#print axioms cross
#print axioms frac
#print axioms spectral
end WilsonSpectral
