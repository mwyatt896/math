import Joined1262
noncomputable section
set_option autoImplicit false
open YangMills MeasureTheory WyattYM.Scale WyattColor.Erasure WyattTransfer
open scoped RealInnerProductSpace
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g) (N j : ℕ)

theorem sweepAdd (x y : Field A N j) (cs : List Color) :
    A.sweep1262 N j (x+y) cs = A.sweep1262 N j x cs + A.sweep1262 N j y cs := by
  induction cs generalizing x y with
  | nil => rfl
  | cons c cs ih =>
    have h : cutoff A N j c (x+y) = cutoff A N j c x + cutoff A N j c y := by
      have e := (A.realLoss N j c).map_add x y
      rw [A.realLoss_apply,A.realLoss_apply,A.realLoss_apply] at e
      unfold loss at e
      exact sub_right_inj.mp (e.trans (by abel))
    rw [sweep1262,h,ih]
    rfl

theorem sweepAdjoint (x y : Field A N j) (cs : List Color) :
    ⟪A.sweep1262 N j x cs,y⟫ = ⟪x,A.sweep1262 N j y cs.reverse⟫ := by
  induction cs generalizing x y with
  | nil => rfl
  | cons c cs ih =>
    rw [sweep1262,ih,List.reverse_cons,A.continue1262]
    let u := A.sweep1262 N j y cs.reverse
    change ⟪cutoff A N j c x,u⟫ = ⟪x,cutoff A N j c u⟫
    have h := orthoCut A N j c x u
    have k := orthoCut A N j c u x
    rw [real_inner_comm] at k
    unfold loss at h k
    rw [inner_sub_right] at h
    rw [inner_sub_left] at k
    linarith

def repair1262 (D : A.Links1262 N j) (cs : List Color) (q y : Field A N j) :=
  A.predict1262 N j D (A.sweep1262 N j (y - A.sweep1262 N j q cs) cs.reverse)

theorem monotoneRepair (D : A.Links1262 N j) (cs : List Color) (q y : Field A N j)
    (vis : A.visible1262 N j y) :
    let d := A.repair1262 N j D cs q y
    A.credit1262 N j q y cs + ‖d‖^2 ≤ A.credit1262 N j (q+d) y cs := by
  intro d
  have h : ⟪A.sweep1262 N j d cs,y - A.sweep1262 N j q cs⟫ = ‖d‖^2 := by
    rw [A.sweepAdjoint]
    exact A.predictionOverlap N j D _
  rw [inner_sub_right,A.keeps1262 N j d y vis,real_inner_comm (A.sweep1262 N j q cs)] at h
  unfold credit1262
  rw [inner_add_left,A.sweepAdd,norm_add_sq_real]
  linarith only [h,A.decreases1262 N j d cs]

#print axioms sweepAdd
#print axioms sweepAdjoint
#print axioms monotoneRepair
end WyattYM.Selection
