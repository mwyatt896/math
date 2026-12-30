import Std
namespace WilsonTotal
open Lean.Grind
variable {α β R : Type} [CommRing R]

def avg (xs : List α) (w f : α → R) : R :=
  (xs.map (fun x => w x * f x)).sum

def variance (xs : List α) (w f : α → R) : R :=
  avg xs w (fun x => (f x - avg xs w f)^2)

theorem expand (xs : List α) (w f : α → R) (c : R) :
    avg xs w (fun x => (f x - c)^2) =
    avg xs w (fun x => f x ^ 2) - 2*c*avg xs w f +
    c^2 * avg xs w (fun _ => 1) := by
  induction xs with
  | nil => simp [avg]; grind
  | cons x xs ih =>
    simp only [avg, List.map_cons, List.sum_cons] at *
    grind

theorem shift (xs : List α) (w f : α → R) (c : R)
    (hn : avg xs w (fun _ => 1) = 1) :
    avg xs w (fun x => (f x - c)^2) =
    variance xs w f + (avg xs w f - c)^2 := by
  unfold variance
  rw [expand, expand xs w f (avg xs w f), hn]
  grind

theorem add (xs : List α) (w f g : α → R) :
    avg xs w (fun x => f x + g x) = avg xs w f + avg xs w g := by
  induction xs with
  | nil => simp [avg]; grind
  | cons x xs ih =>
    simp only [avg, List.map_cons, List.sum_cons] at *
    grind

/-- Total variance for a finite two-stage law. The identity also holds
    for signed weights. The outer law need not be normalized. -/
theorem total (xs : List α) (w : α → R) (ys : α → List β)
    (p f : α → β → R) (hn : ∀ x, avg (ys x) (p x) (fun _ => 1) = 1) :
    let m := fun x => avg (ys x) (p x) (f x)
    avg xs w (fun x => avg (ys x) (p x) (fun y => (f x y - avg xs w m)^2)) =
    avg xs w (fun x => variance (ys x) (p x) (f x)) + variance xs w m := by
  intro m
  have h := fun x => shift (ys x) (p x) (f x) (avg xs w m) (hn x)
  rw [funext h]
  exact add xs w (fun x => variance (ys x) (p x) (f x)) (fun x => (m x - avg xs w m)^2)

#print axioms expand
#print axioms shift
#print axioms add
#print axioms total
end WilsonTotal
