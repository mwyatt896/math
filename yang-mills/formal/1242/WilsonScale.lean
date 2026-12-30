import Std
open Lean.Grind
namespace WilsonScale
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]

def energy (xs : List (R × R)) : R := (xs.map fun p => p.1^2).sum
def loadSq (xs : List (R × R)) : R := (xs.map fun p => p.2^2).sum
def pairing (xs : List (R × R)) : R := (xs.map fun p => p.1*p.2).sum

theorem square (x : R) : 0 ≤ x^2 := by
  exact OrderedRing.sq_nonneg

theorem sumYoung (xs : List (R × R)) :
    0 ≤ energy xs + 2 * pairing xs + loadSq xs := by
  induction xs with
  | nil => simp [energy, pairing, loadSq] <;> grind
  | cons p xs ih =>
    have h := square (p.1+p.2)
    simp [energy, pairing, loadSq] at ih ⊢
    grind

theorem halfGap (xs : List (R × R)) (bound : loadSq xs ≤ energy xs)
    (H : R) (form : 2*H = 2*energy xs + pairing xs) :
    energy xs ≤ 2*H := by
  have h := sumYoung xs
  grind
#print axioms square
#print axioms sumYoung
#print axioms halfGap
end WilsonScale
