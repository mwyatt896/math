import Std
open Lean.Grind
namespace WilsonDegree
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]

def loss (e : Nat → R) : Nat → R
  | 0 => 0
  | n+1 => loss e n + e n

def retained (e : Nat → R) : Nat → R
  | 0 => 1
  | n+1 => retained e n * (1 - e n)

theorem productBound (e : Nat → R) (ok : ∀ i, 0 ≤ e i ∧ e i ≤ 1) (n : Nat) :
    0 ≤ loss e n ∧ 1 - loss e n ≤ retained e n := by
  induction n with
  | zero => simp [loss, retained] <;> grind
  | succ n ih =>
    rw [loss, retained]
    have h := ok n
    have p := OrderedRing.mul_nonneg ih.1 h.1
    have q := OrderedRing.mul_nonneg
      (show 0 ≤ retained e n - (1 - loss e n) by grind)
      (show 0 ≤ 1 - e n by grind)
    grind

theorem geometricLoss (e : Nat → R) (r a : R)
    (hr : r ≤ 1) (cap : ∀ i, e i ≤ a * r^i) (n : Nat) :
    (1-r)*loss e n ≤ a*(1-r^n) := by
  induction n with
  | zero => simp [loss] <;> grind
  | succ n ih =>
    rw [loss, Semiring.pow_succ r n]
    have hp := OrderedRing.mul_nonneg (show 0 ≤ 1-r by grind)
      (show 0 ≤ a*r^n-e n by have := cap n; grind)
    grind

theorem degreeBound (e : Nat → R) (r a : R)
    (ok : ∀ i, 0 ≤ e i ∧ e i ≤ 1) (hr : r ≤ 1)
    (cap : ∀ i, e i ≤ a * r^i) (n : Nat) :
    (1-r)*(1-retained e n) ≤ a*(1-r^n) := by
  have h := productBound e ok n
  have g := geometricLoss e r a hr cap n
  have p := OrderedRing.mul_nonneg (show 0 ≤ 1-r by grind)
    (show 0 ≤ retained e n - (1-loss e n) by grind)
  grind

theorem uniformFloor (e : Nat → R) (r budget : R)
    (ok : ∀ i, 0 ≤ e i ∧ e i ≤ 1) (hr : 0 ≤ r) (hb : 0 ≤ budget)
    (cap : ∀ i, e i ≤ budget*(1-r)*r^i) (n : Nat) :
    1-budget ≤ retained e n := by
  have aux (k : Nat) : 0 ≤ r^k ∧ loss e k + budget*r^k ≤ budget := by
    induction k with
    | zero => simp [loss] <;> grind
    | succ k ih =>
      rw [loss, Semiring.pow_succ r k]
      have hp := OrderedRing.mul_nonneg ih.1 hr
      have hc := cap k
      grind
  have ha := aux n
  have hp := OrderedRing.mul_nonneg hb ha.1
  have low := productBound e ok n
  grind

#print axioms uniformFloor
#print axioms productBound
#print axioms geometricLoss
#print axioms degreeBound
end WilsonDegree
