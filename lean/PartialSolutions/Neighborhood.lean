import Mathlib.Data.Set.Insert

/-! The four-clause-type construction, expressed as a satisfaction relation.
Vertices of X are possible choices. R means incompatible and D is incidence
with a demand in I. A feasible set is independent and meets every demand.
Use X = literal occurrences identified by signed variable, and R the
opposite-sign pairs, to encode an arbitrary CNF. -/
namespace Neighborhood
open Sum
variable {X I : Type} (R : X → X → Prop) (D : I → X → Prop)

def feasible (P : X → Prop) : Prop :=
  (∀ a b, R a b → P a → P b → False) ∧ ∀ i, ∃ a, D i a ∧ P a

abbrev V (X I : Type) := X ⊕ I

def edge : V X I → V X I → Prop
  | inl a, inl b => R a b
  | inr i, inl a => D i a
  | inl a, inr i => D i a
  | inr i, inr j => i ≠ j

/-- An undirected edge is stored once, as its two-element set. -/
def complete (z : Prop) (S : V X I → Prop) : Prop :=
  (z ∨ ∃ v, S v) ∧
  (∀ v, S v → z ∨ ∃ w, edge R D v w ∧ S w) ∧
  (∀ a b, edge R D a b → S a → S b → False) ∧
  ∀ i, z → (∃ a, D i a ∧ S (inl a)) ∨ ∃ j, i ≠ j ∧ S (inr j)

theorem project {z : Prop} {S : V X I → Prop} (ok : complete R D z S) :
    z ∧ (∀ i, ¬S (inr i)) ∧ feasible R D (fun a => S (inl a)) := by
  obtain ⟨start, guard, conflict, need⟩ := ok
  have hz : z := by
    rcases start with h | ⟨v,h⟩
    · exact h
    rcases guard v h with h' | ⟨w,e,hw⟩
    · exact h'
    exact (conflict v w e h hw).elim
  have none : ∀ i, ¬S (inr i) := by
    intro i hi
    rcases need i hz with ⟨a,da,ha⟩ | ⟨j,ne,hj⟩
    · exact conflict (inr i) (inl a) da hi ha
    · exact conflict (inr i) (inr j) ne hi hj
  refine ⟨hz,none,?_,?_⟩
  · exact fun a b h => conflict (inl a) (inl b) h
  intro i
  rcases need i hz with h | ⟨j,_,hj⟩
  · exact h
  exact (none j hj).elim

def lift (P : X → Prop) : V X I → Prop
  | inl a => P a
  | inr _ => False

theorem extend {P : X → Prop} (ok : feasible R D P) :
    complete R D True (lift P) := by
  refine ⟨.inl trivial,fun _ _ => .inl trivial,?_,fun i _ => .inl (ok.2 i)⟩
  intro v w e sv sw
  cases v with
  | inr _ => exact sv
  | inl a =>
    cases w with
    | inr _ => exact sw
    | inl b => exact ok.1 a b e sv sw

theorem equiv : (∃ z S, complete R D z S) ↔ ∃ P, feasible R D P := by
  constructor
  · rintro ⟨z,S,h⟩
    exact ⟨_,(project R D h).2.2⟩
  · rintro ⟨P,h⟩
    exact ⟨_,_,extend R D h⟩

/-- A predicate for the exact pattern of failed clauses, by type.
eFailed is indexed by unordered pairs to avoid double deletion. -/
def failures (z : Prop) (S : V X I → Prop) (aFailed : Prop)
    (iFailed : V X I → Prop) (eFailed : Set (V X I) → Prop) (gFailed : I → Prop) : Prop :=
  (¬ (z ∨ ∃ v, S v) ↔ aFailed) ∧
  (∀ v, ¬ (S v → z ∨ ∃ w, edge R D v w ∧ S w) ↔ iFailed v) ∧
  (∀ v w, edge R D v w → (S v ∧ S w ↔ eFailed {v,w})) ∧
  ∀ i, ¬ (z → (∃ a, D i a ∧ S (inl a)) ∨ ∃ j, i ≠ j ∧ S (inr j)) ↔ gFailed i

theorem dropStart :
    failures R D False (fun _ => False) True (fun _ => False)
      (fun _ => False) (fun _ => False) := by
  simp [failures]

theorem dropNeed (i : I) :
    failures R D True (fun v => v = inr i) False (fun _ => False)
      (fun _ => False) (fun j => j = i) := by
  simp [failures,edge]
  rintro v w h rfl rfl
  exact h rfl

theorem noLoop (irr : ∀ a, ¬R a a) (v : V X I) : ¬edge R D v v := by
  cases v with
  | inl a => exact irr a
  | inr _ => exact fun h => h rfl

theorem dropGuard (irr : ∀ a, ¬R a a) (u : V X I) :
    failures R D False (fun v => v = u) False (fun v => v = u)
      (fun _ => False) (fun _ => False) := by
  simp only [failures]
  refine ⟨by simp,?_,?_, by simp⟩
  · intro v
    by_cases h : v = u
    · subst v
      simp [noLoop R D irr]
    simp [h]
  · intro v w e
    constructor
    · rintro ⟨rfl,rfl⟩
      exact noLoop R D irr _ e
    · exact False.elim

theorem dropEdge (irr : ∀ a, ¬R a a) (sym : ∀ a b, R a b → R b a)
    (a b : V X I) (ab : edge R D a b) :
    failures R D False (fun v => v = a ∨ v = b) False (fun _ => False)
      (fun p => p = {a,b}) (fun _ => False) := by
  have ba : edge R D b a := by
    cases a <;> cases b
    · exact sym _ _ ab
    · exact ab
    · exact ab
    · exact Ne.symm ab
  refine ⟨by simp,?_,?_, by simp⟩
  · intro v
    have good : v = a ∨ v = b → False ∨ ∃ w, edge R D v w ∧ (w = a ∨ w = b) := by
      rintro (rfl|rfl)
      · exact .inr ⟨_,ab,.inr rfl⟩
      · exact .inr ⟨_,ba,.inl rfl⟩
    exact iff_of_false (fun h => h good) id
  · intro v w e
    constructor
    · rintro ⟨(rfl|rfl),(rfl|rfl)⟩
      · exact (noLoop R D irr _ e).elim
      · rfl
      · ext x
        simp [or_comm]
      · exact (noLoop R D irr _ e).elim
    · intro eq
      have vmem : v ∈ ({a,b} : Set (V X I)) := eq ▸ (by simp : v ∈ ({v,w} : Set (V X I)))
      have wmem : w ∈ ({a,b} : Set (V X I)) := eq ▸ (by simp : w ∈ ({v,w} : Set (V X I)))
      exact ⟨vmem,wmem⟩

#print axioms project
#print axioms extend
#print axioms equiv
#print axioms dropStart
#print axioms dropGuard
#print axioms dropEdge
#print axioms dropNeed
end Neighborhood
