import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Range

/-!
A hidden target is a node, including an internal node, of a rooted tree.
A query can be any finite word. It returns the length of the common prefix.
Even reporting just the target depth requires the stated number of queries.
-/
namespace PrefixBound

abbrev Word := List ℕ

def common : Word → Word → ℕ
  | [], _ => 0
  | _ :: _, [] => 0
  | x :: xs, y :: ys => if x = y then common xs ys + 1 else 0

def valid (b : ℕ) : ℕ → Word → Prop
  | _, [] => True
  | 0, _ :: _ => False
  | m+1, i :: w => i < b ∧ valid b m w

/-- Existence of a successful decision tree of height at most n for P. -/
inductive Wins : (Word → Prop) → ℕ → Prop
  | done {P : Word → Prop} {n : ℕ} (out : ℕ)
      (correct : ∀ w, P w → w.length = out) : Wins P n
  | ask {P : Word → Prop} {n : ℕ} (q : Word)
      (branches : ∀ r, Wins (fun w => P w ∧ common q w = r) n) : Wins P (n+1)

/-- P still contains the center and a collection of complete child trees. -/
def Region (P : Word → Prop) (c : Word) (A : Finset ℕ) (b m : ℕ) : Prop :=
  P c ∧ ∀ i ∈ A, ∀ w, valid b m w → P (c ++ (i :: w))

theorem hide (q c : Word) :
    ∃ a : ℕ, ∀ i : ℕ, i ≠ a → ∀ w : Word, common q (c ++ (i :: w)) = common q c := by
  induction c generalizing q with
  | nil =>
    cases q with
    | nil => exact ⟨0, by intros; rfl⟩
    | cons x xs =>
      refine ⟨x, ?_⟩
      intro i hi w
      simp [common,Ne.symm hi]
  | cons x xs ih =>
    cases q with
    | nil => exact ⟨0, by intros; rfl⟩
    | cons y ys =>
      obtain ⟨a,ha⟩ := ih ys
      refine ⟨a, ?_⟩
      intro i hi w
      simp only [List.cons_append,common,ha i hi w]

theorem prune {P : Word → Prop} {c : Word} {A : Finset ℕ} {b m : ℕ}
    (s : Region P c A b m) (q : Word) :
    ∃ B : Finset ℕ, A.card ≤ B.card + 1 ∧
      Region (fun w => P w ∧ common q w = common q c) c B b m := by
  obtain ⟨a,ha⟩ := hide q c
  refine ⟨A.erase a, ?_, ⟨s.1,rfl⟩, ?_⟩
  · by_cases h : a ∈ A
    · rw [Finset.card_erase_of_mem h]
      omega
    · rw [Finset.erase_eq_of_notMem h]
      omega
  · intro i hi w hw
    obtain ⟨hne,hin⟩ := Finset.mem_erase.mp hi
    exact ⟨s.2 i hin w hw,ha i hne w⟩

theorem down {P : Word → Prop} {c : Word} {A : Finset ℕ} {b m i : ℕ}
    (s : Region P c A b (m+1)) (hi : i ∈ A) :
    Region P (c ++ [i]) (Finset.range b) b m := by
  constructor
  · exact s.2 i hi [] (by simp [valid])
  · intro j hj w hw
    rw [List.append_assoc]
    exact s.2 i hi (j :: w) ⟨Finset.mem_range.mp hj,hw⟩

theorem bound {P : Word → Prop} {n : ℕ} (tree : Wins P n) :
    ∀ (c : Word) (A : Finset ℕ) (b m : ℕ), 2 ≤ b → 0 < A.card →
      Region P c A b m → A.card + m*(b-1) ≤ n := by
  induction tree with
  | done out correct =>
    intro c A b m _ hA s
    obtain ⟨i,hi⟩ := Finset.card_pos.mp hA
    have h0 := correct c s.1
    have h1 := correct (c ++ [i]) (s.2 i hi [] (by simp [valid]))
    simp only [List.length_append,List.length_cons,List.length_nil] at h1
    omega
  | @ask P n q branches ih =>
    intro c A b m hb hA s
    by_cases big : 2 ≤ A.card
    · obtain ⟨B,hB,u⟩ := prune s q
      have h := ih (common q c) c B b m hb (by omega) u
      omega
    · cases m with
      | zero => simp only [Nat.zero_mul]; omega
      | succ k =>
        obtain ⟨i,hi⟩ := Finset.card_pos.mp hA
        obtain ⟨B,hB,u⟩ := prune (down s hi) q
        rw [Finset.card_range] at hB
        have h := ih (common q (c ++ [i])) (c ++ [i]) B b k hb (by omega) u
        rw [Nat.succ_mul]
        omega

def target (a b m : ℕ) (w : Word) : Prop :=
  match w with
  | [] => True
  | x :: xs => x < a ∧ valid b m xs

theorem lower {a b m n : ℕ} (ha : 0 < a) (hb : 2 ≤ b)
    (tree : Wins (target a b m) n) : a + m*(b-1) ≤ n := by
  have reg : Region (target a b m) [] (Finset.range a) b m := by
    refine ⟨by simp [target], ?_⟩
    intro i hi w hw
    exact ⟨Finset.mem_range.mp hi,hw⟩
  have h := bound tree [] (Finset.range a) b m hb (by simpa using ha) reg
  simpa using h

#print axioms lower
end PrefixBound
