import Std
namespace YMFlip
abbrev Site := Int × Int × Int × Int
abbrev Axis := Fin 4
abbrev Link := Site × Axis

def shift (p : Site) (i : Axis) (s : Int) : Site :=
  let (a,b,c,d) := p
  match i with
  | 0 => (a+s,b,c,d)
  | 1 => (a,b+s,c,d)
  | 2 => (a,b,c+s,d)
  | 3 => (a,b,c,d+s)

/-- The three remaining positive-oriented link representatives in the
    plaquette on side s of the link (p,i), transverse direction j. -/
def others (e : Link) (j : Axis) (s : Int) : List Link :=
  let (p,i) := e
  let q := if s = 1 then p else shift p j (-1)
  [(shift p j s,i), (q,j), (shift q i 1,j)]

def faces (e : Link) : List (List Link) :=
  ([0,1,2,3] : List Axis).filter (fun j => j != e.2) |>.flatMap
    (fun j => [others e j 1, others e j (-1)])

def central : Link := ((0,0,0,0),0)
def neighbors := (faces central).flatten

/-- Real central signs are unchanged by inversion. The target link is
    excluded, so this is the coefficient multiplying its trial trace. -/
def score (U : Link → Int) (e : Link) : Int :=
  ((faces e).map fun f => (f.map U).prod).sum

def flip (e : Link) : Int := if e = central then -1 else 1

set_option maxHeartbeats 5000000
theorem geometry :
    (faces central).length = 6 ∧ neighbors.length = 18 ∧
    neighbors.Nodup ∧ central ∉ neighbors := by decide +kernel

theorem one_shared :
    ∀ e ∈ neighbors, (faces e).length = 6 ∧
      ((faces e).filter (fun f => f.contains central)).length = 1 := by
  decide +kernel

theorem coefficients :
    ∀ e ∈ neighbors, score (fun _ => 1) e = 6 ∧ score flip e = 4 := by
  decide +kernel

#print axioms geometry
#print axioms one_shared
#print axioms coefficients
end YMFlip
