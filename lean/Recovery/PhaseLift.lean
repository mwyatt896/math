import Init

/-!
# Three-slot lift of a positive one-in-three system

Every original variable receives three Boolean slots. A lifted row requires
exactly one true entry for each of the six assignments of distinct slots to
the three positions. A nonempty connected system has precisely the constant
copies of its solutions together with three uniform one-hot assignments.
-/

namespace PhaseLift

structure Slots where
  s0 : Bool
  s1 : Bool
  s2 : Bool
  deriving DecidableEq

def copy (x : Bool) : Slots := ⟨x,x,x⟩

abbrev One (x y z : Bool) : Prop := x.toNat + y.toNat + z.toNat = 1
abbrev Flat (x : Slots) : Prop := x = copy x.s0
abbrev Hot (x : Slots) : Prop := One x.s0 x.s1 x.s2

abbrev Six (x y z : Slots) : Prop :=
  One x.s0 y.s1 z.s2 ∧ One x.s0 y.s2 z.s1 ∧
  One x.s1 y.s0 z.s2 ∧ One x.s1 y.s2 z.s0 ∧
  One x.s2 y.s0 z.s1 ∧ One x.s2 y.s1 z.s0

theorem local_iff (x y z : Slots) :
    Six x y z ↔ (Flat x ∧ Flat y ∧ Flat z ∧ One x.s0 y.s0 z.s0) ∨
      (Hot x ∧ y = x ∧ z = x) := by
  rcases x with ⟨a,b,c⟩
  rcases y with ⟨d,e,f⟩
  rcases z with ⟨g,h,i⟩
  revert a b c d e f g h i
  decide +kernel

theorem hot_iff (x : Slots) :
    Hot x ↔ x = ⟨true,false,false⟩ ∨ x = ⟨false,true,false⟩ ∨ x = ⟨false,false,true⟩ := by
  rcases x with ⟨a,b,c⟩
  revert a b c
  decide +kernel

theorem hot_not_flat (x : Slots) : Hot x → ¬ Flat x := by
  rcases x with ⟨a,b,c⟩
  revert a b c
  decide +kernel

theorem flat_agrees {x y z : Slots} (h : Six x y z) :
    (Flat x ↔ Flat y) ∧ (Flat x ↔ Flat z) := by
  rcases (local_iff x y z).mp h with ⟨hx,hy,hz,_⟩ | ⟨_,rfl,rfl⟩
  · exact ⟨iff_of_true hx hy, iff_of_true hx hz⟩
  · exact ⟨Iff.rfl, Iff.rfl⟩

theorem phase_agrees {x y z p : Slots} (h : Six x y z) (hp : Hot p) :
    (x = p ↔ y = p) ∧ (x = p ↔ z = p) := by
  have ne : ∀ u, Flat u → u ≠ p := by
    intro u hu eq
    exact hot_not_flat p hp (eq ▸ hu)
  rcases (local_iff x y z).mp h with ⟨hx,hy,hz,_⟩ | ⟨_,rfl,rfl⟩
  · exact ⟨iff_of_false (ne x hx) (ne y hy), iff_of_false (ne x hx) (ne z hz)⟩
  · exact ⟨Iff.rfl, Iff.rfl⟩

variable {V : Type u}

def Solves (R : V → V → V → Prop) (x : V → Bool) : Prop :=
  ∀ a b c, R a b c → One (x a) (x b) (x c)

def Lifted (R : V → V → V → Prop) (w : V → Slots) : Prop :=
  ∀ a b c, R a b c → Six (w a) (w b) (w c)

/-- There is a row, and a predicate constant on each row propagates
from any one variable to all variables. This excludes isolated variables. -/
def Connected (R : V → V → V → Prop) : Prop :=
  (∃ a b c, R a b c) ∧ ∀ P : V → Prop,
    (∀ a b c, R a b c → (P a ↔ P b) ∧ (P a ↔ P c)) → ∀ a, P a → ∀ b, P b

