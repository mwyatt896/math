import Lean
namespace H44Matchings
set_option maxHeartbeats 30000000
set_option maxRecDepth 5000
-- Increasing triples of edges in lexicographic order. Edges are two-bit masks.
def vertices : List Nat := [1,2,4,8,16,32]
def edges := vertices.flatMap fun x => (vertices.filter (x < ·)).map fun y => x+y
def matchings := edges.flatMap fun x =>
  (edges.filter (x < ·)).flatMap fun y =>
    (edges.filter fun z => y < z && (x ||| y ||| z) == 63).map fun z => [x,y,z]
def extend (allM : List (List Nat)) (used : List Nat) : Nat → List (List (List Nat))
  | 0 => [[]]
  | k+1 =>
    match edges.find? (fun e => !(used.contains e)) with
    | none => []
    | some e =>
       (allM.filter fun m => m.contains e && m.all (fun w => !(used.contains w))).flatMap
         fun m => (extend allM (used++m) k).map fun rest => m::rest
def factors := extend matchings [] 5
theorem populations : edges.length=15 ∧ matchings.length=15 ∧ factors.length=6 := by
  decide +kernel
theorem complete : (factors.all fun f => f.length == 5 &&
    edges.all fun e => (f.flatten.count e == 1)) = true := by decide +kernel
theorem twice : (matchings.all fun m =>
    (factors.filter fun f => f.contains m).length == 2) = true := by decide +kernel
theorem overlap : (factors.all fun f => factors.all fun g =>
    (f.filter fun m => g.contains m).length == if f==g then 5 else 1) = true := by
  decide +kernel
-- Given the per-edge sum, every edge has a contributing matching.
theorem hit {R : Type} [Lean.Grind.CommRing R] (a b c d : R)
    (h : a+b+c=d) (nz : d≠0) : a≠0 ∨ b≠0 ∨ c≠0 := by grind
theorem sparseBudget (r n : Nat) (covered : 15 ≤ 3*r) (cost : n=30+96+24*r) :
    n ≥ 246 ∧ (n=246 ↔ r=5) := by omega
-- Gram of the six incidence columns has diagonal five and off-diagonal one.
theorem independent {R : Type} [Lean.Grind.CommRing R] (a b c d e f : R)
    (ha : 5*a+b+c+d+e+f=0) (hb : a+5*b+c+d+e+f=0)
    (hc : a+b+5*c+d+e+f=0) (hd : a+b+c+5*d+e+f=0)
    (he : a+b+c+d+5*e+f=0) (hf : a+b+c+d+e+5*f=0)
    (unit : ∀ x : R, 40*x=0 → x=0) : a=0 ∧ b=0 ∧ c=0 ∧ d=0 ∧ e=0 ∧ f=0 := by
  refine ⟨unit a ?_,unit b ?_,unit c ?_,unit d ?_,unit e ?_,unit f ?_⟩ <;> grind
end H44Matchings
