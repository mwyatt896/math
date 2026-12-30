import YMFlip

/-! A coordinate in every elementary square that cannot interact directly with
a given exterior link. The two parallel sides suffice. -/
namespace YMReferenceGeometry
open YMFlip
set_option maxHeartbeats 12000000
set_option maxRecDepth 12000
set_option synthInstance.maxSize 4096

def adj (e : Link) := (faces e).flatten
def origin : Site := (0,0,0,0)
def square (p : Site) (a b : Axis) : List Link := (p,a) :: others (p,a) b 1
def opposite (p : Site) (a b : Axis) : Link := (shift p b 1,a)

theorem degreeOrigin : ∀ a : Axis, (faces (origin,a)).length = 6 ∧
    (adj (origin,a)).length = 18 ∧ (adj (origin,a)).Nodup ∧
    (origin,a) ∉ adj (origin,a) := by
  intro a
  match a with
  | 0 => decide +kernel
  | 1 => decide +kernel
  | 2 => decide +kernel
  | 3 => decide +kernel

theorem commonOrigin : ∀ a b : Axis, a ≠ b → ∀ j ∈ adj (origin,a),
    j ∈ adj (opposite origin a b) → j ∈ square origin a b := by decide +kernel

def plus (p q : Site) : Site :=
  (p.1 + q.1,p.2.1 + q.2.1,p.2.2.1 + q.2.2.1,p.2.2.2 + q.2.2.2)
def move (p : Site) (e : Link) : Link := (plus p e.1,e.2)

theorem inject (p : Site) : Function.Injective (move p) := by
  rintro ⟨⟨a,b,c,d⟩,e⟩ ⟨⟨a',b',c',d'⟩,e'⟩ h
  simp only [move, plus, Prod.mk.injEq] at h
  simp only [Prod.mk.injEq]
  exact ⟨⟨Int.add_left_cancel h.1.1,Int.add_left_cancel h.1.2.1,Int.add_left_cancel h.1.2.2.1,Int.add_left_cancel h.1.2.2.2⟩,h.2⟩

theorem plusOrigin (p : Site) : plus p origin = p := by
  simp [plus, origin]

theorem plusShift (p q : Site) (a : Axis) (s : Int) :
    plus p (shift q a s) = shift (plus p q) a s := by
  rcases q with ⟨i,j,k,l⟩
  match a with
  | 0 => simp [shift,plus,Int.add_assoc]
  | 1 => simp [shift,plus,Int.add_assoc]
  | 2 => simp [shift,plus,Int.add_assoc]
  | 3 => simp [shift,plus,Int.add_assoc]

theorem moveOthers (p : Site) (e : Link) (b : Axis) (s : Int) :
    (others e b s).map (move p) = others (move p e) b s := by
  obtain ⟨q,a⟩ := e
  by_cases h : s = 1 <;> simp [others, move, plusShift,h]

theorem moveFaces (p : Site) (e : Link) :
    (faces e).map (List.map (move p)) = faces (move p e) := by
  unfold faces
  rw [List.map_flatMap]
  simp only [moveOthers, List.map_cons, List.map_nil]
  rfl

theorem moveAdj (p : Site) (e : Link) : (adj e).map (move p) = adj (move p e) := by
  unfold adj
  rw [List.map_flatten, moveFaces]

theorem degree (e : Link) : (faces e).length = 6 ∧ (adj e).length = 18 ∧
    (adj e).Nodup ∧ e ∉ adj e := by
  obtain ⟨p,a⟩ := e
  have h : (p,a) = move p (origin,a) := by simp [move, plusOrigin]
  rw [h, ← moveFaces, ← moveAdj, List.length_map, List.length_map]
  obtain ⟨hf,ha,hn,hm⟩ := degreeOrigin a
  refine ⟨hf,ha,hn.map (move p) (fun _ _ h e => h (inject p e)),?_⟩
  intro ht
  obtain ⟨j,hj,eq⟩ := List.mem_map.mp ht
  exact hm ((inject p eq) ▸ hj)

theorem common (p : Site) (a b : Axis) (hab : a ≠ b) (j : Link)
    (ha : j ∈ adj (p,a)) (hb : j ∈ adj (opposite p a b)) : j ∈ square p a b := by
  have e : (p,a) = move p (origin,a) := by simp [move, plusOrigin]
  have o : opposite p a b = move p (opposite origin a b) := by
    simp [opposite,move,plusShift,plusOrigin]
  have s : square p a b = (square origin a b).map (move p) := by
    rw [square, square, List.map_cons, moveOthers, ← e]
  rw [e,← moveAdj] at ha
  rw [o,← moveAdj] at hb
  obtain ⟨k,hk,rfl⟩ := List.mem_map.mp ha
  obtain ⟨l,hl,eq⟩ := List.mem_map.mp hb
  have he := inject p eq
  subst l
  rw [s]
  exact List.mem_map.mpr ⟨k,commonOrigin a b hab k hk hl,rfl⟩

