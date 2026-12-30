import Std
open Lean.Grind
namespace WilsonJoin
variable {R : Type} [Field R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]

theorem coefficients (d b c r : R) (hd : d = c*(1+r^2)) (hb : b = c*r) :
    d - 2*b*r = c*(1-r^2) ∧ c*(d-c) = b^2 ∧ d-2*b = c*(1-r)^2 := by
  grind

theorem completeSquare (d b c r x y : R) (hd : d = c*(1+r^2)) (hb : b = c*r) :
    d*y^2 - 2*b*x*y = c*(y-r*x)^2 + c*r^2*(y^2-x^2) := by grind

theorem scaled (c r A B : R) (hc : 0 < c)
    (h : c*(1-r^2)*A ≤ c*r^2*(B-A)) : A ≤ r^2*B := by
  by_cases bad : 0 < A-r^2*B
  · have := OrderedRing.mul_pos hc bad
    grind
  grind

theorem join (d b c r A B : R) (hc : 0 < c)
    (hd : d = c*(1+r^2)) (hb : b = c*r)
    (h : c*(d-2*b*r)*A ≤ b^2*(B-A)) : A ≤ r^2*B := by
  apply scaled (c*c) r A B (OrderedRing.mul_pos hc hc)
  rw [(coefficients d b c r hd hb).1, hb, ← Semiring.mul_assoc, show (c*r)^2 = c*c*r^2 by grind] at h
  exact h

theorem iterate (d b c r : R) (hc : 0 < c)
    (hd : d = c*(1+r^2)) (hb : b = c*r) (E : Nat → R)
    (step : ∀ n, c*(d-2*b*r)*E (n+1) ≤ b^2*(E n-E (n+1))) (n : Nat) :
    E n ≤ (r^2)^n * E 0 := by
  induction n with
  | zero => grind
  | succ n ih =>
    have hs := join d b c r _ _ hc hd hb (step n)
    have hm := OrderedRing.mul_le_mul_of_nonneg_left ih (OrderedRing.sq_nonneg (a := r))
    rw [Semiring.pow_succ]
    grind

#print axioms coefficients
#print axioms completeSquare
#print axioms scaled
#print axioms join
#print axioms iterate
end WilsonJoin
