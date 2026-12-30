import Scale1308
import Layer1308
set_option autoImplicit false
noncomputable section
open YangMills MeasureTheory WyattYM.Scale WyattColor.Erasure
open scoped RealInnerProductSpace
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g) (N j : ℕ)

/-- Pairings with innovations of arbitrary current tests. -/
def earned1320 (D : A.Links1262 N j) (F H : Field A N j) : ℝ :=
  let U := H - A.predict1262 N j D H
  2 * ⟪U,F⟫ - ‖U‖^2

theorem innovation1320 (C D : A.Links1262 N j) (F H : Field A N j)
    (hm : AEStronglyMeasurable[record g C] H (law A N j))
    (sep : A.predict1262 N j D (A.predict1262 N j C F) = A.predict1262 N j D F) :
    let x := A.predict1262 N j C F
    let y := A.predict1262 N j D F
    let U := H - A.predict1262 N j D H
    ‖x‖^2-‖y‖^2 = A.earned1320 N j D F H + ‖U-(x-y)‖^2 := by
  dsimp only [earned1320]
  let x := A.predict1262 N j C F
  let y := A.predict1262 N j D F
  let v := A.predict1262 N j D H
  have my : AEStronglyMeasurable[record g D] y (law A N j) :=
    aestronglyMeasurable_condExpL2 (𝕜:=ℝ) (ambient (g:=g) D) F
  have mv : AEStronglyMeasurable[record g D] v (law A N j) :=
    aestronglyMeasurable_condExpL2 (𝕜:=ℝ) (ambient (g:=g) D) H
  have t : ⟪H-v,x-y⟫ = ⟪H-v,F⟫ := by
    rw [inner_sub_right,inner_sub_left,inner_sub_left,inner_sub_left,
      A.predictionPairing N j C F H hm,A.predictionPairing N j D F v mv,
      A.predictionPairing N j D x v mv,sep,real_inner_comm y H,
      A.predictionPairing N j D H y my,real_inner_comm v y,sub_self,sub_zero]
    
  have p : ⟪x,y⟫ = ‖y‖^2 := by
    rw [real_inner_comm,A.predictionPairing N j D x y my,sep,real_inner_self_eq_norm_sq]
  change ‖x‖^2-‖y‖^2 = 2*⟪H-v,F⟫-‖H-v‖^2 + ‖H-v-(x-y)‖^2
  rw [norm_sub_sq_real (H-v) (x-y),t,norm_sub_sq_real x y,p]
  ring

theorem chain1320 (D : ℕ → A.Links1262 N j) (F : Field A N j) (H : ℕ → Field A N j)
    (m : ℕ)
    (hm : ∀ i < m, AEStronglyMeasurable[record g (D i)] (H i) (law A N j))
    (sep : ∀ i < m, A.predict1262 N j (D (i+1)) (A.predict1262 N j (D i) F) =
        A.predict1262 N j (D (i+1)) F) :
    (∑ i ∈ Finset.range m, A.earned1320 N j (D (i+1)) F (H i)) ≤
      ‖A.predict1262 N j (D 0) F‖^2 - ‖A.predict1262 N j (D m) F‖^2 := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [Finset.sum_range_succ]
    have t := A.innovation1320 N j (D m) (D (m+1)) F (H m)
      (hm m (by omega)) (sep m (by omega))
    dsimp only at t
    have p := ih (fun i h => hm i (by omega)) (fun i h => sep i (by omega))
    linarith only [p,t,sq_nonneg ‖H m - A.predict1262 N j (D (m+1)) (H m) -
      (A.predict1262 N j (D m) F - A.predict1262 N j (D (m+1)) F)‖]
#print axioms innovation1320
#print axioms chain1320
end WyattYM.Selection
