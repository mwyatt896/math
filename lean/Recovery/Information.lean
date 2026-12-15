import Frozen
import Mathlib.SetTheory.Cardinal.Finite
/-! Capacity in number of alternatives, robust recoverability via common reports,
and accessibility via a cost cutoff. No distribution on states is needed. -/
namespace GeometricInfo
variable {X L U V I A : Type}

/-- Exact number of realizable target values, before taking log base two. -/
noncomputable def capacity [Finite X] (M : X → L) : ℕ := Nat.card (Set.range M)

def Recovers (M : X → L) (O : X → U) : Prop :=
  ∀ x y, O x = O y → M x = M y

theorem data_processing [Finite X] (M : X → L) (O : X → U)
    (h : Recovers M O) : capacity M ≤ capacity O := by
  let d : Set.range O → Set.range M := fun b => Set.rangeFactorization M b.property.choose
  have hd : Function.Surjective d := by
    rintro ⟨l,x,rfl⟩
    let b := Set.rangeFactorization O x
    exact ⟨b,Subtype.ext (h _ x b.property.choose_spec)⟩
  exact Nat.card_le_card_of_surjective d hd

/-- The residual tag may index possibilities separately within each observation. -/
theorem residual_bound [Finite X] [Finite V] (M : X → L) (O : X → U)
    (tag : X → V) (h : ∀ x y, O x = O y → tag x = tag y → M x = M y) :
    capacity M ≤ capacity O * Nat.card V := by
  let f : Set.range M → Set.range O × V :=
    fun b => (Set.rangeFactorization O b.property.choose,tag b.property.choose)
  have hi : Function.Injective f := by
    intro a b hab
    have eq := h a.property.choose b.property.choose
      (congrArg (fun t => t.1.val) hab) (congrArg Prod.snd hab)
    exact Subtype.ext (a.property.choose_spec.symm.trans (eq.trans b.property.choose_spec))
  simpa only [capacity,Nat.card_prod] using Nat.card_le_card_of_injective f hi

variable [DecidableEq I] [DecidableEq A]
def diff (O : X → I → A) (S : Finset I) (x y : X) : Finset I :=
  S.filter (fun i => O x i ≠ O y i)

def fits (O : X → I → A) (S E : Finset I) (e : ℕ) (x : X) (z : I → A) : Prop :=
  ∃ B : Finset I, B.card ≤ e ∧ ∀ i ∈ S, i ∉ E → i ∉ B → O x i = z i

def Robust (M : X → L) (O : X → I → A) (S : Finset I) (e s : ℕ) : Prop :=
  ∀ (x y : X) (E : Finset I) (z : I → A), E.card ≤ s →
    fits O S E e x z → fits O S E e y z → M x = M y

omit [DecidableEq A] in
lemma split_budget (D : Finset I) (e s : ℕ) (h : D.card ≤ 2*e+s) :
    ∃ E B C : Finset I, E.card ≤ s ∧ B.card ≤ e ∧ C.card ≤ e ∧ D ⊆ E ∪ B ∪ C := by
  obtain ⟨E,hE,cE⟩ := Finset.exists_subset_card_eq (min_le_right s D.card)
  obtain ⟨B,hB,cB⟩ := Finset.exists_subset_card_eq (min_le_right e (D \ E).card)
  have t := Finset.card_sdiff_of_subset hE
  refine ⟨E,B,(D \ E) \ B, by omega, by omega, ?_, ?_⟩
  · rw [Finset.card_sdiff_of_subset hB]
    omega
  · intro i hi
    simp only [Finset.mem_union,Finset.mem_sdiff]
    by_cases he : i ∈ E
    · exact Or.inl (Or.inl he)
    by_cases hb : i ∈ B
    · exact Or.inl (Or.inr hb)
    exact Or.inr ⟨⟨hi,he⟩,hb⟩

theorem robust_iff (M : X → L) (O : X → I → A) (S : Finset I) (e s : ℕ) :
    Robust M O S e s ↔ ∀ x y, M x ≠ M y → 2*e+s < (diff O S x y).card := by
  constructor
  · intro h x y ne
    by_contra! small
    obtain ⟨E,B,C,he,hb,hc,cover⟩ := split_budget _ _ _ small
    let z : I → A := fun i => if i ∈ B then O y i else O x i
    apply ne
    refine h x y E z he ⟨B,hb,fun i _ _ hi => by simp [z,hi]⟩ ⟨C,hc,?_⟩
    intro i hi hei hci
    by_cases hbi : i ∈ B
    · simp [z,hbi]
    have eq : O x i = O y i := by
      by_contra neq
      have covered := cover (Finset.mem_filter.mpr ⟨hi,neq⟩)
      simp [hei,hbi,hci] at covered
    simp [z,hbi,eq]
  · rintro h x y E z he ⟨B,hb,b⟩ ⟨C,hc,c⟩
    by_contra ne
    have sub : diff O S x y ⊆ E ∪ B ∪ C := by
      intro i hi
      obtain ⟨his,hn⟩ := Finset.mem_filter.mp hi
      by_contra hbad
      simp only [Finset.mem_union,not_or] at hbad
      exact hn ((b i his hbad.1.1 hbad.1.2).trans (c i his hbad.1.1 hbad.2).symm)
    have t := Finset.card_le_card sub
    have a := Finset.card_union_le E B
    have d := Finset.card_union_le (E ∪ B) C
    have lo := h x y ne
    omega

def accessible (M : X → L) (O : X → I → A) (S : Finset I)
    (cost : I → ℕ) (e s r : ℕ) : Prop :=
  Robust M O (S.filter (fun i => cost i ≤ r)) e s

/-- At every cutoff the required number of distinguishing sites must be in reach. -/
theorem access_iff (M : X → L) (O : X → I → A) (S : Finset I)
    (cost : I → ℕ) (e s r : ℕ) :
    accessible M O S cost e s r ↔ ∀ x y, M x ≠ M y →
      2*e+s+1 ≤ ((diff O S x y).filter (fun i => cost i ≤ r)).card := by
  unfold accessible
  rw [robust_iff]
  have he (x y : X) : diff O (S.filter (fun i => cost i ≤ r)) x y =
      (diff O S x y).filter (fun i => cost i ≤ r) := by
    ext i
    simp [diff,and_comm,and_left_comm]
  simp only [he,Nat.succ_le_iff]

#print axioms data_processing
#print axioms residual_bound
#print axioms robust_iff
#print axioms access_iff
end GeometricInfo
