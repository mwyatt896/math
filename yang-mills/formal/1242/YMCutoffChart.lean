import YMCutoffLimit
import YMReferenceLattice

/-! The finite collection of plaquettes touching one periodic square lifts to
a common chart in the integer lattice. The global torus does not need to embed. -/
namespace YMCutoff
open YMLiftCost Finset
variable {l : ℕ+}

def support (p : Face l) : Finset (Link l) := {a p,b p,c p,d p}

theorem selfMem (p : Face l) : a p ∈ support p := by simp [support]

theorem translated (p : Face l) (j : Link l) (hj : j ∈ support p) (i : Fin 4) :
    j.1 i = p.1 i ∨ j.1 i = p.1 i + 1 := by
  simp only [support, mem_insert, mem_singleton] at hj
  rcases hj with rfl|rfl|rfl|rfl
  · exact Or.inl rfl
  · simp only [b, Pi.add_apply, Pi.single_apply]
    split <;> simp
  · simp only [c, Pi.add_apply, Pi.single_apply]
    split <;> simp
  · exact Or.inl rfl

def xyz (o x : Site l) (i : Fin 4) := (x i - o i + 1).val
def location (o x : Site l) : YMFlip.Site :=
  (xyz o x 0, xyz o x 1, xyz o x 2, xyz o x 3)

theorem distinctLocation (o : Site l) : Function.Injective (location o) := by
  intro x y h
  simp only [location, Prod.mk.injEq, Int.ofNat_inj] at h
  funext i
  have hi : xyz o x i = xyz o y i := by fin_cases i <;> simp_all
  have hv : x i - o i = y i - o i := add_right_cancel (ZMod.val_injective _ hi)
  exact sub_left_inj.mp hv

def chart (o : Site l) : Link l ↪ YMFlip.Link where
  toFun j := (location o j.1,j.2)
  inj' := by
    intro j k h
    change (location o j.1,j.2) = (location o k.1,k.2) at h
    exact Prod.ext (distinctLocation o (Prod.mk.inj h).1) (Prod.mk.inj h).2

variable (hl : 4 ≤ l.val)
include hl

theorem low (p q : Face l) (h : ∃ j, j ∈ support p ∧ j ∈ support q) (i : Fin 4) :
    xyz p.1 q.1 i ≤ 2 := by
  letI : Fact (1 < l.val) := ⟨by omega⟩
  obtain ⟨j,hp,hq⟩ := h
  have h0 : q.1 i - p.1 i + 1 = 0 ∨ q.1 i - p.1 i + 1 = 1 ∨
      q.1 i - p.1 i + 1 = 2 := by
    rcases translated p j hp i with e|e <;> rcases translated q j hq i with f|f
    · right; left; rw [← e,← f]; ring
    · left; rw [← e,f]; ring
    · right; right; rw [← f,e]; ring
    · right; left; rw [add_right_cancel (f.symm.trans e)]; ring
  unfold xyz
  rcases h0 with e|e|e
  · simp [e]
  · rw [e, ZMod.val_one]; decide
  · rw [e, ZMod.val_ofNat_of_lt (by omega : 2 < l.val)]

theorem liftStep (o x : Site l) (h : ∀ i, xyz o x i ≤ 2) (i : Fin 4) :
    location o (x + Pi.single i 1) = YMFlip.shift (location o x) i 1 := by
  letI : Fact (1 < l.val) := ⟨by omega⟩
  have same (j : Fin 4) (hne : j ≠ i) : xyz o (x + Pi.single i 1) j = xyz o x j := by
    simp [xyz,hne]
  have plus : xyz o (x + Pi.single i 1) i = xyz o x i + 1 := by
    simp only [xyz, Pi.add_apply, Pi.single_eq_same]
    rw [show x i + 1 - o i + 1 = (x i - o i + 1) + 1 by ring]
    have ho := h i
    unfold xyz at ho
    rw [ZMod.val_add_of_lt, ZMod.val_one]
    rw [ZMod.val_one]
    omega
  fin_cases i <;> simp only [Fin.zero_eta, Fin.reduceFinMk] at plus same ⊢
  all_goals simp [location, YMFlip.shift, plus, same]

