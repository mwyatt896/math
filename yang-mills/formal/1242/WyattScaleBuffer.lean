import WyattScaleNest

/- Straight link blocking does not preserve an exterior defined using link
starts. The correct sufficient test protects both endpoints of the coarse
link. This is a geometric statement, independent of the gauge action. -/
set_option autoImplicit false
noncomputable section
open YangMills
namespace WyattYM.Scale
variable {g : GaugeGroup} (A : Selection g)

def center {j : ℕ} (k : Centers A j) : Axis → ℕ :=
  Fin.snoc (fun i : Fin 3 => (k i).val) 0

def coord (N j : ℕ) (k : Centers A j) (x : Site (side A N j)) (a : Axis) : Prop :=
  ∃ u : ℤ, -(width A N:ℤ) < u ∧ u < width A N ∧
    x a = ((width A N * ((center A k a):ℤ) + u : ℤ) : ZMod (side A N j).val)

theorem boxIff (N j : ℕ) (k : Centers A j) (x : Site (side A N j)) :
    box A N j k x ↔ ∀ a : Axis, coord A N j k x a := by
  constructor
  · intro h a
    refine Fin.lastCases ?_ (fun i => ?_) a
    · simpa [coord,center,timeAxis] using h.2
    · simpa [coord,center] using h.1 i
  · intro h
    refine ⟨fun i => ?_,?_⟩
    · simpa [coord,center] using h i.castSucc
    · simpa [coord,center,timeAxis] using h timeAxis

def path (N j : ℕ) (x : Site (side A N j)) (i : Axis) (d : ℕ) :
    Site (side A (N+1) j) := embed A N j x + Pi.single i (d : ZMod (side A (N+1) j).val)

/-- A fine interior point projects to an interior point or one lower
boundary site. Only a positive displacement allows the extra site. -/
theorem descend {b L r : ℕ} (hr : 0 < r) (q k d : ℕ) (hd : d < r)
    (u : ℤ) (lo : -((b*r:ℕ):ℤ) < u) (hi : u < ((b*r:ℕ):ℤ))
    (eq : ((q*r+d:ℕ) : ZMod (L*r)) = ((((b*r:ℕ):ℤ)*k + u:ℤ) : ZMod (L*r))) :
    ∃ v : ℤ, -(b:ℤ) ≤ v ∧ v < b ∧ (d = 0 → -(b:ℤ) < v) ∧
      (q : ZMod L) = ((b * (k:ℤ) + v:ℤ) : ZMod L) := by
  rw [← Int.cast_natCast] at eq
  obtain ⟨z,hz⟩ := (ZMod.intCast_eq_intCast_iff_dvd_sub _ _ _).mp eq
  push_cast at hz lo hi
  let v : ℤ := q - (b:ℤ)*k + L*z
  have h : v*r = u-d := by unfold v; linarith only [hz]
  have pos : 0 < (r:ℤ) := by omega
  refine ⟨v,?_,?_,?_,?_⟩
  · have m : -(b:ℤ)-1 < v := by
      apply lt_of_mul_lt_mul_right _ pos.le
      rw [h]
      linarith
    omega
  · apply lt_of_mul_lt_mul_right _ pos.le
    rw [h]
    linarith
  · intro zero
    apply lt_of_mul_lt_mul_right _ pos.le
    rw [h,neg_mul,zero,Nat.cast_zero,sub_zero]
    exact lo
  · rw [← Int.cast_natCast,ZMod.intCast_eq_intCast_iff_dvd_sub]
    exact ⟨z,by unfold v; ring⟩

theorem pathCoord (N j : ℕ) (k : Centers A j) (x : Site (side A N j)) (i a : Axis)
    (d : ℕ) (hd : d < factor A N)
    (inside : box A (N+1) j k (path A N j x i d)) :
    ∃ v : ℤ, -(width A N:ℤ) ≤ v ∧ v < width A N ∧ (a ≠ i → -(width A N:ℤ) < v) ∧
      x a = ((width A N * (center A k a:ℤ)+v:ℤ) : ZMod (side A N j).val) := by
  obtain ⟨u,lo,hi,eq⟩ := (boxIff A (N+1) j k _).mp inside a
  let m := if a = i then d else 0
  have hm : m < factor A N := by unfold m; split <;> omega
  have hp : 0 < factor A N := Nat.zero_lt_of_lt hd
  have cast : (((x a).val*factor A N + m : ℕ) : ZMod ((side A N j).val * factor A N)) =
      ((((width A N*factor A N:ℕ):ℤ)*(center A k a)+u:ℤ) : ZMod _) := by
    rw [← sideStep,← step]
    rw [← eq]
    by_cases e : a = i
    · simp [path,embed,m,e]
    · simp [path,embed,m,e]
  rw [step] at lo hi
  obtain ⟨v,vlo,vhi,strict,eqv⟩ := descend hp _ _ _ hm u lo hi cast
  rw [ZMod.natCast_zmod_val] at eqv
  exact ⟨v,vlo,vhi,fun e => strict (if_neg e),eqv⟩

