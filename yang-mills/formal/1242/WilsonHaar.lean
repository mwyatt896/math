import Std
open Lean.Grind
namespace WilsonHaar
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]

/-- Entries are (weight, reading). -/
def avg (xs : List (R × R)) (f : R → R) : R :=
  (xs.map fun p => p.1 * f p.2).sum

omit [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R] in
theorem expand (xs : List (R × R)) (a : R) :
    avg xs (fun x => (x-a)^2) =
      avg xs (fun x => x^2) - 2*a*avg xs id + a^2*avg xs (fun _ => 1) := by
  induction xs with
  | nil => simp [avg] <;> grind
  | cons p xs ih =>
    simp only [avg, List.map_cons, List.sum_cons, id_eq] at ih ⊢
    grind

theorem positive (xs : List (R × R)) (a : R)
    (hw : ∀ p ∈ xs, 0 ≤ p.1) :
    0 ≤ avg xs (fun x => (x-a)^2) := by
  induction xs with
  | nil => simp [avg] <;> grind
  | cons p xs ih =>
    have hp := hw p (by simp)
    have ht := ih (fun q h => hw q (by simp [h]))
    have h := OrderedRing.mul_nonneg hp (OrderedRing.sq_nonneg (a := p.2-a))
    simp only [avg, List.map_cons, List.sum_cons] at ht ⊢
    grind

theorem jensen (xs : List (R × R))
    (hw : ∀ p ∈ xs, 0 ≤ p.1) (norm : avg xs (fun _ => 1) = 1) :
    (avg xs id)^2 ≤ avg xs (fun x => x^2) := by
  have h := positive xs (avg xs id) hw
  rw [expand, norm] at h
  grind

#print axioms expand
#print axioms positive
#print axioms jensen
end WilsonHaar
