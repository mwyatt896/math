import Std

namespace WilsonParity

/-- Each loop records its number of center crossings and its trace. -/
abbrev Loop := Nat × Rat

def crossings : List Loop → Nat
  | [] => 0
  | (n, _) :: xs => n + crossings xs

def evaluate (z : Rat) : List Loop → Rat
  | [] => 1
  | (n, a) :: xs => (z ^ n * a) * evaluate z xs

def project (xs : List Loop) : Rat :=
  (evaluate 1 xs + evaluate (-1) xs) / 2

theorem addPow (z : Rat) (n m : Nat) : z^(n+m) = z^n * z^m := by
  induction m with
  | zero => simp
  | succ m ih => rw [← Nat.add_assoc, Rat.pow_succ, ih, Rat.pow_succ, Rat.mul_assoc]

theorem evenPow (k : Nat) : (-1 : Rat)^(2*k) = 1 := by
  induction k with
  | zero => decide
  | succ k ih => rw [Nat.mul_succ, addPow, ih]; grind

theorem onePow (k : Nat) : (1 : Rat)^k = 1 := by
  induction k with
  | zero => decide
  | succ k ih => rw [Rat.pow_succ, ih]; grind

theorem factor (z : Rat) (xs : List Loop) :
    evaluate z xs = z ^ crossings xs * evaluate 1 xs := by
  induction xs with
  | nil => simp [evaluate, crossings]
  | cons x xs ih =>
    obtain ⟨n,a⟩ := x
    rw [evaluate, ih, crossings, addPow, evaluate, onePow]
    grind

theorem evenProjection (xs : List Loop) (k : Nat) (h : crossings xs = 2*k) :
    project xs = evaluate 1 xs := by
  unfold project
  rw [factor (-1), h, evenPow]
  grind

theorem oddProjection (xs : List Loop) (k : Nat) (h : crossings xs = 2*k+1) :
    project xs = 0 := by
  unfold project
  rw [factor (-1), h, Rat.pow_succ, evenPow]
  grind

#print axioms addPow
#print axioms evenPow
#print axioms onePow
#print axioms factor
#print axioms evenProjection
#print axioms oddProjection
end WilsonParity
