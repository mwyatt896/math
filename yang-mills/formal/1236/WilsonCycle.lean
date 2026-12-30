import Std

namespace WilsonCycle

/-- Site changes of coordinates acting on spins. -/
structure Frame (S : Type) where
  act : S → S
  undo : S → S
  left : ∀ x, undo (act x) = x
  right : ∀ x, act (undo x) = x

variable {V S : Type}

def walk (R : V → V → S → S) (i : V) : List V → S → S
  | [] => id
  | j :: rest => R i j ∘ walk R j rest

def gauge (g : V → Frame S) (R : V → V → S → S) (i j : V) (x : S) :=
  (g i).act (R i j ((g j).undo x))

theorem telescope (g : V → Frame S) (R : V → V → S → S)
    (i : V) (path : List V) (x : S) :
    walk (gauge g R) i path x =
      (g i).act (walk R i path ((g (path.getLastD i)).undo x)) := by
  induction path generalizing i with
  | nil => exact ((g i).right x).symm
  | cons j rest ih =>
    rw [walk, Function.comp_apply, ih, gauge, Frame.left, walk]
    cases rest <;> rfl

theorem cycle_obstruction (R : V → V → S → S) (i : V) (path : List V)
    (closed : path.getLastD i = i) (x : S) (moves : walk R i path x ≠ x) :
    ¬ ∃ g : V → Frame S, walk (gauge g R) i path = id := by
  rintro ⟨g, trivialized⟩
  have h := telescope g R i path ((g i).act x)
  rw [trivialized, closed, Frame.left] at h
  apply moves
  have e := congrArg (g i).undo h.symm
  rw [Frame.left, id_eq, Frame.left] at e
  exact e

#print axioms telescope
#print axioms cycle_obstruction
end WilsonCycle

namespace WilsonCycle
def twisted (i j : Nat) (x : Rat × Rat × Rat × Rat) :=
  if (i == 0 && j == 1) || (i == 1 && j == 0)
  then (-x.1, -x.2.1, -x.2.2.1, -x.2.2.2) else x
theorem centralSquare :
    ¬ ∃ g : Nat → Frame (Rat × Rat × Rat × Rat),
      walk (gauge g twisted) 0 [1,2,3,0] = id := by
  apply cycle_obstruction twisted 0 [1,2,3,0] rfl (1,0,0,0)
  intro h
  have bad : (-1 : Rat) = 1 := congrArg Prod.fst h
  grind
#print axioms centralSquare
end WilsonCycle
