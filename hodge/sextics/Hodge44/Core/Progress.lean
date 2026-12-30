import Lean
namespace H44Progress
-- K denotes the still invisible nonzero directions, without a sampling assumption.
variable {V D : Type}
def cut (sees : D → V → Prop) (K : V → Prop) (d : D) :=
  fun v => K v ∧ ¬sees d v
def covers (sees : D → V → Prop) (K : V → Prop) (ds : List D) :=
  ∀ v, K v → ∃ d ∈ ds, sees d v
theorem cutProof (s : D → V → Prop) (K : V → Prop) (d : D)
    (ds : List D) :
    covers s K (d::ds) ↔ covers s (cut s K d) ds := by
  constructor
  · intro h v hv
    obtain ⟨i,hi,hj⟩ := h v hv.1
    rcases List.mem_cons.mp hi with he|ht
    · subst i; exact False.elim (hv.2 hj)
    · exact ⟨i,ht,hj⟩
  · intro h v hv
    by_cases hd : s d v
    · exact ⟨d,by simp,hd⟩
    · obtain ⟨i,hi,hj⟩ := h v ⟨hv,hd⟩
      exact ⟨i,List.mem_cons_of_mem _ hi,hj⟩

-- Existence and strict progress are explicit premises.
theorem finiteCover (s : D → V → Prop) (legal : (V → Prop) → Prop)
    (height : (V → Prop) → Nat)
    (realize : ∀ K, legal K → (∃ v, K v) → ∃ d v, K v ∧ s d v)
    (drop : ∀ K d, legal K → (∃ v, K v ∧ s d v) →
        legal (cut s K d) ∧ height (cut s K d) < height K)
    (K : V → Prop) (h : legal K) :
    ∃ ds, covers s K ds ∧ ds.length ≤ height K := by
  suffices aux : ∀ n : Nat, ∀ L, legal L → height L ≤ n →
       ∃ ds, covers s L ds ∧ ds.length ≤ height L from aux (height K) K h (Nat.le_refl _)
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro L hl hn
    by_cases nz : ∃ v, L v
    · obtain ⟨d,v,hv,hd⟩ := realize L hl nz
      obtain ⟨ho,lt⟩ := drop L d hl ⟨v,hv,hd⟩
      obtain ⟨xs,hx,le⟩ := ih (height (cut s L d)) (by omega) _ ho (Nat.le_refl _)
      exact ⟨d::xs,(cutProof s L d xs).mpr hx,by rw [List.length_cons];omega⟩
    · exact ⟨[], fun v hv => False.elim (nz ⟨v,hv⟩), Nat.zero_le _⟩

theorem collision (s : D → V → Prop) (K : V → Prop)
    (v : V) (hv : K v) (none : ∀ d, ¬s d v) :
    ∀ ds, ¬covers s K ds := by
  intro ds h
  obtain ⟨d,_,hs⟩ := h v hv
  exact none d hs

-- Among four ratios between two translated quadrics some pair agrees.
theorem fourRatios (a b c d : Nat) (a3 : a<3) (b3 : b<3) (c3 : c<3) (d3 : d<3) :
    a=b ∨ a=c ∨ a=d ∨ b=c ∨ b=d ∨ c=d := by omega
variable {R : Type} [Lean.Grind.CommRing R]
theorem mixed (u : R) (hu : u^3=1) (hn : (9:R)≠0) : 2+u ≠ 0 := by
  intro e
  apply hn
  grind
theorem nonzeroCoeff (a b c u v : R) (ha : a^3=1) (hb : b^3=1) (hc : c^3=1)
    (hu : u^3=1) (hv : v^3=1) (hn : (9:R)≠0) :
    (u*a)*b*c+a*(u*b)*c+a*b*(v*c) ≠ 0 := by
  have he : (v*u^2)^3=1 := by
    have h1 : (v*u^2)^3=v^3*u^3*u^3 := by grind
    rw [h1,hu,hv];grind
  have hh := mixed (v*u^2) he hn
  intro e
  apply hh
  have h := congrArg (fun x => x*(a^2*b^2*c^2*u^2)) e
  grind
theorem coveragePrice (n : Nat) (haveAll : 81≤30+n) (sufficient : n≤51) :
    n=51 := by omega
theorem genericPrice (n : Nat) (haveAll : 30≤5*n) (sufficient : n≤6) :
    n=6 := by omega
end H44Progress
