import YMWitness18Geometry
namespace YMWitness18
open YMFlip

def boundary (i : Link) : List Link := [a i,b i,c i,d i]
def common (i k : Link) := (boundary i).filter (fun j => (boundary k).contains j)
def opposite (i j : Link) : Link :=
  if j = a i then c i else if j = b i then d i else
  if j = c i then a i else b i

/-- The 60 ordered pairs of distinct probes meeting at an edge. -/
def overlaps := neighbors.flatMap fun i =>
  (neighbors.filter (fun k => i != k && !(common i k).isEmpty)).map (fun k => (i,k))

def hits (k : Link) (f : List Link) : Bool := f.any (boundary k).contains

def sameEdges (l m : List Link) : Bool :=
  l.all m.contains && m.all l.contains

def overlapCheck (i k : Link) : Bool :=
  (common i k).length == 1 &&
  (common i k).all (fun j =>
    let p := opposite i j
    j.2 == 0 && p.2 == 0 && p != j && (boundary i).contains p &&
    outside p && multiplicity p == 1 &&
    ((faces p).filter (hits k)).length == 1 &&
    ((faces p).filter (hits k)).all (fun f => sameEdges (p :: f) (boundary i)))

set_option maxHeartbeats 10000000
set_option maxRecDepth 12000

theorem overlapCount : overlaps.length = 60 := by decide +kernel

theorem overlapVerified :
    ∀ pair ∈ overlaps, overlapCheck pair.1 pair.2 = true := by
  decide +kernel

theorem privateOpposite {i k j : Link}
    (hi : i ∈ neighbors) (hk : k ∈ neighbors) (hne : i ≠ k)
    (hij : j ∈ boundary i) (hkj : j ∈ boundary k) :
    let p := opposite i j
    (common i k).length = 1 ∧ j.2 = 0 ∧ p.2 = 0 ∧ p ≠ j ∧
    p ∈ boundary i ∧ p ≠ central ∧ p ∉ neighbors ∧ multiplicity p = 1 ∧
    ((faces p).filter (hits k)).length = 1 ∧
    ∀ f ∈ faces p, (∃ t ∈ f, t ∈ boundary k) →
      ∀ e, e ∈ p :: f ↔ e ∈ boundary i := by
  have hj : j ∈ common i k := List.mem_filter.mpr ⟨hij,List.contains_iff_mem.mpr hkj⟩
  have hn : (common i k).isEmpty = false := by
    cases h : common i k with
    | nil => rw [h] at hj; contradiction
    | cons => rfl
  have hpair : (i,k) ∈ overlaps := by
    apply List.mem_flatMap.mpr
    refine ⟨i,hi,List.mem_map.mpr ⟨k,List.mem_filter.mpr ⟨hk,?_⟩,rfl⟩⟩
    simp [hne,hn]
  have h := overlapVerified (i,k) hpair
  simp only [overlapCheck,Bool.and_eq_true,List.all_eq_true,beq_iff_eq] at h
  have hp := h.2 j hj
  simp [outside] at hp
  obtain ⟨⟨⟨⟨⟨⟨⟨ha,hb⟩,hc⟩,hd⟩,⟨he,hf⟩⟩,hg⟩,hh⟩,hl⟩ := hp
  refine ⟨h.1,ha,hb,hc,hd,he,hf,hg,hh,?_⟩
  intro f hm hf' e
  have hf1 : hits k f = true := by simpa [hits] using hf'
  have he' := hl f hm hf1
  simp only [sameEdges,Bool.and_eq_true,List.all_eq_true,List.contains_iff_mem] at he'
  exact ⟨fun hx => he'.1 e hx,fun hx => he'.2 e hx⟩

#print axioms privateOpposite
#print axioms overlapCount
#print axioms overlapVerified
end YMWitness18
