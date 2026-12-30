import Std
open Lean.Grind
namespace WilsonAxial
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]

theorem quarter (u d : R) (hu : 0 ≤ u) (hd : (192+12*u)*d = 48+u) :
    4*d ≤ 1 := by
  by_cases h : 4*d ≤ 1
  · exact h
  · have hp := OrderedRing.mul_nonneg hu (show 0 ≤ 4*d-1 by grind)
    grind

/-- Numerator of the derivative of 3D+uD², after removing the
    positive denominator (192+12u)². -/
theorem derivative (u d : R) (hu : 0 ≤ u) (hi : 100*u ≤ 729)
    (hd : (192+12*u)*d = 48+u) :
    0 < (48+u)^2-1152-768*u*d := by
  have hp := OrderedRing.mul_nonneg hu (show 0 ≤ 1-4*d by
    have := quarter u d hu hd
    grind)
  have hsq : 0 ≤ u^2 := OrderedRing.sq_nonneg
  grind

/-- Direct denominator-free certificate for 1-3D-uD² ≥ 3/25. -/
theorem axialFloor (u : R) (hu : 0 ≤ u) (hi : 100*u ≤ 729) :
    3*(192+12*u)^2 ≤
      25*((192+12*u)^2-3*(48+u)*(192+12*u)-u*(48+u)^2) := by
  have h : 0 ≤ 729-100*u := by grind
  have h2 := OrderedRing.mul_nonneg hu h
  have h3 := OrderedRing.mul_nonneg hu h2
  grind

#print axioms quarter
#print axioms derivative
#print axioms axialFloor
end WilsonAxial