theorem neMove (x : Site l) (i : Fin 4) : x ≠ x + Pi.single i 1 := by
  letI : Fact (1 < l.val) := ⟨by omega⟩
  intro h
  have hi := congrFun h i
  rw [Pi.add_apply, Pi.single_eq_same] at hi
  have : (0 : ZMod l.val) = 1 := add_left_cancel (by rw [add_zero]; exact hi)
  have hx := congrArg ZMod.val this
  rw [ZMod.val_zero, ZMod.val_one] at hx
  contradiction

def sq (hl : 4 ≤ l.val) (p : Face l) : Square (Link l) where
  a := a p
  b := b p
  c := c p
  d := d p
  diff := by
    have ne := ne_of_lt p.2.property
    exact ⟨fun e => ne (congrArg Prod.snd e),
      fun e => neMove hl p.1 p.2.val.2 (congrArg Prod.fst e),
      fun e => ne (congrArg Prod.snd e), fun e => ne (congrArg Prod.snd e.symm),
      fun e => neMove hl p.1 p.2.val.1 (congrArg Prod.fst e.symm),
      fun e => ne (congrArg Prod.snd e)⟩

theorem localChart (p q : Face l) (h : ∃ j, j ∈ support p ∧ j ∈ support q) :
    ∀ j, j ∈ edges (sq hl q) ↔ chart p.1 j ∈
      YMReferenceGeometry.square (location p.1 q.1) q.2.val.1 q.2.val.2 := by
  intro j
  change j ∈ support q ↔ _
  simp only [support, mem_insert, mem_singleton]
  have eb : chart p.1 (b q) =
      (YMFlip.shift (location p.1 q.1) q.2.val.1 1,q.2.val.2) :=
    Prod.ext (liftStep hl p.1 q.1 (low hl p q h) _) rfl
  have ec : chart p.1 (c q) =
      (YMFlip.shift (location p.1 q.1) q.2.val.2 1,q.2.val.1) :=
    Prod.ext (liftStep hl p.1 q.1 (low hl p q h) _) rfl
  have ea : chart p.1 (a q) = (location p.1 q.1,q.2.val.1) := rfl
  have ed : chart p.1 (d q) = (location p.1 q.1,q.2.val.2) := rfl
  simp only [YMReferenceGeometry.square,YMFlip.others,if_true,List.mem_cons,
    List.not_mem_nil,or_false,← ea,← eb,← ec,← ed,EmbeddingLike.apply_eq_iff_eq]
  tauto

theorem injective : Function.Injective (fun p : Face l => edges (sq hl p)) := by
  rintro ⟨x,⟨⟨i,j⟩,hij⟩⟩ ⟨y,⟨⟨k,m⟩,hkm⟩⟩ h
  dsimp only at h
  have ha : (x,i) ∈ support (l := l) (y,⟨(k,m),hkm⟩) := by
    change (x,i) ∈ edges (sq hl (y,⟨(k,m),hkm⟩))
    rw [← h]
    exact selfMem (l := l) (x,⟨(i,j),hij⟩)
  have hd : (x,j) ∈ support (l := l) (y,⟨(k,m),hkm⟩) := by
    change (x,j) ∈ edges (sq hl (y,⟨(k,m),hkm⟩))
    rw [← h]
    simp [edges,sq,d]
  simp only [support,a,b,c,d,mem_insert,mem_singleton,Prod.mk.injEq] at ha hd
  change i < j at hij
  change k < m at hkm
  have hik : i = k := by
    rcases ha with t|t|t|t <;> rcases hd with u|u|u|u <;> first | exact t.2 | omega
  have hjm : j = m := by
    rcases ha with t|t|t|t <;> rcases hd with u|u|u|u <;> first | exact u.2 | omega
  subst k m
  have hxy : x = y := by
    by_contra hne
    have h1 : x = y + Pi.single j 1 := by
      rcases ha with t|t|t|t
      · exact (hne t.1).elim
      · exact (hij.ne t.2).elim
      · exact t.1
      · exact (hne t.1).elim
    have h2 : x = y + Pi.single i 1 := by
      rcases hd with t|t|t|t
      · exact (hne t.1).elim
      · exact t.1
      · exact (hij.ne t.2.symm).elim
      · exact (hne t.1).elim
    have hz := congrFun (h1.symm.trans h2) i
    simp [hij.ne] at hz
    apply neMove hl y i
    simp [hz]
  subst y
  rfl

#print axioms injective
#print axioms selfMem
#print axioms translated
#print axioms distinctLocation
#print axioms low
#print axioms liftStep
#print axioms neMove
#print axioms localChart
end YMCutoff