/-- A hit on the fine path requires one of the two coarse endpoints to
belong to the block. -/
theorem buffer (N j : ℕ) (k : Centers A j) (x : Site (side A N j)) (i : Axis)
    (d : ℕ) (hd : d < factor A N) (inside : box A (N+1) j k (path A N j x i d)) :
    box A N j k x ∨ box A N j k (x + Pi.single i 1) := by
  have other (a : Axis) (e : a ≠ i) : coord A N j k x a := by
    obtain ⟨v,_,hi,h,eq⟩ := pathCoord A N j k x i a d hd inside
    exact ⟨v,h e,hi,eq⟩
  obtain ⟨v,lo,hi,_,eq⟩ := pathCoord A N j k x i i d hd inside
  rcases lt_or_eq_of_le lo with lt | same
  · left
    apply (boxIff A N j k _).mpr
    intro a
    by_cases h : a = i
    · subst a
      exact ⟨v,lt,hi,eq⟩
    · exact other a h
  · right
    apply (boxIff A N j k _).mpr
    intro a
    by_cases h : a = i
    · subst a
      have p := positive A N
      refine ⟨v+1,by omega,by omega,?_⟩
      simp only [Pi.add_apply,Pi.single_eq_same,eq,← add_assoc,Int.cast_add,Int.cast_one]
    · simpa [coord,h] using other a h

/-- Sharpness of the two-endpoint requirement. For every block there is
a coarse temporal link outside every color by the starting-site convention
whose second fine segment lies in this block. -/
theorem leak (N j : ℕ) (k : Centers A j) :
    1 < factor A N ∧ ∃ x : Site (side A N j),
      (∀ l : Centers A j, ¬ box A N j l x) ∧
      box A (N+1) j k (path A N j x timeAxis 1) := by
  let z := fun a : Axis => ((width A N:ℤ)*center A k a +
    if a = timeAxis then -(width A N:ℤ) else 0)
  let x : Site (side A N j) := fun a => (z a : ZMod _)
  have pos := largeFactor A N
  have p := positive A (N+1)
  refine ⟨by omega,x,?_,?_⟩
  · intro l h
    apply protects A N j l x h _ (Or.inr rfl)
    have ht : center A k timeAxis = 0 := Fin.snoc_last _ _
    simp [x,z,ht]
  · apply (boxIff A (N+1) j k _).mpr
    intro a
    have lift := embedCoord A N j x a (z a) rfl
    by_cases he : a = timeAxis
    · subst a
      refine ⟨-(width A (N+1):ℤ)+1,by omega,by omega,?_⟩
      rw [path,Pi.add_apply,Pi.single_eq_same,lift,step]
      simp [z,center,timeAxis]
    · refine ⟨0,by omega,by omega,?_⟩
      rw [path,Pi.add_apply,Pi.single_eq_of_ne he,lift,step]
      simp [z,he]
      ring

/-- Two exterior endpoints suffice to keep the entire ordered product
of a coarse link in the exterior algebra of the specified fine color. -/
theorem pathExterior (N j : ℕ) (x : Site (side A N j)) (i : Axis) (c : Color)
    (left : ∀ k : Centers A j, color A k = c → ¬ box A N j k x)
    (right : ∀ k : Centers A j, color A k = c → ¬ box A N j k (x+Pi.single i 1))
    (d : Fin (factor A N)) (k : Centers A j) (hc : color A k = c) :
    ¬ box A (N+1) j k (path A N j x i d.val) := by
  intro h
  exact (buffer A N j k x i d.val d.isLt h).elim (left k hc) (right k hc)

#print axioms boxIff
#print axioms descend
#print axioms pathCoord
#print axioms buffer
#print axioms leak
#print axioms pathExterior
end WyattYM.Scale
