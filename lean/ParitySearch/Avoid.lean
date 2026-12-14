import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Ring

/-!
# Simultaneous separation by a single evaluation point

Identify a binary word with its coefficient polynomial over a field
of characteristic two. A span then becomes a set closed under subtraction.
The lemmas below work over any field. The seed set B may be the whole
finite field. Repeated roots need no special handling.
-/

namespace Avoid

open Polynomial

variable {K : Type*} [Field K]

/-- There is one evaluation point avoiding all nonzero test polynomials. -/
theorem simultaneous (B : Finset K) (T : Finset K[X]) {d : ℕ}
    (degreeBound : ∀ p ∈ T, p.natDegree ≤ d)
    (size : d * T.card < B.card) :
    ∃ b ∈ B, ∀ p ∈ T, p ≠ 0 → eval b p ≠ 0 := by
  classical
  let R := fun p : K[X] => p.roots.toFinset
  have count : (T.biUnion R).card < B.card := by
    calc
      (T.biUnion R).card ≤ ∑ p ∈ T, (R p).card := Finset.card_biUnion_le
      _ ≤ ∑ _ ∈ T, d := by
        apply Finset.sum_le_sum
        intro p hp
        exact (Multiset.toFinset_card_le _).trans ((card_roots' p).trans (degreeBound p hp))
      _ = d * T.card := by simp [Nat.mul_comm]
      _ < B.card := size
  obtain ⟨b, hb, safe⟩ := Finset.exists_mem_notMem_of_card_lt_card count
  refine ⟨b, hb, ?_⟩
  intro p hp nz h
  apply safe
  exact Finset.mem_biUnion.mpr ⟨p, hp,
    Multiset.mem_toFinset.mpr ((mem_roots nz).mpr (IsRoot.def.mpr h))⟩

/-- Evaluation is injective on U and keeps every outside polynomial
in S apart from every element of U. Collisions within S are allowed. -/
theorem separate (B : Finset K) (U S : Finset K[X]) {d : ℕ}
    (closed : ∀ x ∈ U, ∀ y ∈ U, x - y ∈ U)
    (outside : ∀ s ∈ S, s ∉ U)
    (du : ∀ x ∈ U, x.natDegree ≤ d)
    (ds : ∀ s ∈ S, s.natDegree ≤ d)
    (size : d * (S.card + 1) * U.card < B.card) :
    ∃ b ∈ B,
      (∀ x ∈ U, ∀ y ∈ U, eval b x = eval b y → x = y) ∧
      (∀ s ∈ S, ∀ y ∈ U, eval b s ≠ eval b y) := by
  classical
  let R := fun s : K[X] => U.image (fun x => s - x)
  let T := U ∪ S.biUnion R
  have count : T.card ≤ (S.card + 1) * U.card := by
    calc
      T.card ≤ U.card + (S.biUnion R).card := Finset.card_union_le _ _
      _ ≤ U.card + ∑ s ∈ S, (R s).card := Nat.add_le_add_left Finset.card_biUnion_le _
      _ ≤ U.card + ∑ _ ∈ S, U.card :=
        Nat.add_le_add_left (Finset.sum_le_sum (fun _ _ => Finset.card_image_le)) _
      _ = (S.card + 1) * U.card := by simp [Nat.add_mul, Nat.add_comm]
  have deg : ∀ p ∈ T, p.natDegree ≤ d := by
    intro p hp
    rcases Finset.mem_union.mp hp with h|h
    · exact du p h
    obtain ⟨s, hs, hr⟩ := Finset.mem_biUnion.mp h
    obtain ⟨y, hy, rfl⟩ := Finset.mem_image.mp hr
    exact (natDegree_sub_le _ _).trans (max_le (ds s hs) (du y hy))
  have enough : d * T.card < B.card :=
    (Nat.mul_le_mul_left d count).trans_lt (by rw [← Nat.mul_assoc]; exact size)
  obtain ⟨b, hb, safe⟩ := simultaneous B T deg enough
  refine ⟨b, hb, ?_, ?_⟩
  · intro x hx y hy eq
    by_contra h
    apply safe (x - y) (Finset.mem_union_left _ (closed x hx y hy)) (sub_ne_zero.mpr h)
    rw [eval_sub, eq, sub_self]
  · intro s hs y hy eq
    have h : s ≠ y := fun e => outside s hs (e.symm ▸ hy)
    have mem : s - y ∈ T := Finset.mem_union_right _
      (Finset.mem_biUnion.mpr ⟨s, hs, Finset.mem_image.mpr ⟨y, hy, rfl⟩⟩)
    apply safe (s - y) mem (sub_ne_zero.mpr h)
    rw [eval_sub, eq, sub_self]

#print axioms simultaneous
#print axioms separate

end Avoid
