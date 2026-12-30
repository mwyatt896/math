import Seam1254
set_option autoImplicit false
noncomputable section
open YangMills MeasureTheory WyattYM.Scale WyattColor.Erasure
open scoped RealInnerProductSpace
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g) (N j : ℕ)

abbrev Links1262 := Set (Site (side A N j) × Axis)

/-- The record can include a fixed part of the remote slab. -/
def predict1262 (D : A.Links1262 N j) (y : Field A N j) : Field A N j :=
  (condExpL2 ℝ ℝ (ambient (g:=g) D) y).val

theorem predictionLinear (D : A.Links1262 N j) (x y : Field A N j) (t : ℝ) :
    A.predict1262 N j D (x + t • y) =
      A.predict1262 N j D x + t • A.predict1262 N j D y := by
  unfold predict1262
  rw [map_add, map_smul]
  rfl

theorem predictionPairing (D : A.Links1262 N j) (y q : Field A N j)
    (hq : AEStronglyMeasurable[record g D] q (law A N j)) :
    ⟪q,y⟫ = ⟪q,A.predict1262 N j D y⟫ := by
  have e := ortho (ambient (g:=g) D) y q hq
  rw [inner_sub_right, sub_eq_zero] at e
  exact e

theorem predictionOverlap (D : A.Links1262 N j) (y : Field A N j) :
    ⟪A.predict1262 N j D y,y⟫ = ‖A.predict1262 N j D y‖^2 := by
  rw [A.predictionPairing N j D y (A.predict1262 N j D y) (aestronglyMeasurable_condExpL2 (𝕜:=ℝ)
    (ambient (g:=g) D) y),real_inner_self_eq_norm_sq]

theorem predictionScore (D : A.Links1262 N j) (y q : Field A N j)
    (hq : AEStronglyMeasurable[record g D] q (law A N j)) :
    2*⟪q,y⟫-‖q‖^2 = ‖A.predict1262 N j D y‖^2-‖q-A.predict1262 N j D y‖^2 := by
  rw [A.predictionPairing N j D y q hq, norm_sub_sq_real]
  ring

theorem commonOrthogonal (y f : Field A N j)
    (hy : AEStronglyMeasurable[record g (WyattColor.Erasure.common A N j)] y (law A N j)) (c : Color) :
    ⟪y,loss A N j f c⟫ = 0 := by
  unfold loss cutoff WyattColor.History.last chain conditional
  dsimp only
  apply ortho
  exact AEStronglyMeasurable.mono (includeRecord (D:=WyattColor.Erasure.common A N j) fun _ he k _ _ => he k) hy

#print axioms predictionLinear
#print axioms predictionPairing
#print axioms predictionOverlap
#print axioms predictionScore
#print axioms commonOrthogonal

/-- A one-unit shift and its opposite slice avoid every central erasure. -/
def walls1262 : A.Links1262 N j :=
  {e | ∃ t : ℤ, (t = (width A N:ℤ) ∨
    t = (((side A N j).val/2 : ℕ):ℤ) + (width A N:ℤ)) ∧
    e.1 timeAxis = (t : ZMod (side A N j).val)}

theorem protected1262 : A.walls1262 N j ⊆ WyattColor.Erasure.common A N j := by
  rintro e ⟨a,ha,eq⟩ k h
  obtain ⟨v,hv,hv',eq'⟩ := h.2
  rw [eq'] at eq
  obtain ⟨r,hr⟩ := (ZMod.intCast_eq_intCast_iff_dvd_sub _ _ _).mp eq
  have hs := (fits A N j).1
  have hp : 0 < ((side A N j).val:ℤ) := by exact_mod_cast (side A N j).property
  rcases lt_trichotomy r 0 with neg | zero | pos
  · have hh := mul_le_mul_of_nonneg_left (show r ≤ -1 by omega) hp.le
    omega
  · rw [zero,mul_zero] at hr
    omega
  · have hh := mul_le_mul_of_nonneg_left (show 1 ≤ r by omega) hp.le
    omega

theorem supportPair (D : A.Links1262 N j) (O : Field A N j) :
    let y := A.predict1262 N j (A.walls1262 N j) O
    let f := A.predict1262 N j D y
    (∀ c, ⟪y, loss A N j f c⟫ = 0) ∧ ⟪f,y⟫ = ‖f‖^2 := by
  dsimp only
  refine ⟨A.commonOrthogonal N j _ _ ?_, A.predictionOverlap N j D _⟩
  exact AEStronglyMeasurable.mono (includeRecord (A.protected1262 N j))
    (aestronglyMeasurable_condExpL2 (𝕜:=ℝ) (ambient (g:=g) (A.walls1262 N j)) O)

#print axioms protected1262
#print axioms supportPair

/-- D is fixed for all physical words before testing. -/
def Dual1262 (S : A.T.H.Operator) (V : A.Tests) (δ : ℝ)
    (D : ∀ n i, A.Links1262 n i) : Prop :=
  ∀ z ∈ A.wordCore, ∀ ε : ℝ, 0 < ε → ∀ b : ℕ, ∃ i, b ≤ i ∧
  ∀ k : ℕ, ∃ n, k ≤ n ∧ ∃ O q : Field A n i,
    let y := A.predict1262 n i (A.walls1262 n i) O
    V n i (A.predict1262 n i (D n i) y) ∧
    AEStronglyMeasurable[record g (D n i)] q (law A n i) ∧
    ‖y‖^2 ≤ ‖z‖^2 + ε ∧ ‖S z‖^2 ≤ 2*⟪q,y⟫ - ‖q‖^2 + δ * ‖z‖^2 + ε

theorem dualSeam1262 {S : A.T.H.Operator} {V : A.Tests} {δ : ℝ}
    {D : ∀ n i, A.Links1262 n i} (dual : A.Dual1262 S V δ D) :
    A.SeamData S V δ := by
  intro z hz ε he b
  obtain ⟨i,hi,next⟩ := dual z hz ε he b
  refine ⟨i,hi,fun k => ?_⟩
  obtain ⟨n,hn,O,q,hv,hq,hy,hc⟩ := next k
  let y := A.predict1262 n i (A.walls1262 n i) O
  have h := A.supportPair n i (D n i) O
  refine ⟨n,hn,_,y,hv,h.1,h.2,hy,?_⟩
  change ‖S z‖^2 ≤ 2*⟪q,y⟫ - ‖q‖^2 + δ * ‖z‖^2 + ε at hc
  rw [A.predictionScore n i (D n i) y q hq] at hc
  linarith only [hc,sq_nonneg ‖q-A.predict1262 n i (D n i) y‖]

#print axioms dualSeam1262

end WyattYM.Selection
