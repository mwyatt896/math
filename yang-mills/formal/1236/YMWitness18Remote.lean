import YMWitness18Private
open YMFlip YMLiftCost
namespace YMWitness18
set_option maxHeartbeats 12000000
set_option maxRecDepth 12000

def remoteCheck (i k : Link) : Bool :=
  !(common i k).isEmpty ||
    (boundary i).any (fun x => (YMFlip.faces x).all fun f => !hits k f)

theorem remoteGeometry : ∀ i ∈ neighbors, neighbors.all (remoteCheck i) = true := by
  decide +kernel

variable {L P : Type} [DecidableEq L] (e : E ↪ L) (A B C D : P → L)

theorem boundaryPatch (i : I) {u : Link} (hpi : u ∈ boundary i.val) :
    u ∈ patchSet := by
  simp only [boundary,List.mem_cons,List.not_mem_nil,or_false] at hpi
  rcases hpi with h | h | h | h
  · exact h.symm ▸ (patch i).1
  · exact h.symm ▸ (patch i).2.1
  · exact h.symm ▸ (patch i).2.2.1
  · exact h.symm ▸ (patch i).2.2.2

theorem remote (reg : Regular e A B C D) (i k : I)
    (h : Disjoint (edges (embedded e i)) (edges (embedded e k))) :
    ∃ j, j ∈ edges (embedded e i) ∧ ∀ p : P, j ∈ YMColumn.faces A B C D p →
      Disjoint (YMColumn.faces A B C D p) (edges (embedded e k)) := by
  have hi := List.mem_toFinset.mp i.property
  have hk := List.mem_toFinset.mp k.property
  have hz : common i.val k.val = [] := by
    by_contra hm
    obtain ⟨y,hy⟩ := List.exists_mem_of_ne_nil _ hm
    obtain ⟨hyi,hyk⟩ := List.mem_filter.mp hy
    let z : E := ⟨y,boundaryPatch i hyi⟩
    exact Finset.disjoint_left.mp h ((edgeBoundary e z i).mpr hyi)
      ((edgeBoundary e z k).mpr (List.contains_iff_mem.mp hyk))
  have hd := List.all_eq_true.mp (remoteGeometry _ hi) k.val hk
  simp only [remoteCheck,hz,List.isEmpty_nil,Bool.not_true,Bool.false_or,
    List.any_eq_true,List.all_eq_true,Bool.not_eq_true'] at hd
  obtain ⟨x,hx,hh⟩ := hd
  let z : E := ⟨x,boundaryPatch i hx⟩
  refine ⟨e z,(edgeBoundary e z i).mpr hx,?_⟩
  intro p hp
  obtain ⟨f,hf,hc⟩ := reg.localFaces z p hp
  apply Finset.disjoint_left.mpr
  intro u hup huk
  obtain ⟨y,rfl,hy⟩ := edgeSource e u k huk
  have hmem := (hc y).mp hup
  have hne : y.val ≠ z.val := by
    intro hyz
    exact Finset.disjoint_left.mp h ((edgeBoundary e z i).mpr hx)
      ((edgeBoundary e z k).mpr (hyz ▸ hy))
  have hhit : hits k.val f = true :=
    List.any_eq_true.mpr ⟨y.val,(List.mem_cons.mp hmem).resolve_left hne,
      List.contains_iff_mem.mpr hy⟩
  have hbad := hh f hf
  simp [hhit] at hbad

#print axioms remoteGeometry
#print axioms boundaryPatch
#print axioms remote
end YMWitness18
