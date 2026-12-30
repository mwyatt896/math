import Std
import YMFitData
namespace YMFit
set_option maxHeartbeats 6000000
set_option maxRecDepth 6000

abbrev Cells := List (Nat × Nat)
def G (t : Rat) : Rat :=
  let u := t*t
  t/(4+u/(6+u/(8+u/(10+u/12))))
def M (b : Rat) := 5+20*G (6*b)^2
def w : Rat := 14/10000
def D (x : Nat) : Rat := (x:Rat)/2^25
def numerator (adj : Bool) (x : Nat × Nat) := if adj then x.1 else x.2
def axis (s b : Rat) (i : Nat) : Rat := 1-s*M b + s*((i:Rat)/60)^2
def intercept (b : Rat) (n slope : Nat) (adj : Bool) (i : Nat) (x : Nat × Nat) :=
  let k := 3/((n:Rat)*b)
  let s := (slope:Rat)/100000
  D (numerator adj x) - k + k / axis s b i

def larger (x y : Rat) := if x ≤ y then y else x
def maxQ (b : Rat) (n slope : Nat) (adj : Bool) (xs : Cells) : Rat :=
  (xs.mapIdx (intercept b n slope adj)).foldl larger 0

def maxD (adj : Bool) (xs : Cells) := (xs.map (fun x => D (numerator adj x))).foldl larger 0

theorem advance (xs : List Rat) (r : Rat) : r ≤ xs.foldl larger r := by
  induction xs generalizing r with
  | nil => exact Rat.le_refl
  | cons x xs ih =>
    apply Rat.le_trans _ (ih (larger r x))
    unfold larger
    split <;> grind

theorem fromCell (xs : List Rat) (r v : Rat) (h : v ∈ xs) : v ≤ xs.foldl larger r := by
  induction xs generalizing r with
  | nil => contradiction
  | cons x xs ih =>
    rcases List.mem_cons.mp h with rfl|ht
    · apply Rat.le_trans _ (advance xs _)
      unfold larger
      split <;> grind
    · exact ih _ ht

theorem envelope (b : Rat) (n slope : Nat) (adj : Bool) (xs : Cells)
    (i : Nat) (hi : i < xs.length) :
    intercept b n slope adj i xs[i] ≤ maxQ b n slope adj xs := by
  apply fromCell
  have he : i < (xs.mapIdx (intercept b n slope adj)).length := by simpa
  simpa using List.getElem_mem he

theorem pinned (adj : Bool) (xs : Cells) (i : Nat) (hi : i < xs.length) :
    D (numerator adj xs[i]) ≤ maxD adj xs :=
  fromCell _ _ _ (List.mem_map_of_mem (List.getElem_mem hi))

def gain (b : Rat) (n slope : Nat) : Rat :=
  let K := 3/((n:Rat)*b)
  let s := (slope:Rat)/100000
  let a := 1-s*M b
  let top := a+25*s
  95/100*w*(964/1000)*(K/top/(K/a+25*w))^2

def fit (b : Rat) (n slope : Nat) (adj : Bool) (xs : Cells) :=
  maxQ b n slope adj xs - gain b n slope

def admissible (b : Rat) (n slope : Nat) : Prop :=
  let K := 3/((n:Rat)*b)
  let s := (slope:Rat)/100000
  let a := 1-s*M b
  let top := a+25*s
  let eps := gain b n slope
  0 < b ∧ 0 < K ∧ 0 < s ∧ 0 < a ∧ 21/2 < M b ∧ M b < 11 ∧
  w ≤ K*s/(2*top^2) ∧ 0 < eps ∧ eps*top < K/100 ∧
  eps*top^2/K*(100/99) ≤ s/2

def spatial (b : Rat) (i j k : Nat) (xs : Cells) :=
  4*b*(fit b 2 i true xs + fit b 1 j true xs + fit b 1 k false xs)

def pin (b : Rat) (xs : Cells) := b*(8*maxD true xs + 4*maxD false xs)

theorem allCells (b : Rat) (n slope : Nat) (adj : Bool) (xs : Cells)
    (i : Nat) (hi : i < xs.length) :
    D (numerator adj xs[i]) - 3/((n:Rat)*b) + 3/((n:Rat)*b) /
      axis ((slope:Rat)/100000) b i ≤ fit b n slope adj xs + gain b n slope := by
  change intercept b n slope adj i xs[i] ≤ _
  unfold fit
  have := envelope b n slope adj xs i hi
  grind

#print axioms advance
#print axioms fromCell
#print axioms envelope
#print axioms pinned
#print axioms allCells
end YMFit
