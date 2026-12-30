import Std
open Lean.Grind
namespace WilsonCopies
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]
variable {α : Type}

def diffSq (f : α → R) (p : α × α) := (f p.1 - f p.2)^2

/-- The two independent-copy identities and expectation properties are inputs.
    This formulation needs no finite support or division by two. -/
theorem varianceReduction (E : (α × α → R) → R) (V : (α → R) → R)
    (f g : α → R) (L : R)
    (mono : ∀ u v, (∀ p, u p ≤ v p) → E u ≤ E v)
    (scale : E (fun p => L^2 * diffSq f p) = L^2 * E (diffSq f))
    (copyF : E (diffSq f) = 2 * V f)
    (copyG : E (diffSq g) = 2 * V g)
    (lip : ∀ x y, (g x - g y)^2 ≤ L^2 * (f x - f y)^2) :
    V g ≤ L^2 * V f := by
  have h := mono (diffSq g) (fun p => L^2 * diffSq f p) (fun p => lip p.1 p.2)
  rw [scale, copyF, copyG] at h
  grind

#print axioms varianceReduction
end WilsonCopies