theorem separated (p : Site) (a b : Axis) (hab : a ≠ b) (j : Link)
    (hj : j ∉ square p a b) :
    ∃ u ∈ square p a b, ∀ F ∈ faces u, j ∉ F := by
  have out (u) (h : j ∉ adj u) : ∀ F ∈ faces u, j ∉ F :=
    fun F hF hmem => h (List.mem_flatten.mpr ⟨F,hF,hmem⟩)
  by_cases h : j ∈ adj (p,a)
  · exact ⟨opposite p a b,by simp [square,opposite,others],
      out _ (fun hh => hj (common p a b hab j h hh))⟩
  exact ⟨(p,a),by simp [square],out _ h⟩

theorem uniqueOrigin : ∀ a : Axis, ∀ F ∈ faces (origin,a), ∀ G ∈ faces (origin,a),
    ∀ j ∈ F, j ∈ G → F = G := by decide +kernel

theorem uniquePair (e j : Link) (F G : List Link) (hf : F ∈ faces e) (hg : G ∈ faces e)
    (hjf : j ∈ F) (hjg : j ∈ G) : F = G := by
  obtain ⟨p,a⟩ := e
  have he : (p,a) = move p (origin,a) := by simp [move, plusOrigin]
  rw [he,← moveFaces] at hf hg
  obtain ⟨f,hf₀,rfl⟩ := List.mem_map.mp hf
  obtain ⟨g,hg₀,rfl⟩ := List.mem_map.mp hg
  obtain ⟨k,hk,rfl⟩ := List.mem_map.mp hjf
  obtain ⟨l,hl,eq⟩ := List.mem_map.mp hjg
  have hk' := inject p eq
  subst l
  rw [uniqueOrigin a f hf₀ g hg₀ k hk hl]

theorem incidentOrigin : ∀ a b : Axis, a ≠ b → ∀ u ∈ square origin a b,
    ∃ F ∈ faces u, (∀ j ∈ square origin a b, j = u ∨ j ∈ F) ∧
      (∀ j ∈ F, j ∈ square origin a b) := by decide +kernel

theorem incident (p : Site) (a b : Axis) (hab : a ≠ b) (u : Link)
    (hu : u ∈ square p a b) :
    ∃ F ∈ faces u, (∀ j ∈ square p a b, j = u ∨ j ∈ F) ∧
      (∀ j ∈ F, j ∈ square p a b) := by
  have e : (p,a) = move p (origin,a) := by simp [move, plusOrigin]
  have s : square p a b = (square origin a b).map (move p) := by
    rw [square, square, List.map_cons, moveOthers, ← e]
  rw [s] at hu ⊢
  obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hu
  obtain ⟨f,hf,hj,hk⟩ := incidentOrigin a b hab v hv
  rw [← moveFaces]
  refine ⟨f.map (move p),List.mem_map.mpr ⟨f,hf,rfl⟩,?_,?_⟩
  · intro j h
    obtain ⟨k,hk,rfl⟩ := List.mem_map.mp h
    rcases hj k hk with rfl | ht
    · exact Or.inl rfl
    exact Or.inr (List.mem_map.mpr ⟨k,ht,rfl⟩)
  · intro j h
    obtain ⟨k,hk',rfl⟩ := List.mem_map.mp h
    exact List.mem_map.mpr ⟨k,hk k hk',rfl⟩

theorem squareSeparation (p : Site) (a b : Axis) (hab : a ≠ b) (j : Link)
    (hj : j ∉ square p a b) :
    ∃ u ∈ square p a b, ∀ t : Site, ∀ c d : Axis, c ≠ d → u ∈ square t c d →
      j ∉ square t c d := by
  obtain ⟨u,hu,sep⟩ := separated p a b hab j hj
  refine ⟨u,hu,fun t c d hcd h ht => ?_⟩
  obtain ⟨F,hF,hj',_⟩ := incident t c d hcd u h
  rcases hj' j ht with rfl | hmem
  · exact hj hu
  exact sep F hF hmem

/-- Sharing two distinct edges forces equality of the two unoriented edge sets. -/
theorem squarePair (p q : Site) (a b c d : Axis) (hab : a ≠ b) (hcd : c ≠ d)
    (i j : Link) (hne : i ≠ j)
    (hi : i ∈ square p a b) (hi' : i ∈ square q c d)
    (hj : j ∈ square p a b) (hj' : j ∈ square q c d) :
    ∀ l, l ∈ square p a b ↔ l ∈ square q c d := by
  obtain ⟨F,hF,hx,hy⟩ := incident p a b hab i hi
  obtain ⟨G,hG,hx',hy'⟩ := incident q c d hcd i hi'
  have e := uniquePair i j F G hF hG ((hx _ hj).resolve_left hne.symm)
    ((hx' _ hj').resolve_left hne.symm)
  subst G
  intro l
  constructor
  · intro hl
    rcases hx l hl with rfl | hf
    · exact hi'
    exact hy' l hf
  · intro hl
    rcases hx' l hl with rfl | hf
    · exact hi
    exact hy l hf

#print axioms squarePair
#print axioms uniqueOrigin
#print axioms uniquePair
#print axioms incidentOrigin
#print axioms incident
#print axioms squareSeparation
#print axioms degreeOrigin
#print axioms commonOrigin
#print axioms inject
#print axioms plusOrigin
#print axioms plusShift
#print axioms moveOthers
#print axioms moveFaces
#print axioms moveAdj
#print axioms degree
#print axioms common
#print axioms separated
end YMReferenceGeometry
