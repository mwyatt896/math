import YMSeedWilson
open Finset YMLiftCost
noncomputable section
namespace YMSeed.Wilson
variable (n : ℕ) [NeZero n] (hn : 1 < n)

omit [NeZero n] in
include hn in
theorem move (x : Site n) (i : Axis) : x ≠ x + Pi.single i 1 := by
  letI : Fact (1 < n) := ⟨hn⟩
  intro h
  have hm := congrFun h i
  simp at hm

omit [NeZero n] in
include hn in
theorem different (x : Site n) (i j : Axis) (hij : i ≠ j) :
    x + Pi.single i 1 ≠ x + Pi.single j 1 := by
  letI : Fact (1 < n) := ⟨hn⟩
  intro h
  have hm := congrFun h i
  simp [Pi.single_eq_of_ne hij] at hm

def square (hn : 1 < n) (p : Face n) : Square (Edge n) where
  a := a n p
  b := b n p
  c := c n p
  d := d n p
  diff := by
    obtain ⟨x,⟨⟨i,j⟩,h⟩⟩ := p
    change i < j at h
    simp [a,b,c,d,ne_of_lt h,ne_of_gt h,move n hn, (move n hn x i).symm]

omit [NeZero n] in
theorem originUnique (p q : Face n) (ha : a n p ∈ edges (square n hn q))
    (hd : d n p ∈ edges (square n hn q)) : p = q := by
  obtain ⟨x,⟨⟨i,j⟩,h⟩⟩ := p
  obtain ⟨y,⟨⟨k,l⟩,h'⟩⟩ := q
  change i < j at h
  change k < l at h'
  simp only [edges,square,a,b,c,d,mem_insert,mem_singleton,Prod.mk.injEq] at ha hd
  have hd1 : i = k ∨ i = l := by tauto
  have hd2 : j = k ∨ j = l := by tauto
  have ik : i = k := hd1.resolve_right (by
    intro hi
    rw [hi] at h
    exact (not_le_of_gt h) (hd2.elim (fun e => e ▸ h'.le) Eq.le))
  have jl : j = l := hd2.resolve_left (by
    intro hj
    exact (ne_of_lt h) (ik.trans hj.symm))
  subst k
  subst l
  simp only [ne_of_lt h,ne_of_gt h,and_false,and_true,or_false,false_or] at ha hd
  have he : x = y := by
    by_contra hx
    exact different n hn y j i (ne_of_gt h) ((ha.resolve_left hx).symm.trans (hd.resolve_right hx))
  subst y
  rfl

omit [NeZero n] in
theorem squareInj : Function.Injective fun p => edges (square n hn p) := by
  intro p q he
  change edges (square n hn p) = edges (square n hn q) at he
  apply originUnique n hn
  · rw [← he]
    simp [edges,square]
  · rw [← he]
    simp [edges,square]

#print axioms move
#print axioms different
#print axioms originUnique
#print axioms squareInj
end YMSeed.Wilson
