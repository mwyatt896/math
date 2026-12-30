import WyattScale
set_option autoImplicit false
noncomputable section
open YangMills
namespace WyattYM.Scale

/-- Two offsets of size less than b, even after one-link shifts, cannot
bridge distinct centers of the same parity on an even periodic line. -/
theorem nearLine {P b : ℕ} (hP : 4 ∣ P) (hb : 0 < b)
    (k l : Fin P) (parity : k.val % 2 = l.val % 2)
    (u v : ℤ) (hu : -(b:ℤ) < u ∧ u ≤ b) (hv : -(b:ℤ) < v ∧ v ≤ b)
    (eq : ((b*(k.val:ℤ)+u:ℤ) : ZMod (P*b)) = ((b*(l.val:ℤ)+v:ℤ) : ZMod (P*b))) :
    k = l := by
  have h := (ZMod.intCast_eq_intCast_iff_dvd_sub _ _ _).mp eq
  obtain ⟨q,hq⟩ := h
  rw [Nat.cast_mul] at hq
  have mid : (b:ℤ) * ((l.val:ℤ)-k.val-P*q) = u-v := by linarith only [hq]
  have bpos : 0 < (b:ℤ) := by omega
  have d : -2 < (l.val:ℤ)-k.val-P*q ∧ (l.val:ℤ)-k.val-P*q < 2 := by
    constructor
    · apply lt_of_mul_lt_mul_left _ bpos.le
      rw [mid]
      omega
    · apply lt_of_mul_lt_mul_left _ bpos.le
      rw [mid]
      omega
  have even : ∃ w : ℤ, (P:ℤ)*q = 2*w := by
    obtain ⟨m,hm⟩ := hP
    exact ⟨2*m*q, by rw [hm]; push_cast; ring⟩
  obtain ⟨w,hw⟩ := even
  have step : (l.val:ℤ)-k.val = P*q := by omega
  have p : 0 < (P:ℤ) := by omega
  have qz : q = 0 := by
    by_contra nz
    rcases lt_or_gt_of_ne nz with neg | pos
    · have hle := mul_le_mul_of_nonneg_left (show q ≤ -1 by omega) p.le
      omega
    · have hge := mul_le_mul_of_nonneg_left (show 1 ≤ q by omega) p.le
      omega
  rw [qz,mul_zero] at step
  exact Fin.ext (by omega)

abbrev Color := Fin 3 → Fin 2

theorem eight : Fintype.card Color = 8 := by simp [Color]

variable {g : GaugeGroup} (A : Selection g)
abbrev Centers (j : ℕ) := Fin 3 → Fin (periods A j)

def color {j : ℕ} (k : Centers A j) : Color :=
  fun i => ⟨(k i).val % 2, Nat.mod_lt _ (by decide)⟩

def box (N j : ℕ) (k : Centers A j) (x : Site (side A N j)) : Prop :=
  (∀ i : Fin 3, ∃ u : ℤ, -(width A N:ℤ) < u ∧ u < width A N ∧
    x i.castSucc = ((width A N * ((k i).val:ℤ) + u : ℤ) : ZMod (side A N j).val)) ∧
    (∃ v : ℤ, -(width A N:ℤ) < v ∧ v < width A N ∧
      x timeAxis = (v : ZMod (side A N j).val))

/-- All possible starting sites of links in one plaquette are within a
zero or one displacement from the plaquette base. -/
def corner (N j : ℕ) (z x : Site (side A N j)) : Prop :=
  ∀ i, ∃ d : ℤ, 0 ≤ d ∧ d ≤ 1 ∧ x i = z i + (d : ZMod (side A N j).val)

theorem uniqueCenter (N j : ℕ) (k l : Centers A j)
    (hc : color A k = color A l)
    {x y z : Site (side A N j)}
    (hx : box A N j k x) (hy : box A N j l y) (ax : corner A N j z x)
    (ay : corner A N j z y) : k = l := by
  funext i
  obtain ⟨u,hu,hu',xu⟩ := hx.1 i
  obtain ⟨v,hv,hv',yv⟩ := hy.1 i
  obtain ⟨r,hr,hr',xr⟩ := ax i.castSucc
  obtain ⟨s,hs,hs',ys⟩ := ay i.castSucc
  have hp : (k i).val % 2 = (l i).val % 2 :=
    congrArg Fin.val (congrFun hc i)
  apply nearLine (periodFour A j) (positive A N) (k i) (l i) hp (u+s) (v+r)
    (by omega) (by omega)
  rw [← dimensions, ← add_assoc, ← add_assoc, Int.cast_add, Int.cast_add,
    Int.cast_add, Int.cast_add]
  rw [Int.cast_add] at xu yv
  rw [← xu,← yv,xr,ys]
  ring

theorem selfCorner (N j : ℕ) (x : Site (side A N j)) : corner A N j x x :=
  fun _ => ⟨0,le_rfl,by decide,by simp⟩

theorem nextCorner (N j : ℕ) (x : Site (side A N j)) (i : Axis) :
    corner A N j x (x + Pi.single i 1) := by
  intro a
  by_cases ha : a = i
  · subst a
    exact ⟨1,by decide,le_rfl,by simp⟩
  · exact ⟨0,le_rfl,by decide,by simp [ha]⟩

theorem disjoint (N j : ℕ) (k l : Centers A j) (hc : color A k = color A l)
    (hne : k ≠ l) (x : Site (side A N j)) (hx : box A N j k x) (hy : box A N j l x) :
    False :=
  hne (uniqueCenter A N j k l hc hx hy (selfCorner A N j x) (selfCorner A N j x))

#print axioms nearLine
#print axioms eight
#print axioms uniqueCenter
#print axioms selfCorner
#print axioms nextCorner
#print axioms disjoint
end WyattYM.Scale