theorem global_iff {R : V → V → V → Prop} (conn : Connected R) (w : V → Slots) :
    Lifted R w ↔ (∃ x, Solves R x ∧ ∀ v, w v = copy (x v)) ∨
      (∃ p, Hot p ∧ ∀ v, w v = p) := by
  constructor
  · intro lift
    obtain ⟨a,b,c,hr⟩ := conn.1
    rcases (local_iff _ _ _).mp (lift a b c hr) with ⟨ha,_,_,_⟩ | ⟨hp,_,_⟩
    · have allFlat : ∀ v, Flat (w v) :=
        conn.2 (fun v => Flat (w v)) (fun i j k r => flat_agrees (lift i j k r)) a ha
      refine .inl ⟨fun v => (w v).s0, ?_, allFlat⟩
      intro i j k r
      rcases (local_iff _ _ _).mp (lift i j k r) with ⟨_,_,_,h⟩ | ⟨hot,_,_⟩
      · exact h
      · exact False.elim (hot_not_flat _ hot (allFlat i))
    · exact .inr ⟨w a, hp, conn.2 (fun v => w v = w a)
        (fun i j k r => phase_agrees (lift i j k r) hp) a rfl⟩
  · intro h a b c r
    rcases h with ⟨x,hx,hw⟩ | ⟨p,hp,hw⟩
    · rw [hw a, hw b, hw c]
      exact (local_iff _ _ _).mpr (.inl ⟨rfl,rfl,rfl,hx a b c r⟩)
    · rw [hw a, hw b, hw c]
      exact (local_iff _ _ _).mpr (.inr ⟨hp,rfl,rfl⟩)

/-! ## Disjoint parametrization, including uniqueness -/

abbrev Source (R : V → V → V → Prop) :=
  Sum {x : V → Bool // Solves R x} {p : Slots // Hot p}

def encode {R : V → V → V → Prop} : Source R → V → Slots
  | .inl x => fun v => copy (x.val v)
  | .inr p => fun _ => p.val

theorem copy_ne_hot (b : Bool) {p : Slots} (hp : Hot p) : copy b ≠ p := by
  intro eq
  apply hot_not_flat p hp
  rw [← eq]
  rfl

theorem encode_injective {R : V → V → V → Prop} (conn : Connected R) :
    Function.Injective (encode (R := R)) := by
  obtain ⟨a,_,_,_⟩ := conn.1
  intro s t eq
  cases s with
  | inl x =>
    cases t with
    | inl y =>
      exact congrArg Sum.inl (Subtype.ext (funext fun v => congrArg Slots.s0 (congrFun eq v)))
    | inr q => exact False.elim (copy_ne_hot (x.val a) q.property (congrFun eq a))
  | inr p =>
    cases t with
    | inl y => exact False.elim (copy_ne_hot (y.val a) p.property (congrFun eq.symm a))
    | inr q => exact congrArg Sum.inr (Subtype.ext (congrFun eq a))

theorem image_iff {R : V → V → V → Prop} (conn : Connected R) (w : V → Slots) :
    Lifted R w ↔ ∃ s : Source R, w = encode s := by
  rw [global_iff conn w]
  constructor
  · rintro (⟨x,hx,hw⟩ | ⟨p,hp,hw⟩)
    · exact ⟨.inl ⟨x,hx⟩, funext hw⟩
    · exact ⟨.inr ⟨p,hp⟩, funext hw⟩
  · rintro ⟨s,rfl⟩
    cases s with
    | inl x => exact .inl ⟨x.val,x.property,fun _ => rfl⟩
    | inr p => exact .inr ⟨p.val,p.property,fun _ => rfl⟩

/-! ## Signed margins after the three extra assignments -/

theorem margin_invariant (c₁ c₀ : Int) :
    2 * (c₁ + 1) - (c₀ + 2) = 2 * c₁ - c₀ := by
  omega

/-- For at least one input bit, the original population size is even. -/
theorem positive_iff_majority (n y : Nat) (hn : 0 < n) :
    0 < 2 * ((y : Int) + 1) - (2^n + 3) ↔ 2^n < 2 * y := by
  cases n with
  | zero => exact False.elim (Nat.lt_irrefl _ hn)
  | succ m =>
    have cast : (2 : Int)^m = ((2^m : Nat) : Int) := by
      rw [Int.natCast_pow]
      rfl
    rw [Int.pow_succ, Nat.pow_succ, cast]
    constructor <;> intro h <;> omega

end PhaseLift

#print axioms PhaseLift.local_iff
#print axioms PhaseLift.hot_iff
#print axioms PhaseLift.global_iff
#print axioms PhaseLift.encode_injective
#print axioms PhaseLift.image_iff
#print axioms PhaseLift.margin_invariant
#print axioms PhaseLift.positive_iff_majority
