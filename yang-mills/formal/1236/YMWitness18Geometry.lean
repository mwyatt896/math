import YMFlip
/-! A finite patch of the actual integer lattice in four dimensions. -/
namespace YMWitness18
open YMFlip
def src (e : Link) : Site := e.1
def dst (e : Link) : Site := shift e.1 e.2 1

/-- Transverse links at the initial endpoint extend backward in axis zero.
All others extend forward. The parallel links cycle their transverse axis. -/
def backward (e : Link) : Bool := e.2 != 0 && e.1.1 == 0
def extra (e : Link) : Axis :=
  if e.2 != 0 then 0
  else if e.1.2.1 != 0 then 2
  else if e.1.2.2.1 != 0 then 3
  else 1
def a (e : Link) : Link :=
  if backward e then (shift e.1 0 (-1),0) else e
def d (e : Link) : Link :=
  if backward e then (shift e.1 0 (-1),e.2) else (e.1,extra e)
def b (e : Link) : Link := (dst (a e), (d e).2)
def c (e : Link) : Link := (dst (d e), (a e).2)
def other (e : Link) : Link := if backward e then a e else b e
def outer (e : Link) : List Link := [other e, c e, d e]

set_option maxHeartbeats 5000000

theorem squares :
    ∀ e ∈ neighbors,
    dst (a e) = src (b e) ∧ dst (b e) = dst (c e) ∧
    src (c e) = dst (d e) ∧ src (d e) = src (a e) ∧
    (a e).2 ≠ (d e).2 ∧
    ((a e = e ∧ b e = other e) ∨ (b e = e ∧ a e = other e)) := by
  decide +kernel

def outside (j : Link) : Bool := j != central && !neighbors.contains j

theorem exterior :
    ∀ e ∈ neighbors, 
      ((other e != c e) && (other e != d e) && (c e != d e) &&
       outside (other e) && outside (c e) && outside (d e)) = true := by
  decide +kernel

def supports := neighbors.flatMap outer
def multiplicity (j : Link) := supports.count j

def units (j : Link) : Nat := if multiplicity j = 1 then 6 else 1

theorem allocation :
    ∀ e ∈ neighbors,
    units (other e) + units (c e) + units (d e) ≥ 13 := by
  decide +kernel

theorem columns : ∀ j ∈ supports, multiplicity j * units j ≤ 6 := by
  decide +kernel

#print axioms columns
#print axioms squares
#print axioms exterior
#print axioms allocation
end YMWitness18
