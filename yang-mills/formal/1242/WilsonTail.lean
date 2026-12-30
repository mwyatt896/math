import Std
open Lean.Grind
namespace WilsonTail
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]

/-- Sum of n terms starting at k, with first omitted term a (k+n). -/
def tail (a : Nat → R) (k : Nat) : Nat → R
  | 0 => 0
  | n+1 => tail a k n + a (k+n)

theorem telescope (a : Nat → R) (k n : Nat) (r : R)
    (ratio : ∀ i, k ≤ i → a (i+1) ≤ r*a i) :
    (1-r)*tail a k n + a (k+n) ≤ a k := by
  induction n with
  | zero => simp [tail] <;> grind
  | succ n ih =>
    have h := ratio (k+n) (by omega)
    rw [tail, Nat.add_succ]
    grind

theorem remainder (a : Nat → R) (k n : Nat) (r : R)
    (nonneg : ∀ i, k ≤ i → 0 ≤ a i)
    (ratio : ∀ i, k ≤ i → a (i+1) ≤ r*a i) :
    (1-r)*tail a k n ≤ a k := by
  have h := telescope a k n r ratio
  have p := nonneg (k+n) (by omega)
  grind

theorem cap (a : Nat → R) (k n : Nat) (r B : R) (small : r < 1)
    (nonneg : ∀ i, k ≤ i → 0 ≤ a i)
    (ratio : ∀ i, k ≤ i → a (i+1) ≤ r*a i)
    (budget : a k ≤ (1-r)*B) :
    tail a k n ≤ B := by
  have h := remainder a k n r nonneg ratio
  by_cases ok : tail a k n ≤ B
  · exact ok
  have p := OrderedRing.mul_pos (show 0 < 1-r by grind)
    (show 0 < tail a k n - B by grind)
  grind

theorem finiteGeometric (a : Nat → R) (k n : Nat) (r : R) (pos : 0 ≤ r) (small : r < 1)
    (ratio : ∀ i, k ≤ i → a (i+1) ≤ r*a i) :
    (1-r)*tail a k n ≤ (1-r^n)*a k := by
  have aux (m : Nat) : a (k+m) ≤ r^m*a k := by
    induction m with
    | zero => simp <;> grind
    | succ m ih =>
      have h := ratio (k+m) (by omega)
      have p := OrderedRing.mul_le_mul_of_nonneg_left ih pos
      rw [Nat.add_succ, Semiring.pow_succ r m]
      grind
  induction n with
  | zero => simp [tail] <;> grind
  | succ n ih =>
    have h := OrderedRing.mul_le_mul_of_nonneg_left (aux n) (show 0 ≤ 1-r by grind)
    rw [tail, Semiring.pow_succ r n]
    grind

#print axioms telescope
#print axioms remainder
#print axioms cap
#print axioms finiteGeometric
end WilsonTail
