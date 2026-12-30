import Std
namespace WilsonCovariance
open Lean.Grind
variable {α R : Type} [CommRing R]

def moment (xs : List α) (w f : α → R) := (xs.map fun x => w x * f x).sum

/-- Unnormalized weighted covariance, with no division by the total mass. -/
theorem pairDifferences (xs : List α) (w f g : α → R) :
    (xs.map fun x => (xs.map fun y =>
      w x * w y * (f x - f y) * (g x - g y)).sum).sum =
    2 * ((xs.map w).sum * moment xs w (fun x => f x * g x) -
      moment xs w f * moment xs w g) := by
  have row (x : α) : (xs.map fun y =>
      w x * w y * (f x - f y) * (g x - g y)).sum =
      w x * (f x * g x * (xs.map w).sum - f x * moment xs w g -
        g x * moment xs w f + moment xs w (fun y => f y * g y)) := by
    unfold moment
    induction xs with
    | nil => simp <;> grind
    | cons y ys ih =>
      simp only [List.map_cons, List.sum_cons]
      grind
  rw [funext row]
  have outer (a b c d : R) :
      (xs.map fun x => w x * (f x * g x * a - f x * b - g x * c + d)).sum =
      moment xs w (fun y => f y * g y) * a - moment xs w f * b -
        moment xs w g * c + (xs.map w).sum * d := by
    clear row
    unfold moment
    induction xs with
    | nil => simp <;> grind
    | cons y ys ih =>
      simp only [List.map_cons, List.sum_cons]
      grind
  rw [outer]
  grind

#print axioms pairDifferences
end WilsonCovariance
