import Std
namespace WilsonTelescope

variable {α : Type} (R : Nat → α → Rat)

/-- Each entry supplies the reading for one transition, starting at i. -/
def drops (i : Nat) : List α → Rat
  | [] => 0
  | z :: zs => R i z - R (i+1) z + drops (i+1) zs

theorem fixed (i n : Nat) (z : α) :
    drops R i (List.replicate n z) = R i z - R (i+n) z := by
  induction n generalizing i with
  | zero => simp [drops] <;> grind
  | succ n ih =>
    rw [List.replicate_succ, drops, ih]
    grind

def correction (i : Nat) (old : α) : List α → Rat
  | [] => 0
  | z :: zs => R i z - R i old + correction (i+1) z zs

theorem changing (i : Nat) (z : α) (zs : List α) :
    drops R i (z :: zs) =
      R i z - R (i+1+zs.length) (zs.getLastD z) + correction R (i+1) z zs := by
  induction zs generalizing i z with
  | nil => simp [drops, correction]
  | cons a as ih =>
    rw [drops, ih, correction]
    have last : (a :: as).getLastD z = as.getLastD a := by cases as <;> rfl
    rw [last, List.length_cons]
    grind

theorem centeredEnd (i : Nat) (z : α) (zs : List α)
    (terminal : ∀ x, R (i+1+zs.length) x = 0) :
    drops R i (z :: zs) = R i z + correction R (i+1) z zs := by
  rw [changing, terminal]
  grind

#print axioms centeredEnd
#print axioms fixed
#print axioms changing
end WilsonTelescope
