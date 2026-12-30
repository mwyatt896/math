import Std
namespace WilsonFlat

/-- (a,b) represents diag(a+ib,a-ib). -/
def mul (x y : Int × Int) : Int × Int :=
  (x.1*y.1-x.2*y.2, x.1*y.2+x.2*y.1)

/-- A seam crossing contributes diag(i,-i), with signed crossing number n. -/
def phase (n : Int) : Int × Int :=
  if n%4 = 0 then (1,0) else if n%4 = 1 then (0,1)
  else if n%4 = 2 then (-1,0) else (0,-1)

theorem unit (n : Int) : (phase n).1^2 + (phase n).2^2 = 1 := by
  unfold phase
  repeat' split
  all_goals decide

theorem compose (m n : Int) : mul (phase m) (phase n) = phase (m+n) := by
  unfold phase
  repeat' split
  all_goals first | rfl | omega

theorem commute (m n : Int) : mul (phase m) (phase n) = mul (phase n) (phase m) := by
  rw [compose, compose, Int.add_comm]

def transport : List Int → Int × Int
  | [] => (1,0)
  | n::ns => mul (phase n) (transport ns)

theorem winding (xs : List Int) : transport xs = phase xs.sum := by
  induction xs with
  | nil => rfl
  | cons n ns ih => rw [transport, ih, compose, List.sum_cons]

/-- Zero signed seam crossing is the geometric input for contractible loops. -/
theorem blind (xs : List Int) (h : xs.sum = 0) : transport xs = (1,0) := by
  rw [winding, h]
  rfl

/-- Normalized trace is the first coordinate. A center twist adds two quarter turns. -/
theorem doubled (xs : List Int) (h : xs.sum = 1) :
    (transport (xs ++ xs)).1 = -1 ∧ (phase (3+3)).1 = -1 ∧ (phase 0).1 = 1 := by
  rw [winding, List.sum_append, h]
  decide

#print axioms unit
#print axioms compose
#print axioms commute
#print axioms winding
#print axioms blind
#print axioms doubled
end WilsonFlat
