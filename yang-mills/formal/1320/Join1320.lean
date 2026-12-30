import Dual1320
set_option autoImplicit false
noncomputable section
open YangMills MeasureTheory WyattYM.Scale WyattColor.Erasure
open scoped RealInnerProductSpace
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g) (N j : ℕ)

/-- The local score can be computed by a second independent sample given the next record. -/
theorem replica1320 (D : A.Links1262 N j) (F H : Field A N j) :
    A.earned1320 N j D F H =
      2*(⟪H,F⟫ - ⟪A.predict1262 N j D H,A.predict1262 N j D F⟫)
      - (‖H‖^2 - ‖A.predict1262 N j D H‖^2) := by
  have hm : AEStronglyMeasurable[record g D] (A.predict1262 N j D H) (law A N j) :=
    aestronglyMeasurable_condExpL2 (𝕜:=ℝ) (ambient (g:=g) D) H
  dsimp only [earned1320]
  rw [inner_sub_left,A.predictionPairing N j D F _ hm,norm_sub_sq_real,
      real_inner_comm (A.predict1262 N j D H) H,A.predictionOverlap]
  ring

theorem signed1320 (D : ℕ → A.Links1262 N j) (F : Field A N j) (H : ℕ → Field A N j)
    (m : ℕ)
    (hm : ∀ i < m, AEStronglyMeasurable[record g (D i)] (H i) (law A N j))
    (sep : ∀ i < m, A.predict1262 N j (D (i+1)) (A.predict1262 N j (D i) F) =
        A.predict1262 N j (D (i+1)) F)
    {a y b z e : ℝ} (ha : 0 ≤ a) (hu : a ≤ 1)
    (hy : 0 ≤ y) (hb : 0 ≤ b) (hz : 0 ≤ z) (he : 0 ≤ e)
    (gram : b^2 ≤ y*z)
    (pair : (‖A.predict1262 N j (D 0) F‖^2)^2 ≤ ‖A.predict1262 N j (D m) F‖^2*y)
    (far : b ≤ ‖A.predict1262 N j (D 0) F‖^2 + e)
    (score : (1-a)*‖A.predict1262 N j (D 0) F‖^2 ≤
        ∑ i ∈ Finset.range m, A.earned1320 N j (D (i+1)) F (H i)) :
    b-z ≤ a*(y-b)+e := by
  have t := A.chain1320 N j D F H m hm sep
  have p : ‖A.predict1262 N j (D m) F‖^2 ≤ a*‖A.predict1262 N j (D 0) F‖^2 := by
    linarith only [score,t]
  exact Scale1308.drops hu hy hb hz he gram (far.trans
    (add_le_add_left (Uniform1284.overlap hy ha pair p) _))
#print axioms replica1320
#print axioms signed1320
end WyattYM.Selection
