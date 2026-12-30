import Std
open Lean.Grind
namespace WilsonGram
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]

def form (a b c x y : R) := a*x^2 + 2*b*x*y + c*y^2

theorem psd (a b c x y : R) (ha : 0 ≤ a) (hc : 0 ≤ c)
    (det : b^2 ≤ a*c) : 0 ≤ form a b c x y := by
  by_cases h : a = 0
  · subst a
    have hb : b = 0 := by
      by_cases t : 0 < b
      · have := OrderedRing.mul_pos t t
        grind
      by_cases u : 0 < -b
      · have := OrderedRing.mul_pos u u
        grind
      grind
    have := OrderedRing.mul_nonneg hc (show 0 ≤ y^2 from OrderedRing.sq_nonneg)
    subst b
    unfold form
    grind
  · have sq : 0 ≤ (a*x+b*y)^2 := OrderedRing.sq_nonneg
    have rest := OrderedRing.mul_nonneg (show 0 ≤ a*c-b^2 by grind)
      (show 0 ≤ y^2 from OrderedRing.sq_nonneg)
    have id : a * form a b c x y = (a*x+b*y)^2 + (a*c-b^2)*y^2 := by
      unfold form
      grind
    by_cases neg : 0 < -form a b c x y
    · have := OrderedRing.mul_pos (show 0 < a by grind) neg
      grind
    grind

/-- G and H are the initial and evolved Gram entries for two centered tests. -/
theorem compare (q G11 G12 G22 H11 H12 H22 x y : R)
    (first : H11 ≤ q*G11) (second : H22 ≤ q*G22)
    (det : (q*G12-H12)^2 ≤ (q*G11-H11)*(q*G22-H22)) :
    form H11 H12 H22 x y ≤ q * form G11 G12 G22 x y := by
  have p := psd _ _ _ x y (by grind) (by grind) det
  unfold form at *
  grind

#print axioms psd
#print axioms compare
end WilsonGram
