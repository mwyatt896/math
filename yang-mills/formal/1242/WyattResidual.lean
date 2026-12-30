import WyattColorWilson
import WyattScalePrice
import WyattRecoverAngle

/- Actual finite erasures in one joint Wilson construction. -/
set_option autoImplicit false
noncomputable section
open YangMills MeasureTheory WyattYM WyattYM.Scale
open scoped RealInnerProductSpace
namespace WyattColor.Erasure
variable {g : GaugeGroup} (A : Selection g) (N j : ℕ)

abbrev Field := Lp ℝ 2 (law A N j)
def index : Rank A j := Fintype.equivFin _
def cutoff (c : Color) (x : Field A N j) := (chain A N j (index A j) x c).last
def loss (x : Field A N j) (c : Color) := x - cutoff A N j c x

theorem orthoCut (c : Color) (x y : Field A N j) :
    ⟪cutoff A N j c x, loss A N j y c⟫ = 0 := by
  unfold loss cutoff History.last chain conditional
  dsimp only
  apply ortho
  exact aestronglyMeasurable_condExpL2 _ _

theorem projection (c : Color) (x y : Field A N j) :
    ⟪loss A N j x c, loss A N j y c⟫ = ⟪x, loss A N j y c⟫ := by
  change ⟪x - cutoff A N j c x, loss A N j y c⟫ = _
  rw [inner_sub_left,orthoCut,sub_zero]

theorem endpoint (x y : Field A N j)
    (read : AEStronglyMeasurable[record g (ends A N j)] y (law A N j)) :
    energy (loss A N j x) ≤ 8 * ‖x-y‖^2 := by
  have vanish (c : Color) : ⟪y, loss A N j x c⟫ = 0 := by
    unfold loss cutoff History.last chain conditional
    dsimp only
    apply ortho
    refine AEStronglyMeasurable.mono (includeRecord (D:=ends A N j) ?_) read
    rintro e ⟨a,h,eq⟩ k _ _ inside
    exact protects A N j k e.1 inside a h eq
  have per (c : Color) : ‖loss A N j x c‖^2 ≤ ‖x-y‖^2 := by
    have z : ⟪cutoff A N j c x-y, loss A N j x c⟫ = 0 := by
      rw [inner_sub_left,orthoCut,vanish,sub_zero]
    have h : x-y = (cutoff A N j c x-y) + loss A N j x c := by
      unfold loss
      abel
    rw [h,norm_add_sq_real,z]
    linarith only [sq_nonneg ‖cutoff A N j c x-y‖]
  apply le_trans (Finset.sum_le_sum (s:=Finset.univ) fun c _ => per c)
  rw [Finset.sum_const,Finset.card_univ,WyattYM.Scale.eight,nsmul_eq_mul]
  norm_num

def colors : Fin 8 ≃ Color := (Fintype.equivFinOfCardEq WyattYM.Scale.eight).symm

def Own (p : ℝ) (x : Field A N j) : Prop :=
  ∃ v : Fin 8 → Field A N j, ∑ i, v i = x ∧ WyattRecover.energy v = ‖x‖^2 ∧
    WyattRecover.energy (fun i => cutoff A N j (colors i) (v i)) ≤ p * ‖x‖^2

theorem splitLoss (x : Field A N j) {p : ℝ} (hp : 0 ≤ p) (small : p < 1/8)
    (h : Own A N j p x) :
    WyattRecover.gain p * ‖x‖^2 ≤ energy (loss A N j x) := by
  obtain ⟨v,split,size,pred⟩ := h
  have z := WyattRecover.own x v (fun i y => loss A N j y (colors i)) split size
    (fun i => projection A N j (colors i)) hp small (by simpa [loss] using pred)
  unfold energy
  rw [← Equiv.sum_comp colors (fun i => ‖loss A N j x i‖^2)]
  exact z

#print axioms orthoCut
#print axioms projection
#print axioms endpoint
#print axioms splitLoss
end WyattColor.Erasure
