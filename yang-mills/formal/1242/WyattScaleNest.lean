import WyattScaleGrid

set_option autoImplicit false
noncomputable section
open YangMills
namespace WyattYM.Scale
variable {g : GaugeGroup} (A : Selection g)

/-- The eight families jointly cover the central slice. -/
theorem cover (N j : ℕ) (x : Site (side A N j)) (h : x timeAxis = 0) :
    ∃ k : Centers A j, box A N j k x := by
  have hb := positive A N
  have hi (i : Fin 3) : (x i.castSucc).val / width A N < periods A j := by
    apply (Nat.div_lt_iff_lt_mul hb).mpr
    rw [← dimensions]
    exact ZMod.val_lt _
  refine ⟨fun i => ⟨_,hi i⟩,?_,0,by omega,by omega,by simpa using h⟩
  intro i
  let n := (x i.castSucc).val
  have hmod := Nat.mod_lt n hb
  refine ⟨(n % width A N : ℕ),by omega,by omega,?_⟩
  change x i.castSucc =
    ((width A N * ((n / width A N:ℕ):ℤ) + ((n % width A N:ℕ):ℤ):ℤ) : ZMod _)
  have back : width A N * (n / width A N) + n % width A N = n := by
    rw [add_comm,Nat.mod_add_div]
  rw [← Nat.cast_mul,← Nat.cast_add,back, Int.cast_natCast]
  exact (ZMod.natCast_zmod_val _).symm

theorem protects (N j : ℕ) (k : Centers A j) (x : Site (side A N j))
    (h : box A N j k x) (a : ℤ)
    (endpoint : a = (width A N:ℤ) ∨ a = -(width A N:ℤ)) :
    x timeAxis ≠ (a : ZMod (side A N j).val) := by
  obtain ⟨v,hv,hv',eq⟩ := h.2
  rw [eq]
  intro collision
  obtain ⟨r,hr⟩ := (ZMod.intCast_eq_intCast_iff_dvd_sub _ _ _).mp collision
  have hs := (fits A N j).1
  have hp : 0 < ((side A N j).val:ℤ) := by exact_mod_cast (side A N j).property
  rcases lt_trichotomy r 0 with neg | zero | pos
  · have hh := mul_le_mul_of_nonneg_left (show r ≤ -1 by omega) hp.le
    omega
  · rw [zero,mul_zero] at hr
    omega
  · have hh := mul_le_mul_of_nonneg_left (show 1 ≤ r by omega) hp.le
    omega

/-- Embed a coarse site in the next fine torus. -/
def embed (N j : ℕ) (x : Site (side A N j)) : Site (side A (N+1) j) :=
  fun a => ((x a).val * factor A N : ℕ)

theorem embedVal (N j : ℕ) (x : Site (side A N j)) (a : Axis) :
    (embed A N j x a).val = (x a).val * factor A N := by
  apply ZMod.val_natCast_of_lt
  rw [sideStep]
  exact Nat.mul_lt_mul_of_pos_right (ZMod.val_lt _) (lt_of_lt_of_le (by decide) (largeFactor A N))

theorem injective (N j : ℕ) : Function.Injective (embed A N j) := by
  intro x y eq
  funext a
  have v := congrArg (fun z => (z a).val) eq
  rw [embedVal,embedVal] at v
  exact ZMod.val_injective _ (Nat.eq_of_mul_eq_mul_right
    (lt_of_lt_of_le (by decide) (largeFactor A N)) v)

theorem embedCoord (N j : ℕ) (x : Site (side A N j)) (a : Axis) (r : ℤ)
    (h : x a = (r : ZMod (side A N j).val)) :
    embed A N j x a = ((r * factor A N : ℤ) : ZMod (side A (N+1) j).val) := by
  have he : (((x a).val:ℤ) : ZMod (side A N j).val) = (r : ZMod (side A N j).val) := by
    rw [Int.cast_natCast,ZMod.natCast_zmod_val,h]
  have hd := (ZMod.intCast_eq_intCast_iff_dvd_sub _ _ _).mp he
  unfold embed
  rw [← Int.cast_natCast, ZMod.intCast_eq_intCast_iff_dvd_sub, sideStep,
    Nat.cast_mul,Nat.cast_mul,← sub_mul]
  exact mul_dvd_mul hd (dvd_refl _)

theorem nested (N j : ℕ) (k : Centers A j) (x : Site (side A N j)) (h : box A N j k x) :
    box A (N+1) j k (embed A N j x) := by
  have pos : 0 < (factor A N:ℤ) := by
    have := largeFactor A N
    omega
  have lift (u : ℤ) (lo : -(width A N:ℤ) < u) (hi : u < width A N) :
      -(width A (N+1):ℤ) < u*factor A N ∧ u*factor A N < width A (N+1) := by
    rw [step,Nat.cast_mul,← neg_mul]
    exact ⟨mul_lt_mul_of_pos_right lo pos,mul_lt_mul_of_pos_right hi pos⟩
  constructor
  · intro i
    obtain ⟨u,lo,hi,eq⟩ := h.1 i
    refine ⟨_,(lift u lo hi).1,(lift u lo hi).2,?_⟩
    rw [embedCoord A N j x i.castSucc _ eq,step,Nat.cast_mul]
    congr 1
    ring
  · obtain ⟨u,lo,hi,eq⟩ := h.2
    exact ⟨_,(lift u lo hi).1,(lift u lo hi).2,embedCoord A N j x timeAxis _ eq⟩

#print axioms cover
#print axioms protects
#print axioms embedVal
#print axioms injective
#print axioms embedCoord
#print axioms nested
end WyattYM.Scale
