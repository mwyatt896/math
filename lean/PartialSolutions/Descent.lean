import Mathlib.Data.Nat.Basic

/-!
# Descending the exponent on infinite subfamilies

Fix one generator g, padded arbitrarily at inactive lengths. A predicate S
on lengths selects the active outputs. In the intended interpretation,
admissible S allow a polynomial-time generator to give the instance and
a witness, clock p d means p is bounded by O(n^d), and hit p x means
that p returns a verified solution on x. A program sees just the instance.
The generator's own exponent may depend on S.

Infinite means unbounded in the natural numbers. Closure under filtering
is an explicit hypothesis. No complexity-class separation, algorithm, or
speedup law is postulated.
-/

namespace Descent

abbrev Lengths := ℕ → Prop

def Unbounded (S : Lengths) : Prop :=
  ∀ N : ℕ, ∃ n, N ≤ n ∧ S n

variable {X P : Type*} (g : ℕ → X) (hit : P → X → Prop)
  (clock : P → ℕ → Prop) (admissible : Lengths → Prop)

def keep (S : Lengths) (p : P) : Lengths :=
  fun n => S n ∧ hit p (g n)

def Solves (S : Lengths) (d : ℕ) : Prop :=
  ∃ p, clock p d ∧ ∀ n, S n → hit p (g n)

def Closed : Prop :=
  ∀ S p d, admissible S → clock p d → admissible (keep g hit S p)

/-- Each step can change both the solver and the set of lengths.
Only infinitely many successes are required at that step. -/
def Improvement (C : ℕ) : Prop :=
  ∀ S d, admissible S → Unbounded S → C < d → Solves g hit clock S d →
    ∃ e p, e < d ∧ clock p e ∧ Unbounded (keep g hit S p)

/-- A saving of one in the exponent suffices for the improvement hypothesis. -/
theorem one_step {C : ℕ}
    (step : ∀ S d, admissible S → Unbounded S → C ≤ d →
      Solves g hit clock S (d + 1) →
      ∃ p, clock p d ∧ Unbounded (keep g hit S p)) :
    Improvement g hit clock admissible C := by
  intro S d a u lt solved
  cases d with
  | zero => exact False.elim (Nat.not_lt_zero C lt)
  | succ d =>
    obtain ⟨p, hp, win⟩ := step S d a u (Nat.le_of_lt_succ lt) solved
    exact ⟨d, p, Nat.lt_succ_self _, hp, win⟩

/-- The successful lengths form an admissible, infinite family that the
new solver handles everywhere. The subset conclusion allows iteration. -/
theorem descend {C : ℕ} (closed : Closed g hit clock admissible)
    (improve : Improvement g hit clock admissible C)
    {S : Lengths} {d : ℕ} (a : admissible S) (u : Unbounded S)
    (solved : Solves g hit clock S d) :
    ∃ T e, (∀ n, T n → S n) ∧ admissible T ∧ Unbounded T ∧
      e ≤ C ∧ Solves g hit clock T e := by
  induction d using Nat.strong_induction_on generalizing S with
  | h d ih =>
    rcases Nat.lt_or_ge C d with lt|le
    · obtain ⟨e, p, he, hp, win⟩ := improve S d a u lt solved
      have filtered := closed S p e a hp
      have allHits : Solves g hit clock (keep g hit S p) e :=
        ⟨p, hp, fun _ ok => ok.2⟩
      obtain ⟨T, k, sub, adm, inf, small, works⟩ :=
        ih e he filtered win allHits
      exact ⟨T, k, fun n ok => (sub n ok).1, adm, inf, small, works⟩
    · exact ⟨S, d, fun _ ok => ok, a, u, le, solved⟩

/-- A single family with only finitely many successes for every solver
at or below C contradicts the proposed general improvement law. -/
theorem obstruction {C : ℕ} (closed : Closed g hit clock admissible)
    {S : Lengths} {d : ℕ} (a : admissible S) (u : Unbounded S)
    (solved : Solves g hit clock S d)
    (hard : ∀ e p, e ≤ C → clock p e → ¬Unbounded (keep g hit S p)) :
    ¬Improvement g hit clock admissible C := by
  intro improve
  obtain ⟨T, e, sub, _, inf, le, p, hp, works⟩ :=
    descend g hit clock admissible closed improve a u solved
  apply hard e p le hp
  intro N
  obtain ⟨n, hn, ok⟩ := inf N
  exact ⟨n, hn, sub n ok, works n ok⟩

#print axioms one_step
#print axioms descend
#print axioms obstruction

end Descent
