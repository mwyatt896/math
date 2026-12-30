import Seam1254
set_option autoImplicit false
noncomputable section
open YangMills MeasureTheory WyattYM.Scale WyattColor.Erasure WyattTransfer
open scoped RealInnerProductSpace
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g) (N j : ℕ)

def visible1262 (y : Field A N j) : Prop :=
  ∀ c x, ⟪y, loss A N j x c⟫ = 0

def sweep1262 (x : Field A N j) : List Color → Field A N j
  | [] => x
  | c :: cs => sweep1262 (cutoff A N j c x) cs

theorem split1262 (x : Field A N j) (c : Color) :
    ‖x‖^2 = ‖cutoff A N j c x‖^2 + ‖loss A N j x c‖^2 := by
  have e : cutoff A N j c x + loss A N j x c = x := by unfold loss; abel
  calc
    _ = ‖cutoff A N j c x + loss A N j x c‖^2 := by rw [e]
    _ = _ := by rw [norm_add_sq_real,orthoCut]; ring

theorem decreases1262 (x : Field A N j) (cs : List Color) :
    ‖A.sweep1262 N j x cs‖^2 ≤ ‖x‖^2 := by
  induction cs generalizing x with
  | nil => exact le_rfl
  | cons c cs ih =>
    exact (ih _).trans ((le_add_of_nonneg_right (sq_nonneg _)).trans_eq
      (A.split1262 N j x c).symm)

theorem continue1262 (x : Field A N j) (cs ds : List Color) :
    A.sweep1262 N j x (cs ++ ds) =
      A.sweep1262 N j (A.sweep1262 N j x cs) ds := by
  induction cs generalizing x with
  | nil => rfl
  | cons c cs ih => exact ih _

theorem keeps1262 (x y : Field A N j) (vis : A.visible1262 N j y)
    (cs : List Color) : ⟪A.sweep1262 N j x cs, y⟫ = ⟪x,y⟫ := by
  induction cs generalizing x with
  | nil => rfl
  | cons c cs ih =>
    rw [sweep1262,ih,real_inner_comm,real_inner_comm y x]
    have h := vis c x
    unfold loss at h
    rw [inner_sub_right] at h
    exact (sub_eq_zero.mp h).symm

theorem first1262 (x : Field A N j) :
    ∃ c : Color, ∀ cs : List Color, energy (loss A N j x) / 8 ≤
      ‖x‖^2 - ‖A.sweep1262 N j x (c :: cs)‖^2 := by
  obtain ⟨c,_,hc⟩ := Finset.exists_max_image (Finset.univ : Finset Color)
    (fun i => ‖loss A N j x i‖^2) (by
      have h := WyattYM.Scale.eight
      exact Finset.card_pos.mp (by rw [Finset.card_univ,h]; decide))
  refine ⟨c,fun cs => ?_⟩
  have hb : energy (loss A N j x) ≤ ∑ _i : Color, ‖loss A N j x c‖^2 :=
    Finset.sum_le_sum hc
  rw [Finset.sum_const,Finset.card_univ,WyattYM.Scale.eight,nsmul_eq_mul] at hb
  norm_num at hb
  rw [sweep1262]
  linarith only [hb,A.split1262 N j x c,A.decreases1262 N j (cutoff A N j c x) cs]

theorem bridge1262 (x y : Field A N j) (vis : A.visible1262 N j y)
    (cross : ⟪x,y⟫ = ‖x‖^2) (cs : List Color) :
    ‖x‖^2 - ‖A.sweep1262 N j x cs‖^2 +
      ‖A.sweep1262 N j x cs - y‖^2 = ‖y‖^2 - ‖x‖^2 := by
  rw [norm_sub_sq_real,A.keeps1262 N j x y vis,cross]
  ring

#print axioms split1262
#print axioms decreases1262
#print axioms continue1262
#print axioms keeps1262
#print axioms first1262
#print axioms bridge1262
end WyattYM.Selection
