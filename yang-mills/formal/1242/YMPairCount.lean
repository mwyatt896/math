import YMFlip

namespace YMPairCount
open YMFlip
abbrev Patch := Site × Axis × Axis

/-- Two adjacent squares based at p, long direction a, width direction b. -/
def edges (P : Patch) : List Link :=
  let (p,a,b) := P
  [(p,a), (shift p a 1,a), (shift p b 1,a), (shift (shift p a 1) b 1,a),
   (p,b), (shift p a 1,b), (shift p a 2,b)]

/-- Reverse each of the four long and three transverse slots at the origin. -/
def around (j : Axis) : List Patch :=
  let o := central.1
  [(o,0,j), (shift o 0 (-1),0,j), (shift o j (-1),0,j),
   (shift (shift o 0 (-1)) j (-1),0,j),
   (o,j,0), (shift o j (-1),j,0), (shift o j (-2),j,0)]

def patches := ([1,2,3] : List Axis).flatMap around
def multiplicity (e : Link) := (patches.filter (fun p => (edges p).contains e)).length

set_option maxHeartbeats 12000000
theorem patch_count : patches.length = 21 ∧ patches.Nodup ∧
    ∀ p ∈ patches, (edges p).contains central = true ∧ (edges p).length = 7 ∧ (edges p).Nodup := by
  decide +kernel

theorem pair_count : ∀ e ∈ neighbors, multiplicity e = 4 := by
  decide +kernel

theorem total_count : (neighbors.map multiplicity).sum = 72 := by
  decide +kernel

#print axioms patch_count
#print axioms pair_count
#print axioms total_count
end YMPairCount
