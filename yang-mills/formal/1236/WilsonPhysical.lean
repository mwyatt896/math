import Std
open Lean.Grind
namespace WilsonPhysical
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]

/-- E n may be the squared norm of a centered reading after n transfer blocks.
    The single-block bound is an input. -/
theorem decay (E : Nat → R) (q : R) (hq : 0 ≤ q)
    (step : ∀ n, E (n+1) ≤ q * E n) (n : Nat) :
    E n ≤ q^n * E 0 := by
  induction n with
  | zero => grind
  | succ n ih =>
    have hs := step n
    have hm := OrderedRing.mul_le_mul_of_nonneg_left ih hq
    rw [Semiring.pow_succ]
    grind

#print axioms decay
end WilsonPhysical
