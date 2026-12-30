import Std
open Lean.Grind
namespace WilsonTangent
variable {R : Type} [Field R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]

omit [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R] in
theorem remainder (u t : R) :
    (24*u+t^2)*(24+u) - (24+t)^2*u = 24*(u-t)^2 := by grind

theorem support (u t : R) (hu : 0 ≤ u) :
    (24+t)^2*(u/(24+u)) ≤ 24*u+t^2 := by
  have h : u/(24+u)*(24+u) = u := by grind
  have e : (24*u+t^2-(24+t)^2*(u/(24+u)))*(24+u) = 24*(u-t)^2 := by
    rw [← remainder u t]
    grind
  have h0 := OrderedRing.sq_nonneg (a := u-t)
  by_cases bad : 0 < (24+t)^2*(u/(24+u))-(24*u+t^2)
  · have hp := OrderedRing.mul_pos bad (show 0 < 24+u by grind)
    grind
  grind

variable {α : Type}
def avg (xs : List α) (w f : α → R) := (xs.map fun x => w x * f x).sum

theorem integrated (xs : List α) (w u : α → R) (t : R)
    (hw : ∀ x, 0 ≤ w x) (hu : ∀ x, 0 ≤ u x) :
    (24+t)^2*avg xs w (fun x => u x/(24+u x)) ≤
      24*avg xs w u + t^2*(xs.map w).sum := by
  unfold avg
  induction xs with
  | nil => simp <;> grind
  | cons x xs ih =>
    have h := OrderedRing.mul_le_mul_of_nonneg_left (support (u x) t (hu x)) (hw x)
    simp only [List.map_cons, List.sum_cons]
    grind

theorem bound (t m y : R) (ht : 0 ≤ t) (hm : m ≤ t)
    (h : (24+t)^2*y ≤ 24*m+t^2) : y ≤ t/(24+t) := by
  have e : t/(24+t)*(24+t) = t := by grind
  by_cases bad : 0 < y-t/(24+t)
  · have hp := OrderedRing.mul_pos bad (show 0 < 24+t by grind)
    have hp2 : 0 < y*(24+t)-t := by grind
    have hp' := OrderedRing.mul_pos hp2 (show 0 < 24+t by grind)
    grind
  grind

theorem jensen (xs : List α) (w u : α → R) (t : R)
    (hw : ∀ x, 0 ≤ w x) (hu : ∀ x, 0 ≤ u x)
    (norm : (xs.map w).sum = 1) (ht : 0 ≤ t) (hm : avg xs w u ≤ t) :
    avg xs w (fun x => u x/(24+u x)) ≤ t/(24+t) := by
  have h := integrated xs w u t hw hu
  rw [norm, Semiring.mul_one] at h
  exact bound _ _ _ ht hm h

#print axioms remainder
#print axioms support
#print axioms integrated
#print axioms bound
#print axioms jensen
end WilsonTangent
