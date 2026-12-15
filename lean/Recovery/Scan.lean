import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
  Exact cost accounting for arbitrary scans.
  A true step finds a pivot. A false step adds a negative direction.
  The ring and query interpretation is proved in the manuscript.
-/
namespace Scan

def P (q : ℕ) : ℕ → ℕ
  | 0 => 0
  | d+1 => P q d + q^d

def wins : List Bool → ℕ
  | [] => 0
  | true :: xs => wins xs + 1
  | false :: xs => wins xs

def lastDim (d : ℕ) : List Bool → ℕ
  | [] => d
  | true :: xs => lastDim d xs
  | false :: xs => lastDim (d+1) xs

def raw (q d : ℕ) : List Bool → ℕ
  | [] => 0
  | true :: xs => q^d + raw q d xs
  | false :: xs => q^d + raw q (d+1) xs

theorem dims (d : ℕ) (xs : List Bool) :
    d ≤ lastDim d xs ∧ lastDim d xs + wins xs = d + xs.length := by
  induction xs generalizing d with
  | nil => simp [lastDim,wins]
  | cons a xs ih =>
    cases a
    · specialize ih (d+1)
      simp only [List.length_cons,lastDim,wins]
      omega
    · specialize ih d
      simp only [List.length_cons,lastDim,wins]
      omega

theorem layer {q : ℕ} (hq : 2 ≤ q) (d : ℕ) (xs : List Bool) :
    P q d + raw q d xs ≤ P q (lastDim d xs) + wins xs*q^(lastDim d xs) := by
  induction xs generalizing d with
  | nil => simp [raw,lastDim,wins]
  | cons a xs ih =>
    cases a
    · specialize ih (d+1)
      rw [P] at ih
      simp only [lastDim,raw,wins]
      omega
    · specialize ih d
      have le := Nat.pow_le_pow_right (n := q) (by omega) (dims d xs).1
      simp only [lastDim,raw,wins,Nat.add_mul,Nat.one_mul]
      omega

theorem terminal {q : ℕ} (hq : 2 ≤ q) (d r : ℕ) :
    P q d + r*q^d ≤ P q (d+r) := by
  induction r with
  | zero => simp
  | succ r ih =>
    have le : q^d ≤ q^(d+r) := Nat.pow_le_pow_right (by omega) (by omega)
    rw [← Nat.add_assoc, P, Nat.succ_mul]
    omega

theorem exponential {q : ℕ} (hq : 2 ≤ q) (t : ℕ) : t+1 ≤ q^t := by
  induction t with
  | zero => simp
  | succ t ih =>
    rw [pow_succ]
    have h := Nat.mul_le_mul_left (q^t) hq
    omega

theorem budget {q : ℕ} (hq : 2 ≤ q) (d r : ℕ) :
    r*q^d ≤ r + (q^(d+r-1) - 1) := by
  cases r with
  | zero => simp
  | succ t =>
    have h := Nat.mul_le_mul_right (q^d) (exponential hq t)
    rw [← Nat.add_assoc, Nat.add_sub_cancel, pow_add, Nat.mul_comm (q^d)]
    omega

/-- The indices are the initial negative dimension, number of layers minus
one, total raw allowance and number of first-candidate credits. -/
inductive Trace (q h : ℕ) : ℕ → ℕ → ℕ → ℕ → Prop
  | stop {d : ℕ} (xs : List Bool) (len : d + xs.length = h) :
      Trace q h d 0 (raw q d xs) 0
  | more {d n cost credits : ℕ} (xs : List Bool) (len : d + xs.length = h)
      (tail : Trace q h (lastDim d xs) n cost credits) :
      Trace q h d (n+1) (raw q d xs + cost) (wins xs + credits)

theorem telescope {q h d n cost credits : ℕ} (hq : 2 ≤ q)
    (tr : Trace q h d n cost credits) :
    P q d + cost ≤ P q h + n*(q^(h-1)-1) + credits := by
  induction tr with
  | @stop d xs len =>
    have a := layer hq d xs
    have b := terminal hq (lastDim d xs) (wins xs)
    rw [(dims d xs).2,len] at b
    omega
  | @more d n cost credits xs len tail ih =>
    have a := layer hq d xs
    have b := budget hq (lastDim d xs) (wins xs)
    rw [(dims d xs).2,len] at b
    rw [Nat.succ_mul]
    omega

theorem adaptive {q h n cost credits free paid : ℕ} (hq : 2 ≤ q)
    (tr : Trace q h 0 n cost credits)
    (use : paid + credits + free ≤ cost) :
    paid + free ≤ P q h + n*(q^(h-1)-1) := by
  have ht := telescope hq tr
  omega

#print axioms adaptive
end Scan
