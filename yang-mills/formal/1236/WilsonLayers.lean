import Std
open Lean.Grind

namespace WilsonLayers
variable {V : Type} [AddCommGroup V]
open AddCommGroup AddCommMonoid

def layer (P : Nat → V → V) (i : Nat) (x : V) : V :=
  P i x - P (i+1) x

theorem cancel (P : Nat → V → V) (i : Nat)
    (nested : ∀ x, P i (P (i+1) x) = P (i+1) x)
    (idem : ∀ x, P (i+1) (P (i+1) x) = P (i+1) x) (x : V) :
    layer P i (P (i+1) x) = 0 := by
  unfold layer
  rw [nested, idem]
  exact sub_self _

/-- Sum over j = k,...,k+n-1 of Q_i T Q_j x. -/
def actions (P : Nat → V → V) (T : V → V) (i k : Nat) (x : V) : Nat → V
  | 0 => 0
  | n+1 => actions P T i k x n + layer P i (T (layer P (k+n) x))

theorem future (P : Nat → V → V) (T : V → V)
    (pSub : ∀ j a b, P j (a-b) = P j a - P j b)
    (tSub : ∀ a b, T (a-b) = T a - T b)
    (i n : Nat) (terminal : ∀ x, P (i+1+n) x = 0) (x : V) :
    layer P i (T (P (i+1) x)) = actions P T i (i+1) x n := by
  have step (k : Nat) : actions P T i (i+1) x k =
      layer P i (T (P (i+1) x)) - layer P i (T (P (i+1+k) x)) := by
    induction k with
    | zero => simp only [actions, Nat.add_zero, sub_self]
    | succ k ih =>
      rw [actions, ih]
      unfold layer
      rw [tSub, pSub, pSub]
      have swap (a b c d : V) : a-b-(c-d) = a-c-(b-d) := by
        simp only [sub_eq_add_neg, neg_add, neg_neg, add_assoc]
        rw [add_left_comm (-b)]
      rw [swap (P i _) (P i _) (P (i+1) _) (P (i+1) _)]
      have tel (a b c : V) : a-b+(b-c) = a-c := by
        rw [sub_eq_add_neg b c, ← add_assoc, sub_add_cancel, sub_eq_add_neg]
      exact tel _ _ _
  have zz : (0 : V) - 0 = 0 := sub_self _
  have tz : T 0 = 0 := by
    have h := tSub 0 0
    rw [zz, sub_self] at h
    exact h
  have pz (j : Nat) : P j 0 = 0 := by
    have h := pSub j 0 0
    rw [zz, sub_self] at h
    exact h
  rw [step, terminal, tz]
  unfold layer
  rw [pz, pz]
  simp only [sub_self, sub_eq_add_neg, neg_zero, add_zero]

#print axioms cancel
#print axioms future
end WilsonLayers
