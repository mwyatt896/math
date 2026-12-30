import Std
open Lean.Grind
namespace WilsonInfluence
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]

theorem absorb (A B C : R) (rec : C ≤ A + B*C) :
    (1-B)*C ≤ A := by grind

/-- Any scalar supersolution bounds the propagated influence. -/
theorem fixedPoint (A B C M : R) (small : B < 1)
    (rec : C ≤ A + B*C) (budget : A ≤ (1-B)*M) : C ≤ M := by
  by_cases h : C ≤ M
  · exact h
  have hp := OrderedRing.mul_pos (show 0 < 1-B by grind) (show 0 < C-M by grind)
  grind

/-- Feedback through an intermediate layer costs B*A. -/
theorem twoStage (A B C D u v : R) (hB : 0 ≤ B)
    (first : C ≤ u+B*D) (second : D ≤ v+A*C) :
    (1-B*A)*C ≤ u+B*v := by
  have hp := OrderedRing.mul_le_mul_of_nonneg_left second hB
  grind

theorem twoStageCap (A B C D u v M : R) (hB : 0 ≤ B) (small : B*A < 1)
    (first : C ≤ u+B*D) (second : D ≤ v+A*C)
    (budget : u+B*v ≤ (1-B*A)*M) : C ≤ M := by
  have hp := twoStage A B C D u v hB first second
  exact fixedPoint (u+B*v) (B*A) C M small (by grind) budget

#print axioms absorb
#print axioms fixedPoint
#print axioms twoStage
#print axioms twoStageCap
end WilsonInfluence
