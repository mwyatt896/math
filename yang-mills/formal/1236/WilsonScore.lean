import Std
open Lean.Grind
namespace WilsonScore

variable {R : Type} [CommRing R]

/-- Weighted products of two readings on a finite list of outcomes. -/
def pair {Ω : Type} (xs : List Ω) (w f g : Ω → R) : R :=
  (xs.map fun x => w x * f x * g x).sum

variable {Ω : Type}

theorem expand (xs : List Ω) (w f g : Ω → R) (a b : R) :
    let h := fun x => a*f x - b*g x
    pair xs w h h =
      a^2 * pair xs w f f - 2*a*b * pair xs w f g + b^2 * pair xs w g g := by
  induction xs with
  | nil => simp [pair] <;> grind
  | cons x xs ih =>
    simp only [pair, List.map_cons, List.sum_cons] at ih ⊢
    grind

variable [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R]

theorem positive (xs : List Ω) (w f : Ω → R) (hw : ∀ x ∈ xs, 0 ≤ w x) :
    0 ≤ pair xs w f f := by
  induction xs with
  | nil => simp [pair] <;> grind
  | cons x xs ih =>
    have ht := ih (fun y h => hw y (by simp [h]))
    have h := OrderedRing.mul_nonneg (hw x (by simp)) (OrderedRing.sq_nonneg (a := f x))
    simp only [pair, List.map_cons, List.sum_cons] at ht ⊢
    grind

/-- Taking f and g centered gives the score covariance inequality.
    No normalization, division, or positive variance is required. -/
theorem cauchy (xs : List Ω) (w f g : Ω → R) (hw : ∀ x ∈ xs, 0 ≤ w x) :
    (pair xs w f g)^2 ≤ pair xs w f f * pair xs w g g := by
  let A := pair xs w f f
  let B := pair xs w f g
  let C := pair xs w g g
  have sq (a b : R) : 0 ≤ a^2*A - 2*a*b*B + b^2*C := by
    change 0 ≤ a^2*pair xs w f f - 2*a*b*pair xs w f g + b^2*pair xs w g g
    rw [← expand xs w f g a b]
    exact positive xs w _ hw
  have hA : 0 ≤ A := positive xs w f hw
  have hC : 0 ≤ C := positive xs w g hw
  change B^2 ≤ A*C
  by_cases hp : 0 < C
  · have h := sq C B
    apply Classical.byContradiction
    intro bad
    have ht : 0 < B^2 - A*C := by grind
    have := OrderedRing.mul_pos hp ht
    grind
  · have hc : C = 0 := by grind
    rw [hc] at sq ⊢
    have k := sq B (A+1)
    have := OrderedRing.mul_nonneg hA (OrderedRing.sq_nonneg (a := B))
    grind

#print axioms expand
#print axioms positive
#print axioms cauchy
end WilsonScore
