import WyattTransferVacuum
import WyattColor

noncomputable section
open YangMills WyattYM MeasureTheory
open scoped InnerProductSpace
namespace WyattTransfer

variable {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [NormedAddCommGroup F] [InnerProductSpace ℝ F]

/-- Three-slice moment data and visibility of both outer slices.
These are the matching conditions on physical time, distinct from
having any quantitative lower bound on prediction loss. -/
structure Histories (T : E →L[ℂ] E) (F : Type*) [NormedAddCommGroup F]
    [InnerProductSpace ℝ F] where
  mid : E → F
  prev : E → F
  next : E → F
  now : ∀ x, ‖mid x‖ = ‖x‖
  earlier : ∀ y, ‖prev y‖ = ‖y‖
  later : ∀ y, ‖next y‖ = ‖y‖
  backward : ∀ x y, ⟪mid x,prev y⟫_ℝ = (⟪T x,y⟫_ℂ).re
  forward : ∀ x y, ⟪mid x,next y⟫_ℝ = (⟪T x,y⟫_ℂ).re
  across : ∀ y, ⟪prev y,next y⟫_ℝ = ‖T y‖^2
  history : ∀ x, Fin 8 → WyattColor.History (mid x)
  sees : ∀ x i y, ⟪mid x - (history x i).last,prev y + next y⟫_ℝ = 0

namespace Histories
variable {T : E →L[ℂ] E} (H : Histories T F)

theorem identity (x y : E) :
    ‖H.mid x - (H.prev y + H.next y)‖^2 = err T x y := by
  rw [norm_sub_sq_real,norm_add_sq_real,inner_add_right,H.now,H.earlier,
    H.later,H.backward,H.forward,H.across]
  unfold err
  ring

theorem visible (x y : E) (i : Fin 8) : (H.history x i).price^2 / 4 ≤ err T x y := by
  rw [← H.identity]
  linarith only [WyattColor.visible (H.history x i) (H.sees x i y)]

end Histories

/-- Appendix I.6 in physical units h, tested on the selected sector.
No assumption that the operator has an eigenbasis. -/
theorem price {g : GaugeGroup} (A : Selection g) {h : ℝ} (hh : 0 < h)
    {S : A.T.H.Operator} (sp : S.IsPositive) (contract : ∀ x, ‖S x‖ ≤ ‖x‖)
    (law : ∀ x, (∫ p, Real.exp (-h * time p) ∂A.T.theory.energyMomentum.diagonal x) =
      (⟪S x,x⟫_ℂ).re)
    (H : Histories S F) {p : ℝ} (hp : 0 < p) (hu : p < 32)
    (floor : ∀ x, ⟪A.T.theory.fields.vacuum.1,x⟫_ℂ = 0 →
      p * ‖x‖^2 ≤ ∑ i, (H.history x i).price^2) :
    0 < Real.artanh (p/32) / h ∧
      A.T.theory.energyMomentum.projection {k | time k ∈ Set.Ioo 0 (Real.artanh (p/32) / h)} = 0 := by
  rw [show p/32 = (p/4)/8 by ring]
  refine direct A hh sp law (show 0 < p/4 by positivity) (by linarith)
    (fun i x => (H.history x i).price^2 / 4) ?_ (fun i x y _ _ => H.visible x y i)
  intro x hx
  have b := floor x ((centerIff A.limit.reconstruction.axioms hh contract law x).mp hx)
  rw [← Finset.sum_div]
  linarith only [b]

#print axioms Histories.identity
#print axioms Histories.visible
#print axioms price
end WyattTransfer
