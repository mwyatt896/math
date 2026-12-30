import Std

namespace WilsonReplica

open Lean.Grind

/-- Pull a constant out of a finite weighted sum. -/
theorem pullLeft {α R : Type} [CommRing R] (xs : List α) (a : R) (g : α → R) :
    (xs.map (fun x => a * g x)).sum = a * (xs.map g).sum := by
  induction xs with
  | nil => simp; grind
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons, ih]
    grind

/-- At a fixed conditioning record, independent copies have joint weight
    w x * w y. Neither normalization nor positivity is needed here. -/
theorem replica {α R : Type} [CommRing R] (xs : List α) (w f : α → R) :
    (xs.map (fun x => (xs.map (fun y => w x * w y * (f x * f y))).sum)).sum =
    ((xs.map (fun x => w x * f x)).sum)^2 := by
  let g := fun x => w x * f x
  have row (x : α) :
      (xs.map (fun y => w x * w y * (f x * f y))).sum =
      (xs.map g).sum * g x := by
    rw [show (fun y => w x * w y * (f x * f y)) = (fun y => g x * g y) by
          funext y; unfold g; grind, pullLeft]
    grind
  rw [funext row, pullLeft]
  change (xs.map g).sum * (xs.map g).sum = (xs.map g).sum ^ 2
  grind

#print axioms pullLeft
#print axioms replica
end WilsonReplica
