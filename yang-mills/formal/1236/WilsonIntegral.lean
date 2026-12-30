import Std
open Lean.Grind
namespace WilsonIntegral

variable {Ω R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]

/-- A normalized positive linear functional on all sample functions.
    This assumes existence and does not construct an integral. -/
structure Expectation (Ω R : Type) [CommRing R] [LE R] where
  E : (Ω → R) → R
  unit : E (fun _ => 1) = 1
  add : ∀ f g, E (fun x => f x + g x) = E f + E g
  scale : ∀ (a : R) f, E (fun x => a * f x) = a * E f
  pos : ∀ f, (∀ x, 0 ≤ f x) → 0 ≤ E f

variable (P : Expectation Ω R)
def center (f : Ω → R) (x : Ω) := f x - P.E f
def variance (f : Ω → R) := P.E (fun x => (center P f x)^2)
def covariance (f g : Ω → R) := P.E (fun x => center P f x * center P g x)

theorem variance_nonneg (f : Ω → R) : 0 ≤ variance P f :=
  P.pos _ (fun _ => OrderedRing.sq_nonneg)

theorem quadratic (f g : Ω → R) (u v : R) :
    0 ≤ u^2 * variance P f + (2*u*v) * covariance P f g + v^2 * variance P g := by
  unfold variance covariance
  rw [← P.scale, ← P.scale, ← P.scale, ← P.add, ← P.add]
  apply P.pos
  intro x
  have h : 0 ≤ (u * center P f x + v * center P g x)^2 := OrderedRing.sq_nonneg
  grind

theorem determinant (a b c : R) (ha : 0 ≤ a) (hc : 0 ≤ c)
    (q : ∀ u v : R, 0 ≤ u^2*a + (2*u*v)*b + v^2*c) : b^2 ≤ a*c := by
  by_cases neg : 0 < b^2 - a*c
  · by_cases z : a = 0
    · subst a
      have h := q (-(c+1)) b
      have := OrderedRing.mul_nonneg hc (show 0 ≤ b^2 from OrderedRing.sq_nonneg)
      grind
    have h := q b (-a)
    have := OrderedRing.mul_pos (show 0 < a by grind) neg
    grind
  grind

theorem centered_cauchy (f g : Ω → R) :
    (covariance P f g)^2 ≤ variance P f * variance P g :=
  determinant _ _ _ (variance_nonneg P f) (variance_nonneg P g) (quadratic P f g)

#print axioms variance_nonneg
#print axioms quadratic
#print axioms determinant
#print axioms centered_cauchy
end WilsonIntegral
