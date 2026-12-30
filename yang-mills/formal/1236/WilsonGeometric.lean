import Std
open Lean.Grind
namespace WilsonGeometric
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]

/-- h is one half. Offset k denotes strictly positive distance k+1. -/
def weight (h : R) (k : Nat) := h^2 * h^(k+1)
def partialSum (f : Nat → R) (n : Nat) := ((List.range n).map f).sum

omit [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R] in
theorem step (f : Nat → R) (n : Nat) :
    partialSum f (n+1) = partialSum f n + f n := by
  simp [partialSum, List.range_succ]
  generalize List.map f (List.range n) = xs
  induction xs <;> simp_all <;> grind

omit [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R] in
theorem exactSum (h : R) (half : 2*h = 1) (n : Nat) :
    4 * partialSum (weight h) n + h^n = 1 := by
  induction n with
  | zero => simp [partialSum] <;> grind
  | succ n ih =>
    rw [step]
    unfold weight at *
    rw [Semiring.pow_succ h n]
    grind

theorem cap (h : R) (half : 2*h = 1) (f : Nat → R) (n : Nat)
    (dom : ∀ k, k < n → f k ≤ weight h k) :
    4 * partialSum f n ≤ 1 := by
  have cmp : partialSum f n ≤ partialSum (weight h) n := by
    induction n with
    | zero => simp [partialSum]
    | succ n ih =>
      rw [step, step]
      have h1 := ih (fun k hk => dom k (by omega))
      have h2 := dom n (by omega)
      grind
  have pos (m : Nat) : 0 ≤ h^m := by
    induction m with
    | zero => grind
    | succ m ih =>
      rw [Semiring.pow_succ h m]
      exact OrderedRing.mul_nonneg ih (by grind)
  have := pos n
  have := exactSum h half n
  grind

theorem row (h : R) (half : 2*h = 1) (w : Nat → Nat → R) (i n : Nat)
    (dom : ∀ k, k < n → w i (i+1+k) ≤ weight h k) :
    4 * partialSum (fun k => w i (i+1+k)) n ≤ 1 :=
  cap h half _ n dom

theorem column (h : R) (half : 2*h = 1) (w : Nat → Nat → R) (j n : Nat)
    (hn : n ≤ j) (dom : ∀ i, i < j → w i j ≤ h^2 * h^(j-i)) :
    4 * partialSum (fun k => w (j-(k+1)) j) n ≤ 1 := by
  apply cap h half
  intro k hk
  have d := dom (j-(k+1)) (by omega)
  rw [show j-(j-(k+1)) = k+1 by omega] at d
  exact d

#print axioms step
#print axioms exactSum
#print axioms cap
#print axioms row
#print axioms column
end WilsonGeometric
