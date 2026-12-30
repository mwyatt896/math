import Std
open Lean.Grind
namespace Slow1248
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]

/-- A unit eigenvector, its retained squared norm p, omitted distance r,
    one-step eigenvalue s, and one-block squared eigenvalue t.
    z is the replica moment on its projection. -/
theorem compress (s p r t z e g : R)
    (hr : 0 ≤ r) (hs : 1 ≤ 2*s) (he : s*r ≤ e)
    (split : p+r^2 = 1) (hmargin : 4*e^2 < 1)
    (ht : 0 ≤ t) (cross : t*p^2 ≤ z) (replica : z ≤ (1-g)*p) :
    (1-4*e^2)*t ≤ 1-g := by
  have aux := OrderedRing.mul_nonneg (show 0 ≤ 2*s-1 by grind) hr
  have hh := OrderedRing.mul_nonneg (show 0 ≤ 2*e-r by grind) (show 0 ≤ 2*e+r by grind)
  have hp : 0 < p := by grind
  have err := OrderedRing.mul_nonneg (show 0 ≤ p-(1-4*e^2) by grind) ht
  by_cases h : (1-4*e^2)*t ≤ 1-g
  · exact h
  have := OrderedRing.mul_pos (show 0 < p*t-(1-g) by grind) hp
  grind

/-- A weighted sum of diagonal and signed interaction entries certifies
    a replica bound on a frame, allowing redundant vectors. -/
def form (xs : List (R × R)) : R := (xs.map Prod.fst).sum
def gram (xs : List (R × R)) : R := (xs.map Prod.snd).sum

theorem addBudget (g : R) (xs : List (R × R)) 
    (bound : ∀ u ∈ xs, u.1 ≤ (1-g)*u.2) : form xs ≤ (1-g)*gram xs := by
  induction xs with
  | nil => simp [form,gram] <;> grind
  | cons u xs ih =>
    have a := bound u (by simp)
    have b := ih (fun v hv => bound v (by simp [hv]))
    simp [form,gram] at b ⊢
    grind

#print axioms compress
#print axioms addBudget
end Slow1248
